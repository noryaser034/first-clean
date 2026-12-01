# Live admin checklist

Everything on the admin side was built against a fake backend that follows `docs/api.md` plus the live differences we found on the customer side. Run this once, top to bottom, when an admin account exists. Write the result next to each line. Any difference goes to `docs/api.md` (live notes) first, then to the code.

Server: `http://firstclean.runasp.net`

## Live run — 2026-12-01 (admin personID 7, "Ahmed")

Ran top to bottom with the real admin account. Backend had been reset (0 items, 0 orders, old test customers dead), so a fresh customer `01000000150` ("Test Customer") was registered and a `Test item` + `Wash` service created to have something orderable.

- **Auth**: login is `{phoneNumber, password}` (the server rejects `passwordHash` with 400 "The Password field is required"). Admin role=Admin → `/admin/orders`; customer role=User → `/home`.
- **Statuses**: order (1..4) جاري الاستلام / تم الاستلام بواسطة المغسلة / جاري التسليم / تم التسليم; item (1..4) قيد الغسيل / تم الغسيل / تم الكي / تم الانتهاء. `StatusMapper` and the stepper now use these.
- **Order status change** (#7): UpdateStatus and UpdateItemStatus both 200; the change showed in admin and customer GetDetails. Only test orders #7/#8 were touched.
- **Items**: Create `Test item` ✓, CreateService ✓, UpdateService ✓, Delete ✓ (deleted item still shows its name in order #7). "قميص" does not exist to read (catalog was empty).
- **Coupon**: `TEST1`, Percentage 10, maxUses 1, expiry 2026-12-02 → created ✓.
- **Offline order**: `Test Offline` → #8, customerID 0 ✓.
- **Users**: Persons/GetAll returned the 3 accounts; admin email is null, phone shows.
- **Security**: `Admin/Items/*` still answer 400 without a token (BE-4 open); HTTPS still down (BE-1).

## 0. Before you start
- [ ] The backend creates an account with role `Admin`, email `01XXXXXXXXX@firstclean.invalid` and a known password. The app cannot register admins, and any other email cannot sign in to the app
- [ ] Put the phone and password in `test_accounts.local.md` (git-ignored). Never commit them
- [ ] Keep one online test order (order #3 of the test customer, or a new one) and one throwaway item name such as `صنف تجربة`
- [ ] The steps create real orders, items and a coupon. Write down every ID you create so the backend can remove them

Shell setup for the request checks (Git Bash). It keeps the token in a variable and prints nothing secret:

```bash
B=http://firstclean.runasp.net
read -r  -p 'phone: ' PHONE
read -rs -p 'password: ' PASS; echo
T=$(curl -s $B/api/Auth/Login -H 'Content-Type: application/json' \
  -d "{\"email\":\"$PHONE@firstclean.invalid\",\"passwordHash\":\"$PASS\"}" \
  | sed -n 's/.*"accessToken":"\([^"]*\)".*/\1/p')
get()  { curl -s -w '\n[%{http_code}]\n' "$B$1" -H "Authorization: Bearer $T"; }
send() { curl -s -w '\n[%{http_code}]\n' -X "$1" "$B$2" -H "Authorization: Bearer $T" -H 'Content-Type: application/json' -d "$3"; }
```

## 1. Session
- [ ] Sign in from the app with the admin phone. Expected: opens `/admin/orders` with the 5-tab bar
- [ ] The token role claim is exactly `Admin` or `SuperAdmin`
- [ ] Close and reopen the app. Expected: still on the admin side
- [ ] Keep the app open past the token lifetime, then pull to refresh. Expected: the token renews silently
- [ ] حسابي tab → log out. Expected: login screen, and back does not return to the admin side
- [ ] Sign in as the test customer. Expected: customer side, no admin data left from before

## 2. Endpoints of screens 13, 14 and 15
Check the status code, every field name, and which optional fields are `null`, `""` or missing.

| Done | Request | What to check |
|---|---|---|
| [ ] | `get /api/Admin/Orders/GetAll` | `personID` / `customerID`: the unused one is `null` or `0` (the app accepts both). Total type, order, number of rows |
| [ ] | `get /api/Admin/Orders/GetAllStatuses` | IDs and exact names. Copy them into section 6 |
| [ ] | `get /api/Admin/Orders/GetAllItemStatuses` | Same. Are IDs shared with the order statuses or separate? |
| [ ] | `get /api/Admin/Orders/GetDetails/{online id}` | `personID` set, `items[]` fields, `expectedDeliveryDate` without a zone in server time |
| [ ] | `get /api/Admin/Orders/GetDetails/{offline id}` | `customerID` set, discount is `0` and not `null` |
| [ ] | `get /api/Admin/Orders/GetDetails/99999` | Expected 400 `Order not found` |
| [ ] | `get /api/Admin/Persons/GetById/3` | Names, phone, `addresses[]` with `landmark` as `""` |
| [ ] | `get /api/Admin/Persons/GetById/99999` | Message for a missing person |
| [ ] | `send PUT /api/Admin/Orders/UpdateStatus '{"orderID":3,"statusID":2}'` | 200, then GetDetails shows the new status. Do the item statuses change too? |
| [ ] | `send PUT /api/Admin/Orders/UpdateStatus '{"orderID":3,"statusID":999}'` | Code and message of an invalid status |
| [ ] | `send PUT /api/Admin/Orders/UpdateItemStatus '{"orderItemID":4,"statusID":2}'` | 200, and only that item changes. Does the order status change? |
| [ ] | `send PUT /api/Admin/Orders/UpdateItemStatus '{"orderItemID":999999,"statusID":2}'` | Code and message |
| [ ] | `send POST /api/Admin/Orders/CreateOfflineOrder '{"fullName":"عميل تجربة","phoneNumber":"","address":"","items":[{"itemServiceID":1,"quantity":1}]}'` | `""` is accepted for phone and address. Response has `orderID`, `customerID`, `totalAmount` |
| [ ] | Same with `"itemServiceID":0` | Expected 400 `Invalid item` |
| [ ] | Same with `"itemServiceID":999999` | Expected 400 `One or more items are not available` |
| [ ] | Same with `"items":[]` and with `"fullName":""` | Codes and messages. The app blocks both before sending |
| [ ] | Any admin GET with the test customer's token | Expected 403 |

## 3. Screen 13 — orders list
- [ ] Title counts equal the number of orders and the number of pending ones ("جاري الاستلام" counts as pending)
- [ ] Newest order first
- [ ] أونلاين shows only orders with a person, أوفلاين only orders with a customer, الكل shows both
- [ ] One chip per status from GetAllStatuses. Each chip filters correctly, and combines with the segments
- [ ] Search icon → type part of an order number, in English and in Arabic digits. Closing clears it
- [ ] A filter with no result shows "مفيش نتيجة"
- [ ] Badge colors match the table in `docs/design-spec.md`
- [ ] Place an order from the customer app, then pull to refresh here. Expected: it appears
- [ ] Airplane mode + pull to refresh → error state. Back online + retry → list returns

## 4. Screen 14 — order details
- [ ] Open an online order: tag أونلاين, customer name, phone and address from GetById
- [ ] Customer with several addresses: the card shows "عناوين العميل: n". The order has no address ID, so the app never guesses
- [ ] Open an offline order: tag أوفلاين, "عميل أوفلاين #n", no GetById call
- [ ] The order select lists every order status. Change it → changes at once, stays after pull to refresh, and the list badge follows
- [ ] Each item select lists every item status. Change one item → only that card changes
- [ ] Change two items quickly one after the other. Expected: both stay
- [ ] Airplane mode + change the order status → returns to the old status with a red message
- [ ] Airplane mode + change one item → only that item returns to its old status
- [ ] Open the same order in the customer app. Expected: same statuses, and the stepper is on the right step
- [ ] Delivery dates equal the customer app's dates. Repeat for an order placed after midnight in Egypt
- [ ] Invoice equals the customer app's invoice, once with a coupon and once without
- [ ] `/admin/orders/99999` shows "الطلب مش موجود"

## 5. Screen 15 — offline order
- [ ] The item list equals Items/GetAll. Services with ID 0 and items without services do not appear
- [ ] Empty name, invalid phone and no items each show their message, and nothing is sent
- [ ] Name only + one service → created, opens the new order's details
- [ ] Name + phone + address + two services, one added 3 times → quantities and server total are right
- [ ] The estimate equals the server total
- [ ] Back from the new details returns to the list, and the order is there under أوفلاين
- [ ] Delete a line → total and pieces change
- [ ] Airplane mode + إنشاء الأوردر → message, and the form keeps everything
- [ ] Double tap إنشاء الأوردر → one order only
- [ ] Does a repeated phone number reuse the same `customerID`? Write the answer here

## 6. Statuses to copy into `StatusMapper`
Write the exact names. Any name the mapper does not know stays grey, and an unknown order status leaves the customer stepper grey.

| Source | statusID | statusName | Mapper key |
|---|---|---|---|
| GetAllStatuses | | | |
| GetAllItemStatuses | | | |

- [ ] Update `lib/core/utils/status_mapper.dart` and `test/core/utils/formatters_test.dart`
- [ ] Update the path in `lib/features/orders/presentation/order_progress.dart` if the real order statuses differ from Pending, InProgress, Ready, Delivered

## 7. Screen 16 — items and services
| Done | Request | What to check |
|---|---|---|
| [ ] | `get /api/User/Items/GetAll` | Which services still have ID 0, and whether inactive items are hidden |
| [ ] | `send POST /api/Admin/Items/Create '{"itemName":"صنف تجربة"}'` | 200, then the item is in GetAll with no services. A duplicate name's message |
| [ ] | `send POST /api/Admin/Items/CreateService '{"itemID":ID,"serviceName":"خدمة تجربة","price":10,"durationDays":1}'` | 200. Does a new service still get ID 0? |
| [ ] | Same with `"price":0`, `"price":-1`, `"durationDays":0`, `"itemID":999999` | Codes, and the 400 Result shape (`isSuccess`, `data`, `errorCode`, `message`). The app blocks the first three |
| [ ] | `send PUT /api/Admin/Items/UpdateService '{"itemServiceID":ID,"price":12.5,"durationDays":2}'` | 200, decimals are kept |
| [ ] | `send PUT /api/Admin/Items/UpdateService '{"itemServiceID":0,"price":15,"durationDays":1}'` | Is ID 0 accepted? The app lets the admin edit it, so write the answer here |
| [ ] | `send PUT /api/Admin/Items/Delete/ID ''` | 200 with an empty body, as the app sends it. The item leaves GetAll |
| [ ] | `send PUT /api/Admin/Items/Delete/999999 ''` | Code and message |
| [ ] | All of the above without a token | Expected 401 after the backend enables `[Authorize]` |

- [ ] The first item opens by itself. Tapping another closes it. Tapping the open one closes it
- [ ] The ID 0 service shows "رقم 0 · مخفية" here, and does not show in the customer app
- [ ] + → empty name shows a message. A real name creates the item, closes the sheet and refreshes the list
- [ ] Add a service with Arabic digits (`١٢٠٫٥`) → saved as 120.5
- [ ] Edit price and days → the row updates, and the customer app shows the new price after a refresh
- [ ] Delete → cancel keeps it, delete removes it from here and from the customer app
- [ ] Open an old order that used the deleted item → its name still shows
- [ ] Airplane mode + save → the message shows inside the sheet, and the typed values stay
- [ ] After each action open the offline order screen. Expected: the pickers have the change
- [ ] Order the edited service from the customer app → the server uses the new price

## 8. Screen 17 — new coupon
| Done | Request | What to check |
|---|---|---|
| [ ] | `send POST /api/Admin/Coupons/Create '{"code":"TEST10","discountType":"Percentage","discountValue":10,"maxUses":1,"expiryDate":null}'` | 200. Is `null` accepted for `expiryDate`? |
| [ ] | `send POST /api/Admin/Coupons/Create '{"code":"TEST5","discountType":"Fixed","discountValue":5,"maxUses":null,"expiryDate":"2030-12-31T22:59:59.000"}'` | 200. Is `null` accepted for `maxUses`? Are milliseconds accepted? |
| [ ] | Same code again, value 101 with Percentage, a past date, type `Other` | Codes and messages. The app blocks 101 and past dates |
| [ ] | The code in small letters on an order | Is the code case sensitive? The app sends it as typed |

- [ ] Empty code, a code with spaces, value 0, 101٪ and uses 0 each show their message, and nothing is sent
- [ ] 150 is blocked for نسبة and accepted for مبلغ ثابت
- [ ] Create with code and value only → success message, and the form is empty again
- [ ] Pick a date → the field shows it. Open it again → بدون تاريخ clears it, إلغاء keeps it
- [ ] Past days cannot be picked
- [ ] Create a coupon that expires today → it works until 23:59:59 Egypt time, and stops after it
- [ ] Customer app: an order with TEST10 gets 10٪. A second order is rejected (max uses 1)
- [ ] Customer app: an order with TEST5 gets 5 ج off. Check an order cheaper than 5 ج
- [ ] Airplane mode + create → message, and the form keeps everything

## 9. Screens 18 and 19 — users
| Done | Request | What to check |
|---|---|---|
| [ ] | `get /api/Admin/Persons/GetAll` | Fields, which are `null` or `""`, roles spelled `User` / `Admin` / `SuperAdmin`, number of rows |
| [ ] | `get /api/Admin/Persons/GetById/{id with addresses}` | Address fields, `landmark` as `""` |

- [ ] الكل shows everyone, عملاء only `User`, أدمن both `Admin` and `SuperAdmin`. Each badge has its color
- [ ] Search by part of a name (with and without hamza) and by part of a phone, in English and Arabic digits
- [ ] `@firstclean.invalid` never appears on any screen. Only a real email shows
- [ ] personID 2 (the old `@firstclean.app` account) shows its email, because only `@firstclean.invalid` is internal. Confirm this is fine
- [ ] Open a customer → name, badge, account number, phone, and every address with its landmark and phone
- [ ] Open a person without addresses → "مفيش عناوين مسجلة"
- [ ] Open a person from an online order's customer → same name and phone
- [ ] Missing person: `/admin/users/99999` shows the server message

## 10. Screen 20 — admin profile
- [ ] Name, phone and the role badge (أدمن or سوبر أدمن) are right
- [ ] كل الطلبات, قيد الانتظار and أونلاين equal the orders screen
- [ ] The three shortcuts open their tabs
- [ ] بياناتي الشخصية opens a read-only page with the name and phone. تغيير كلمة السر is hidden. There is no settings section
- [ ] Change an order's status, come back → the stats follow
- [ ] Log out → login screen

## 11. After the run
- [ ] Move every difference to `docs/api.md`
- [ ] Ask the backend to remove the test orders, items and coupon
- [ ] After 28 March 2027, place one order and check that `expectedDeliveryDate` is 2 hours ahead of UTC
