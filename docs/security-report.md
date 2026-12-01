# Security review — First Clean

Date: 2026-12-01. Scope: the Flutter app in this repo and the live API at
`firstclean.runasp.net`. Live checks were read-only except the one order
created for the access-control test (#10), which the task authorised.

All testing used the project's own test accounts. No third-party systems were
touched.

## Build command from now on

```
flutter build apk --release --obfuscate --split-debug-info=build/debug-info
```

The APK is signed with the **debug** keystore (see APP-4); a real release must
be signed with an upload/release key. Keep the `build/debug-info` symbols to
de-obfuscate future crash traces, and never commit them.

## Re-verified 2026-12-01 (after the phone-auth backend migration)

- BE-1 (no HTTPS): **still open** — port 443 still resets the connection.
- BE-4 (`Admin/Items/*` open without a token): **still open** — Create / CreateService /
  UpdateService / Delete still return 400 (not 401) with no token; `Coupons/Create` and the
  admin GETs still return 401. The migration did not restore `[Authorize]` on the item endpoints.
- Login now takes `{phoneNumber, password}` (was `{email, passwordHash}`); this is a contract
  change, not a security change. Admin and customer auth were exercised live with the real
  accounts and behave as expected (User→/home, Admin→/admin/orders by JWT role).

## Trade-off: stored password for persistent sessions (2026-12-01, by request)

To meet the product rule "stay logged in until you log out yourself", the app now stores the
login phone and **password** in `flutter_secure_storage` (iOS Keychain, Android
Keystore-backed `EncryptedSharedPreferences`) and, when a token refresh fails, silently logs
in again with them and retries. This is the only way to keep the **admin** signed in, because
the backend's `RefreshAccessToken` is keyed by email and the admin has none (see api.md), so
its refresh always fails.

What this buys: sessions survive restarts and expiry with no re-typing, for every role.

The cost, accepted on request:

- A stored password is **reusable** and cannot be revoked server-side the way a refresh token
  can. If an attacker extracts the device's secure storage (a rooted/jailbroken or malware-
  infected device, or a forensic extraction), they get a credential that logs in until the
  password is changed — worse than a stealable refresh token.
- It is a second copy of the secret at rest. We reduce the blast radius with the rules below,
  but we do not remove it.

Mitigations in the app:

- Stored only in the OS secure enclave, device-only (`first_unlock_this_device`), never in
  shared prefs, logs, analytics or crash output. There is no logging interceptor.
- Sent **only** to `POST /api/Auth/Login`, nowhere else.
- **Deleted** on logout, on any non-connectivity login failure (e.g. wrong password), and when
  a silent re-login is itself rejected.
- Excluded from backups: Android `allowBackup=false` + data-extraction rules exclude the
  store; iOS Keychain `ThisDeviceOnly` accessibility keeps it off iCloud/encrypted backups.

The clean long-term fix is still backend-side (give admins an email, or let refresh accept
phone/personID), which would let us drop the stored password entirely.

## Summary

| # | Finding | Severity | Where | Status |
|---|---|---|---|---|
| BE-1 | No HTTPS; all traffic (JWT, password) is cleartext | **Critical** | Backend | Open — needs backend |
| BE-4 | `Admin/Items/*` write endpoints need no authentication | **Critical** | Backend | Open — needs backend |
| BE-2 | No login rate limiting or lockout | **High** | Backend | Open — needs backend |
| BE-5 | `LoginWithGoogle` trusts the client-supplied `role` | **High** | Backend | Open — needs backend |
| APP-1 | Release build not obfuscated / not minified | Medium | App | Fixed |
| APP-2 | `allowBackup` defaulted to true | Medium | App | Fixed |
| APP-3 | App sends credentials over cleartext HTTP | Medium | App | Mitigated¹ |
| APP-4 | Release APK signed with the debug key | Medium | App | Open — needs a release key |
| BE-3 | Registration reveals whether a phone is taken | Low | Backend | Open — needs backend |
| APP-5 | Old emulator bug-report blob is still in git history | Low | App | Accepted² |

¹ The app can only use cleartext while the server offers no TLS (BE-1). Cleartext is already scoped to the one domain, so no other host can be reached in the clear.
² Removed from the working tree; verified to contain no tokens, passwords or account data.

Secure by design, confirmed during the review (no change needed):

- Admin GET endpoints return **401** without a token and **403** with a
  customer token — role-based access is enforced server-side (checks #8, #9).
  Note: this holds for the admin **read** endpoints and for
  `Admin/Coupons/Create`, but **not** for the `Admin/Items/*` writes — see BE-4.
- A customer cannot read another customer's order; the server answers
  `400 "Order not found"` (check #10).
- Address lists are scoped per user — no cross-user leakage.
- The router's role check is navigation-only; nothing in the app grants access
  based on the locally decoded JWT role (check #5).
- Tokens, the refresh token and passwords live only in
  `flutter_secure_storage`; there is no logging interceptor and nothing prints
  request bodies, headers or tokens (check #1).
- No secret, password or test account is present in the code or anywhere in git
  history; `test_accounts.local.md` is untracked and git-ignored (check #4).
- `flutter pub outdated`: every direct dependency is current; the outdated
  transitive packages are dev/build tooling with no known advisory (check #6).

---

## Backend findings

### BE-1 — No HTTPS, everything in cleartext · Critical

`https://firstclean.runasp.net/` resets the connection on port 443, with and
without certificate validation, for the root, swagger and API paths. Only
`http://` responds. Every request — the login `passwordHash`, the JWT access
token, the refresh token, all personal data — crosses the network in plaintext.
Anyone on the path (Wi-Fi, carrier, proxy) can read or replay them.

```
https  root     -> connection reset (ssl_verify not reached)
https  swagger  -> connection reset
http   root     -> 404 (server reachable, cleartext only)
```

Fix (backend): serve TLS (the host supports Let's Encrypt-style certs), force
HTTP→HTTPS redirect, and enable HSTS. Then APP-3 can be reversed: drop the
cleartext exception on both platforms and use `https://`.

### BE-4 — Item-management endpoints need no authentication · Critical

Called with **no token**, every `Admin/Items/*` write endpoint reaches the
app's own validation or business logic instead of being rejected at the door. A
protected endpoint answers `401`; these do not.

```
POST Admin/Items/Create         {}                               -> 400  ItemName required
POST Admin/Items/CreateService  {itemID:999999,serviceName:""...} -> 400  Service name is required
PUT  Admin/Items/UpdateService  {itemServiceID:999999,...}        -> 400  Failed to update item service
PUT  Admin/Items/Delete/999999  (empty body)                      -> 400  Failed to delete item
POST Admin/Coupons/Create       {}                               -> 401  (protected — the baseline)
GET  Admin/Orders/GetAll        (no token)                        -> 401  (protected — the baseline)
```

The probes used empty bodies and a non-existent id (999999), so validation
rejected them and **no data was created, changed or deleted**. But the `400`
responses prove the auth gate is absent: a well-formed body would succeed. An
unauthenticated attacker could create, rename, re-price or delete catalogue
items and services, directly changing what every customer sees and is charged.

Only the `Admin/Items/*` family is affected; `Admin/Coupons/Create`, the admin
GET endpoints and the order endpoints all return `401` without a token. This
matches the API doc, which marks these four as `[Authorize]` "معلق مؤقتاً"
(temporarily suspended).

Fix (backend): restore the `[Authorize(Roles = "Admin,SuperAdmin")]` attribute
on `Create`, `CreateService`, `UpdateService` and `Delete` in the items
controller. The app already sends the bearer token on these calls, so no app
change is needed.

### BE-2 — No brute-force protection on login · High

Ten wrong passwords for the test customer each returned `400 "Invalid
credentials"` in ~0.3 s with no slowdown, and the correct password then
succeeded immediately. There is no lockout, throttle, delay or CAPTCHA. Since
the login identifier is the phone-derived email and passwords may be weak, an
attacker can try unlimited guesses.

```
attempt 1..10: 400 Invalid credentials  (~0.30–0.42 s, flat)
correct login right after: 200
```

Fix (backend): per-account and per-IP rate limiting with backoff/lockout after
a few failures, and a short artificial delay on failure.

### BE-5 — LoginWithGoogle trusts the client-supplied role · High

`POST /api/Auth/LoginWithGoogle` binds a required `role` field and never validates its
value. With no token (2026-12-01):

```
{token:"invalid"}                 -> 400  "The Role field is required."
{token:"invalid", role:"Banana"}  -> 200  inner: "JWT must consist of Header, Payload, and Signature"
{token:"invalid", role:"Admin"}   -> 200  inner: same token error
```

The role is accepted from the client before the Google token is verified, and any string
passes (even "Banana"). `POST /api/Auth/registered` rejects role "Admin" ("Invalid role"),
but this endpoint does not. With a valid Google OAuth token, a client could ask for role
"Admin" or "SuperAdmin" and be signed in / provisioned with it — a privilege-escalation
path. We did not supply a valid Google token, so the escalation is inferred from the
unvalidated role binding, not executed. The app does not use Google login, so this is
backend-only.

Fix (backend): never trust a client-supplied role on any auth endpoint. On Google login,
assign "User" server-side or use the account's stored role, and validate `role` against an
allowlist everywhere.

### BE-3 — Phone enumeration on registration · Low

Registering a phone that already exists returns a distinguishable error
("Email already exists"), so an attacker can learn which phone numbers have
accounts. Fix (backend): return a neutral message, or confirm out of band.

---

## App findings (fixed in this commit)

### APP-1 — Release hardening · Medium → fixed

The release build was neither obfuscated nor minified. Enabled R8
(`isMinifyEnabled` + `isShrinkResources` with `proguard-rules.pro`) and
documented `--obfuscate --split-debug-info`. The release APK now has a single
merged, minified dex, and Dart symbols are split out. APK size 55.8 → 52.1 MB.

### APP-2 — `allowBackup` · Medium → fixed

`android:allowBackup` was unset, so it defaulted to true; Android could back up
the app's data (including the secure-storage-backed files) via adb/cloud.
Set `allowBackup="false"`, `fullBackupContent="false"` and a
`data_extraction_rules.xml` that excludes shared prefs and files from
cloud backup and device transfer.

### APP-3 — Cleartext credentials · Medium → mitigated

The app talks to the backend over `http://` because BE-1 leaves no choice. The
cleartext permission is already correctly scoped — Android
`network_security_config.xml` and iOS ATS each allow insecure loads only for
`firstclean.runasp.net`, not globally — so no other host is reachable in the
clear. This cannot be fully closed until BE-1 is fixed; once HTTPS is live,
remove both exceptions and switch `AppConfig.baseUrl` to `https://`.

### APP-4 — Debug signing key on release · Medium → open

`android/app/build.gradle.kts` signs the release build with the debug keystore.
It can't be published and offers no integrity guarantee. Create a release
keystore, add it via `key.properties` (already git-ignored), and reference it
from a `release` signing config.

### APP-5 — Bug-report blob in git history · Low → accepted

An emulator bug report was committed in `78ab333` and later removed from the
tree and git-ignored. It was inspected and contains only Android system logs —
no tokens, passwords, phone numbers or emails. It remains in history; purging it
needs a force-push and is the user's call.

---

## Test data left on the backend

These were created during the review and cannot be deleted (no delete
endpoints): test customer `01000000102` (personID 5) with one address and
order #6, plus orders #4 and #5 from the earlier customer `01000000101`.
