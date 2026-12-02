# First Clean — Design spec

Reference size: 390 × 844 (iPhone 14). All values below are logical pixels at that size.
Every screen has a reference image in `docs/screens/`. The full board is `docs/full-design.svg`.

## Colors
| Token | Hex | Use |
|---|---|---|
| primary | `#1E6FD9` | buttons, active tab, links, selected borders, prices |
| primaryDark | `#1553A8` | section headers on dark, decorative circles |
| primaryLight | `#E8F1FD` | icon tiles, selected card fill, info boxes |
| primaryAccent | `#3D86E6` | splash/banner decorative circles, header pill button |
| primaryOnDarkMuted | `#D6E6FB` | secondary text on blue |
| background | `#F6F9FD` | scaffold |
| surface | `#FFFFFF` | cards, fields, bottom bars |
| text | `#16212B` | main text |
| textMuted | `#6B7785` | secondary text, labels, inactive tab |
| border | `#E3E8ED` | card and field borders, dividers |
| radioOff | `#C3CAD2` | unselected radio / step |
| greyLight | `#EEF1F4` | segmented control track, offline tag |
| success / successLight | `#1F9D55` / `#E3F5EA` | applied coupon, discount, delivered |
| warning / warningLight | `#C98A06` / `#FDF3DC` | ready, delivery date note, dev note |
| info / infoLight | `#0E8FB0` / `#E0F4F9` | washing |
| purple / purpleLight | `#7C4DDB` / `#EEE7FB` | ironing, Admin role |
| danger / dangerLight | `#D64545` / `#FDECEC` | delete, cancel, logout |

## Status mapping (live: API `statusName` is Arabic on every endpoint)
Order-level statuses (GET Admin/Orders/GetAllStatuses, and the customer order status):
| statusID | Arabic | fg / bg |
|---|---|---|
| 1 | جاري الاستلام | textMuted / greyLight |
| 2 | تم الاستلام بواسطة المغسلة | primary / primaryLight |
| 3 | جاري التسليم | warning / warningLight |
| 4 | تم التسليم | success / successLight |

Item-level statuses (GET Admin/Orders/GetAllItemStatuses, and each order item):
| statusID | Arabic | fg / bg |
|---|---|---|
| 1 | قيد الغسيل | info / infoLight |
| 2 | تم الغسيل | primary / primaryLight |
| 3 | تم الكي | purple / purpleLight |
| 4 | تم الانتهاء | success / successLight |

The customer order-details stepper uses the four order statuses in order (1→4). Unknown names show as sent with textMuted / greyLight. `StatusMapper` keys on the Arabic name (normalised).

Roles: `User` → عميل (primary / primaryLight) · `Admin` → أدمن (purple / purpleLight) · `SuperAdmin` → سوبر أدمن (warning / warningLight).

## Typography — Cairo
| Style | Size | Weight | Use |
|---|---|---|---|
| display | 34 | 700 | splash app name |
| h1 | 24–26 | 700 | page titles (طلباتي، الطلبات، أهلاً بيك) |
| h2 | 22 | 700 | header titles (حسابي، greeting), big status |
| h3 | 18 | 700 | app bar title, section titles (الأصناف) |
| title | 16 | 700 | card titles, section headers inside pages, buttons |
| bodyStrong | 15 | 700 | item names, prices in lists |
| body | 14–15 | 400 | field values, row text |
| label | 13 | 600 | field labels (muted) |
| caption | 12 | 400 | sub-lines, meta |
| tiny | 11 | 400/700 | tags, tab labels on admin bar |
Line height 1.5. Money format: `58.50 ج` (drop `.00`: `65 ج`). Days: 1 → يوم واحد · 2 → يومين · n → `n أيام`.

## Spacing & shape
- Screen horizontal padding: 20 (forms on auth screens: 24)
- Gap between cards in a list: 8–12. Section title → content: 14
- Card: surface, border 1 `border`, radius 16, inner padding 16
- Field: height 46, radius 12, border 1.2 `border`; focused border 1.5 `primary`; label above, 10 gap
- Primary button: height 56 (54 in dense screens), radius 14, primary fill, white 16/700 text
- Outline button: same, surface fill, 1.5 primary border, primary text
- Status badge (pill): height 24, radius 12, 12/700
- Status select (admin): height 40 (48 for the order-level one), radius 12, tinted bg + 1.2 border of the status fg, dot 10 at the start, chevron-down at the end
- Tag (online/offline): height 22, radius 11, 11/700 — online primary/primaryLight, offline textMuted/greyLight
- Icon tile: primaryLight, radius 10–14, icon in primary
- Chips (filters): height 32, radius 16; active primary fill + white text, inactive surface + border
- Segmented control: track greyLight radius 14 height 44, active thumb surface radius 11
- Bottom nav: height 84, surface, top border, icon 24 + label 12; active primary, inactive textMuted. Customer: 4 tabs. Admin: 5 tabs (label 11)
- App bar: background color, back chevron at the start (RTL → points right), title 18/700
- Profile header: primary block 236 high with rounded top corners of the device, white avatar circle 72, stats card overlapping the header bottom

## Icons
- Garments: `assets/icons/items/*.svg`, one per catalog item, matched by exact item name through `ItemCatalog` (see `docs/item-catalog.md`); fallback = `items/shirt.svg`. The admin adds items only from that fixed list (picker sheet, screen 16b)
- Logo: `assets/icons/logo.svg` (blue tile) and `logo_white.svg` (on blue)
- UI icons: SVG files in `assets/icons` traced from `docs/full-design.svg` (24 × 24 box, stroke 1.8), drawn with `SvgIcon`. No Material icons


## Splash animation (total ≈ 1.8 s, then loops the dots until the session check ends)
Static layout = `docs/screens/01-splash.png`. Motion, in order:
| Time | Element | Motion | Curve |
|---|---|---|---|
| 0–0.7 s | 4 background circles | fade 0→1 + scale 0.6→1, staggered 0 / 120 / 240 / 300 ms | easeOutCubic |
| 0.2–0.9 s | white logo tile | fade in + scale 0.5→1 with a small overshoot | easeOutBack |
| 0.6–1.3 s | hanger stroke inside the tile | drawn from start to end (path progress 0→1) | easeOut |
| 1.1–1.45 s | 3 bubbles on the logo | pop scale 0→1, staggered 100 ms, then float up/down 3 px forever (2.4 s) | easeOut / easeInOut |
| 1.3–1.8 s | "First Clean" | slide up 14 px + fade in | easeOut |
| 1.45–1.95 s | tagline | slide up 14 px + fade in | easeOut |
| 1.8 s → | 3 loading dots | opacity 0.3↔1 pulse, staggered 150 ms, loop | easeInOut |
Navigation happens when both the intro (1.8 s minimum) and the session check are done, with a 300 ms fade transition.
Implementation: one `AnimationController` with `Interval`s for the intro and a second repeating controller for bubbles and dots. Hanger = `CustomPainter` using `PathMetrics.extractPath` with the logo path from `assets/icons/logo_white.svg` (viewBox 96). No new packages. If `MediaQuery.disableAnimations` is true, show the final frame directly.
Native launch screen (Android + iOS) = plain `#1E6FD9` background, so the switch to the Flutter splash is seamless.

## Navigation (go_router)
Redirect logic: no token → `/login` · role User → `/home` · role Admin/SuperAdmin → `/admin/orders`. Splash checks the stored token.

| # | Screen | Route | Image | API |
|---|---|---|---|---|
| 1 | Splash | `/splash` | 01-splash | — |
| 2 | Login | `/login` | 02-login | auth (see gaps) |
| 3 | Register | `/register` | 03-register | auth (see gaps) |
| 4 | Role routing | (router redirect, not a screen) | 04-role-routing | JWT role claim |
| 5 | Customer home | `/home` (tab 1) | 05-customer-home | GET User/Items/GetAll |
| 6 | Item + services | `/home/item/:itemId` | 06-customer-item-services | from catalog state |
| 7 | Cart & checkout | `/cart` (tab 3) | 07-customer-cart-checkout | GET User/Addresses/GetMyAddresses · POST User/Orders/Create |
| 8 | Add address | `/cart/address/new` and `/profile/addresses/new` | 08-customer-add-address | POST User/Addresses/Create |
| 9 | Order success | `/order-success/:orderId` | 09-customer-order-success | result of Create |
| 10 | My orders | `/orders` (tab 2) | 10-customer-my-orders | GET User/Orders/GetMyOrders |
| 11 | Order details | `/orders/:orderId` | 11-customer-order-details | GET User/Orders/GetDetails/{id} |
| 12 | Customer profile | `/profile` (tab 4) | 12-customer-profile | addresses + orders counts |
| 12b | Profile details | `/profile/details` and `/admin/profile/details` | none, styled as the contact card of 19 | session only |
| 13 | Admin orders | `/admin/orders` (tab 1) | 13-admin-orders | GET Admin/Orders/GetAll · GetAllStatuses |
| 14 | Admin order details | `/admin/orders/:orderId` | 14-admin-order-details | GetDetails · UpdateStatus · UpdateItemStatus · GetAllItemStatuses · Persons/GetById |
| 15 | Offline order | `/admin/orders/offline` | 15-admin-offline-order | POST Admin/Orders/CreateOfflineOrder |
| 16 | Items & services | `/admin/items` (tab 2) | 16-admin-items-services | Items Create · CreateService · UpdateService · Delete |
| 17 | Create coupon | `/admin/coupons` (tab 3) | 17-admin-create-coupon | POST Admin/Coupons/Create |
| 18 | Users | `/admin/users` (tab 4) | 18-admin-users | GET Admin/Persons/GetAll |
| 19 | User details | `/admin/users/:personId` | 19-admin-user-details | GET Admin/Persons/GetById/{id} |
| 20 | Admin profile | `/admin/profile` (tab 5) | 20-admin-profile | counts from GetAll |

## Screen behaviour
- **Home**: greeting with first name, cart icon with count badge, search filters items locally, promo banner (hidden until `AppConfig.showPromoBanner` is true), 3-column item grid (icon tile, name, "من {min price} ج"). Tap → item page.
- **Item page**: big icon hero, services as selectable cards (radio, name, "جاهز خلال {days}", price), quantity stepper (min 1), bottom panel with total + longest duration + "أضف للسلة". Cart key = `itemServiceID`.
- **Cart**: cart lines (icon, name, "{service} · {qty} × {price} ج", line total, swipe or long-press to remove), address radio cards from GetMyAddresses + "عنوان جديد" link, coupon field with apply/cancel states, estimate invoice, "تأكيد الطلب". On success clear cart and go to success with the server totals. Show API 400 messages in Arabic: Address not found / One or more items are not available / Invalid or expired coupon.
- **Add address**: area, street, building + apartment (half-width pair), phone, landmark (optional). After create → refetch addresses and select the newest.
- **Order success**: check icon, order number, subtotal, discount, total, two buttons.
- **My orders**: cards (icon tile, "طلب #{id}", "الإجمالي {total} ج", status badge, chevron). Pull to refresh.
- **Order details**: order status card, horizontal stepper of order statuses, one card per order item (group): icon, "{item} · {service}", "{qty} × {unitPrice} = {subTotal}", expected delivery date, status badge. Invoice card.
- **Customer profile**: blue header (avatar initial, name, phone), stats (orders count, active orders, total spent from GetMyOrders), one menu section الحساب (بياناتي الشخصية, عناويني), then logout directly under it. No settings section and no language row. بياناتي الشخصية opens a read-only card with the name and phone. تغيير كلمة السر is hidden until the API supports it.
- **Admin orders**: title + counts, search, segmented الكل/أونلاين/أوفلاين (personID ≠ null → online, customerID ≠ null → offline), status chips from GetAllStatuses, order cards (number, source tag, total, status badge), FAB "أوردر أوفلاين".
- **Admin order details**: source tag in app bar, customer card (online → Persons/GetById(personID); offline → show "عميل أوفلاين #{customerID}"), order status select (UpdateStatus), one card per order item with its own status select (UpdateItemStatus) — status changes for the whole group, invoice card. Optimistic update with rollback on failure.
- **Offline order**: full name (required), phone + address (optional, half-width pair), item + service dropdowns from Items/GetAll with "إضافة", added lines with delete, estimate total + note that the server computes the final total, "إنشاء الأوردر".
- **Items & services**: add-item button, expandable item cards; expanded shows services (name, days, price, edit icon → bottom sheet for price + days → UpdateService), "+ إضافة خدمة للصنف ده" → bottom sheet (name, price, days → CreateService), delete item (confirm dialog → Delete).
- **Create coupon**: code, type segmented نسبة ٪ / مبلغ ثابت (Percentage/Fixed), value (≤100 for percentage), max uses (optional), expiry date picker (optional, future only), info box, "إنشاء الكوبون".
- **Users**: search, chips الكل/عملاء/أدمن, user cards (avatar initial, full name, phone, email, role badge, chevron). The internal `@firstclean.invalid` email is never shown; the phone takes its place.
- **User details**: avatar, name, role badge, account id, contact card, addresses list.
- **Admin profile**: blue header with role badge, stats (all orders, pending, online), menu sections الحساب and المغسلة (shortcuts to items, coupons, users), logout. No settings section. Same بياناتي الشخصية page and no تغيير كلمة السر.

## Auth decision (product owner)
- Register = first name, last name, phone number, password (+ confirm). **No email. No OTP**
- Login = phone number + password. Phone field has a fixed `+20` prefix box; send the number as the backend expects (confirm format with backend)
- No forgot-password screen for now
- The backend stays email based. `auth_api.dart` builds the internal email `<01XXXXXXXXX>@firstclean.invalid` for register, login and refresh. The user never sees it
- The app always sends role `User` on register
- Login is phone only for customers and admins: no email field, link or mode. Letters and emails are rejected as an invalid phone. A stored session whose login is not a phone is dropped at startup
- The login screen ends with the create-account row. There is no footer note

## Notifications decision (product owner)
- The backend has no notifications. The app shows no notification rows, switches or settings for customers or admins

## Known API gaps (build UI, keep action disabled, report them)
- The server rejects `Admin` registration, so admin accounts must be created on the backend
- `itemServiceID` 0 is rejected by Orders/Create ("Invalid item"). Services with ID 0 are hidden in the catalog, item page and offline order through `GetOrderableItems`. Admin items management still lists them
- No admin account yet: build and test the admin phases against a fake backend, verify live later
- Once an admin token exists, complete `StatusMapper` from GetAllStatuses and GetAllItemStatuses
- No coupons list endpoint
- No profile update / change password endpoints
- No endpoint for offline customer info (only `customerID`)
- Full status lists come only from GetAllStatuses / GetAllItemStatuses
