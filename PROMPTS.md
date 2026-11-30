# Prompts for Claude Code — send them in order, one per phase

Before each new phase: make sure the previous one finished, `flutter analyze` is clean and the app runs. Every phase ends with a commit and a push to GitHub. Start each phase with `/clear` so Claude Code reads CLAUDE.md fresh.

---

## Phase 0 — Git and GitHub

```
Set up git for this folder and connect it to my GitHub repository: <PASTE_REPO_URL_HERE>
1. git init with main as the default branch if it is not a repo yet.
2. Add a Flutter .gitignore (build/, .dart_tool/, .idea/, *.iml, .flutter-plugins*, ios/Pods/, android/.gradle/, local.properties, .env). Never commit secrets or tokens.
3. Add the remote origin, commit the current files (CLAUDE.md, PROMPTS.md, docs/, assets/) with the message "chore: project docs and design references" and push to main.
4. From now on, at the end of every task: run dart format and flutter analyze, then commit with a clear conventional message (feat:, fix:, refactor:, chore:) and push to origin main. Tell me the commit hash.
```

## Phase 1 — Project setup, design system, core

```
Read CLAUDE.md, docs/design-spec.md and look at every image in docs/screens/ before writing code.

Set up the Flutter project "first_clean" in this folder (org com.firstclean) following CLAUDE.md exactly:
1. pubspec with only the stack packages, the Cairo font (download Cairo Regular, SemiBold, Bold TTF from the google/fonts GitHub repo into assets/fonts) and assets/icons/.
2. core/theme: AppColors, AppTextStyles, AppDimens, AppRadius, AppTheme — every value taken from docs/design-spec.md. Arabic locale and RTL for the whole app.
3. core/widgets: the shared UI kit used across the design — primary/outline buttons, text field, password field, half-width field row, card, status badge, status select, tag, chip, segmented control, quantity stepper, radio card, icon tile, garment icon (SVG by Arabic item name), section header, app bar with RTL back, customer bottom nav (4 tabs), admin bottom nav (5 tabs), profile header, stats card, menu group + menu row, logout button, invoice card, loading/empty/error states.
4. core/network: Dio client with base URL http://firstclean.runasp.net, auth interceptor (Bearer token from secure storage), 401 handling, ApiResponse<T> for {isSuccess,data,errorCode,message}, error mapper to Failure. Allow cleartext HTTP on Android and iOS for this host.
5. core/di with get_it + injectable, core/utils formatters (money, days, dates in Arabic) and the status/role mapper from the spec.
6. core/router: go_router with every route from the design-spec table, StatefulShellRoute.indexedStack for the customer tabs and the admin tabs, and temporary placeholder pages.
7. A hidden dev route /kit that shows every shared widget so I can compare it with the images.

No comments, small files, no hard-coded styles. Run dart format and flutter analyze and fix everything. Give me a short summary of the folder tree. Commit "feat: project setup, design system and core" and push to origin main.
```

## Phase 2 — Auth, splash, role routing

```
Build the auth feature (screens 01, 02, 03 and the logic of 04 in docs/screens).
- First fetch http://firstclean.runasp.net/swagger/v1/swagger.json and find the real login/register endpoints and their request/response. Use them exactly. If they don't exist, stop and tell me what you found.
- Clean architecture: datasource → repository → use cases → AuthCubit/SessionCubit.
- Store the token in secure storage, read the role from the JWT (User, Admin, SuperAdmin).
- Splash checks the session and redirects. go_router redirect: no session → /login, User → /home, Admin/SuperAdmin → /admin/orders.
- Register fields exactly like 03-register.png with validation messages in Arabic.
- Logout clears the session and returns to /login.
Pixel-match the images. No comments, small widget files, flutter analyze clean. Commit "feat: auth, splash and role routing" and push to origin main.
```

## Phase 3 — Customer catalog, item page, cart

```
Build screens 05-customer-home and 06-customer-item-services, and the cart state.
- catalog feature: GET /api/User/Items/GetAll (no token). Entities Item and ItemService (itemServiceID, serviceName, price, durationDays).
- Home: greeting, cart badge, local search, promo banner, 3-column grid with garment icons and "من {أقل سعر} ج".
- Item page: service radio cards, quantity stepper, bottom panel with total + duration + "أضف للسلة".
- cart feature: CartCubit kept in memory app-wide, keyed by itemServiceID, with add, update quantity, remove, clear and estimate total.
Match the images exactly, including spacing and colors. No comments, small widget files, flutter analyze clean. Commit "feat: customer catalog, item page and cart" and push to origin main.
```

## Phase 4 — Addresses, checkout, order success

```
Build screens 07-customer-cart-checkout, 08-customer-add-address and 09-customer-order-success.
- addresses feature: GET /api/User/Addresses/GetMyAddresses, POST /api/User/Addresses/Create (landmark optional, sent as "" when empty, never null). After create, refetch and auto-select the newest.
- Checkout: cart lines, address radio cards, coupon field (apply/cancel UI; the code is sent with the order), estimate invoice, "تأكيد الطلب" → POST /api/User/Orders/Create with addressID, couponCode ("" if empty, never null) and items [{itemServiceID, quantity}].
- Map the 400 messages to Arabic: Address not found, One or more items are not available, Invalid or expired coupon.
- On success clear the cart and open /order-success/:orderId showing the server subTotal, discountAmount, totalAmount.
Match the images exactly. No comments, small widget files, flutter analyze clean. Commit "feat: addresses, checkout and order success" and push to origin main.
```

## Phase 5 — Customer orders and profile

```
Build screens 10-customer-my-orders, 11-customer-order-details and 12-customer-profile.
- orders feature: GET /api/User/Orders/GetMyOrders and GET /api/User/Orders/GetDetails/{orderId}.
- My orders: cards with status badge, pull to refresh, empty state.
- Details: order status card, horizontal status stepper, one card per order item (group) with qty × unitPrice = subTotal, expected delivery date and its own status badge, invoice card.
- Profile: blue header, stats computed from GetMyOrders, menu (عناويني opens the addresses list with add), logout. Actions with no API stay disabled.
Match the images exactly. No comments, small widget files, flutter analyze clean. Commit "feat: customer orders and profile" and push to origin main.
```

## Phase 6 — Admin orders

```
Build screens 13-admin-orders, 14-admin-order-details and 15-admin-offline-order.
- admin_orders feature: GetAll, GetAllStatuses, GetAllItemStatuses, GetDetails/{id}, UpdateStatus, UpdateItemStatus, CreateOfflineOrder. Customer name for online orders from GET /api/Admin/Persons/GetById/{personId}.
- Orders list: segmented all/online/offline (personID vs customerID), status chips from GetAllStatuses, cards, FAB to the offline order screen.
- Details: order-level status select and one status select per order item (the whole group changes together). Optimistic update with rollback and a snackbar on failure.
- Offline order: full name required, phone and address optional, item/service pickers from Items/GetAll, added lines, estimate total, create → open the new order details.
Match the images exactly. No comments, small widget files, flutter analyze clean. Commit "feat: admin orders, details and offline order" and push to origin main.
```

## Phase 7 — Admin items, coupons, users, profile

```
Build screens 16-admin-items-services, 17-admin-create-coupon, 18-admin-users, 19-admin-user-details and 20-admin-profile.
- admin_items: list from Items/GetAll, Create item, CreateService, UpdateService (bottom sheets), Delete item with a confirm dialog. Refresh after each action.
- admin_coupons: form exactly like the image. discountType "Percentage" or "Fixed", value ≤ 100 for percentage, maxUses and expiryDate optional, expiry must be in the future.
- admin_users: Persons/GetAll with search and role chips, Persons/GetById with contact card and addresses.
- Admin profile: header with role badge, stats from Orders/GetAll, shortcuts, logout.
Match the images exactly. No comments, small widget files, flutter analyze clean. Commit "feat: admin items, coupons, users and profile" and push to origin main.
```

## Phase 8 — Review against the design and the rules

```
Do a full review pass:
1. For each image in docs/screens, open the matching page and fix every difference in layout, spacing, colors, font sizes/weights, radii and icons.
2. Enforce CLAUDE.md: remove any comment, split any file over 120 lines or any build method over ~40 lines into widgets, move any hard-coded color/size/string into the theme or AppStrings, add const where possible.
3. Check loading, empty and error states on every screen.
4. Add unit tests for the repositories and cubits of auth, cart and admin_orders.
5. dart format, flutter analyze (zero issues), flutter test.
Commit "refactor: design review, rules pass and tests" and push to origin main. Then give me: the final folder tree, a list of the API gaps you found, and anything you need from the backend.
```
