<div align="center">

<img src="assets/app_icon/app_icon.png" width="96" alt="First Clean logo" />

# First Clean

**A laundry ordering and management app built with Flutter.**

One app, two experiences: customers order washing, ironing and dry cleaning from their phone,
and the laundry team manages every order, item, price and coupon from the same app.

Arabic UI · Right-to-left · Android & iOS

</div>

---

## Overview

After login the app reads the role from the backend token and opens the matching experience:

- **Customer** (`User`): browse garments and services, build a cart, pick a delivery address, place the order and follow each piece through washing, ironing and delivery.
- **Admin** (`Admin` / `SuperAdmin`): see all online and walk-in orders, update the status of each order and each piece, manage the catalog and prices, create coupons and look up customers.

The interface is fully in Arabic (Egyptian dialect) with a right-to-left layout and the Cairo typeface.

## Features

### For customers
- **Catalog** (الرئيسية): garment grid with icons, search, and the starting price of each item.
- **Item page**: choose a service (غسيل وكوي، كوي فقط، تنظيف جاف…), see price and turnaround time, set the quantity.
- **Cart & checkout** (السلة): edit pieces, choose or add a delivery address, apply a coupon code, see an estimated total. The server computes the final amount.
- **Order confirmation**: order number, totals, discount and the earliest expected delivery date.
- **My orders** (طلباتي): every order with its current status in color.
- **Order tracking**: a progress line across the four order stages, plus a status and expected delivery date for each piece.
- **Profile** (حسابي): order stats, personal details, saved addresses, logout.

### For admins
- **Orders dashboard** (الطلبات): all orders, filtered by channel (online / walk-in) and by status.
- **Order details**: customer card, order status and a status for every piece (قيد الغسيل → تم الغسيل → تم الكي → تم الانتهاء).
- **Walk-in order** (أوردر أوفلاين): create an order for a customer at the counter, with items and services from the live catalog.
- **Items & services** (الأصناف والخدمات): add garments from a ready icon catalog, add services, edit prices and turnaround days, delete items.
- **Coupons** (الكوبونات): percentage or fixed discount, optional usage limit and expiry date.
- **Users** (المستخدمين): every registered account, filtered by role, with contact details and addresses.
- **Admin profile**: order summary and account details.

### Across the app
- Persistent sessions with silent token refresh and graceful handling of expired sessions.
- Loading, empty, error and offline states on every screen.
- One status mapper: statuses arrive from the API and are shown in Arabic with consistent colors.
- Money and dates formatted in one place; server time zone handled explicitly.

## Screenshots

> Captured on a Pixel 8 emulator using the built-in demo backend (sample data, see [Demo mode](#demo-mode)).

### Getting started

<table>
  <tr>
    <td align="center"><img src="screenshots/01-splash.png" width="200" /><br /><sub>Splash</sub></td>
    <td align="center"><img src="screenshots/02-login.png" width="200" /><br /><sub>Login · تسجيل الدخول</sub></td>
    <td align="center"><img src="screenshots/03-register.png" width="200" /><br /><sub>Register · حساب جديد</sub></td>
  </tr>
</table>

### Customer

<table>
  <tr>
    <td align="center"><img src="screenshots/04-home.png" width="200" /><br /><sub>Home · الرئيسية</sub></td>
    <td align="center"><img src="screenshots/05-item-services.png" width="200" /><br /><sub>Choose a service · اختار الخدمة</sub></td>
    <td align="center"><img src="screenshots/06-cart-checkout.png" width="200" /><br /><sub>Cart & checkout · السلة</sub></td>
    <td align="center"><img src="screenshots/07-add-address.png" width="200" /><br /><sub>New address · عنوان جديد</sub></td>
  </tr>
  <tr>
    <td align="center"><img src="screenshots/08-order-success.png" width="200" /><br /><sub>Order placed · طلبك اتسجّل</sub></td>
    <td align="center"><img src="screenshots/09-my-orders.png" width="200" /><br /><sub>My orders · طلباتي</sub></td>
    <td align="center"><img src="screenshots/10-order-details.png" width="200" /><br /><sub>Order tracking · تفاصيل الطلب</sub></td>
    <td align="center"><img src="screenshots/11-profile.png" width="200" /><br /><sub>Profile · حسابي</sub></td>
  </tr>
  <tr>
    <td align="center"><img src="screenshots/12-personal-details.png" width="200" /><br /><sub>Personal details · بياناتي الشخصية</sub></td>
    <td align="center"><img src="screenshots/13-my-addresses.png" width="200" /><br /><sub>Addresses · عناويني</sub></td>
    <td></td>
    <td></td>
  </tr>
</table>

### Admin

<table>
  <tr>
    <td align="center"><img src="screenshots/14-admin-orders.png" width="200" /><br /><sub>Orders · الطلبات</sub></td>
    <td align="center"><img src="screenshots/15-admin-order-details.png" width="200" /><br /><sub>Order details & statuses</sub></td>
    <td align="center"><img src="screenshots/16-admin-offline-order.png" width="200" /><br /><sub>Walk-in order · أوردر أوفلاين</sub></td>
    <td align="center"><img src="screenshots/17-admin-items.png" width="200" /><br /><sub>Items & services · الأصناف والخدمات</sub></td>
  </tr>
  <tr>
    <td align="center"><img src="screenshots/18-admin-add-item.png" width="200" /><br /><sub>Add item · إضافة صنف</sub></td>
    <td align="center"><img src="screenshots/19-admin-create-coupon.png" width="200" /><br /><sub>New coupon · كوبون جديد</sub></td>
    <td align="center"><img src="screenshots/20-admin-users.png" width="200" /><br /><sub>Users · المستخدمين</sub></td>
    <td align="center"><img src="screenshots/21-admin-user-details.png" width="200" /><br /><sub>User details · بيانات المستخدم</sub></td>
  </tr>
  <tr>
    <td align="center"><img src="screenshots/22-admin-profile.png" width="200" /><br /><sub>Admin profile · حسابي</sub></td>
    <td></td>
    <td></td>
    <td></td>
  </tr>
</table>

## Tech stack

| Area | Choice |
|---|---|
| Framework | Flutter (stable), Dart 3 with null safety |
| Architecture | Feature-first Clean Architecture (data · domain · presentation) |
| State management | `flutter_bloc` (Cubits with sealed / freezed states) |
| Navigation | `go_router` with `StatefulShellRoute.indexedStack` for both bottom navigations and role-based redirects |
| Networking | `dio` with interceptors for the auth header, token refresh, logout on 401 and error mapping |
| Dependency injection | `get_it` + `injectable` |
| Models | `freezed` + `json_serializable` |
| Error handling | `fpdart` `Either<Failure, T>` returned from every repository |
| Storage | `flutter_secure_storage` for the session |
| Auth | JWT role and expiry read with `jwt_decoder` |
| UI | `flutter_svg` icons, bundled Cairo font, Arabic RTL localization |
| Testing | `flutter_test` widget and unit tests over a fake HTTP adapter |

## Project structure

```
lib/
├── main.dart
├── app.dart
├── core/
│   ├── config/      API base URL, endpoints, asset paths, item icon catalog
│   ├── di/          get_it / injectable setup
│   ├── error/       failures, exceptions, Dio error mapping
│   ├── network/     Dio client, interceptors, API response envelope
│   ├── router/      routes, shells, role guards and redirects
│   ├── session/     token storage, claims, refresh, expiry
│   ├── theme/       colors, text styles, spacing, radii, theme
│   ├── utils/       money / date / days formatters, status mapper, validators
│   └── widgets/     shared UI kit: buttons, fields, cards, badges, app bars, states
└── features/
    ├── auth/            login, register, session, role routing
    ├── catalog/         items and services (home, item page)
    ├── cart/            local cart and checkout
    ├── addresses/       address list and creation
    ├── orders/          customer orders and tracking
    ├── profile/         customer profile
    ├── admin_orders/    all orders, details, status updates, walk-in orders
    ├── admin_items/     items and services management
    ├── admin_coupons/   coupon creation
    ├── admin_users/     users list and details
    └── admin_profile/   admin profile

demo/   debug-only fake backend used for screenshots and offline demos
test/   unit and widget tests
```

Each feature follows the same layout:

```
feature/
├── data/           remote data sources, models, repository implementations
├── domain/         entities, repository contracts, use cases
└── presentation/   cubits, pages, widgets
```

## Getting started

### Requirements
- Flutter SDK (stable channel) with Dart 3
- Android Studio or Xcode with an emulator, simulator or device

### Run

```bash
git clone https://github.com/noryaser034/first-clean.git
cd first-clean
flutter pub get
flutter run
```

Generated code (`*.freezed.dart`, `*.g.dart`, `injection.config.dart`) is committed. After changing a model or an injectable class, regenerate it:

```bash
dart run build_runner build --delete-conflicting-outputs
```

### Tests and analysis

```bash
flutter analyze
flutter test
```

### Demo mode

The `demo/` entry point swaps the network layer for an in-memory backend with sample Arabic data, so every screen can be explored without the live server:

```bash
flutter run -t demo/main.dart
```

| Role | Phone | Password |
|---|---|---|
| Customer | `01012345678` | any |
| Admin | `01099887766` | any |

Demo mode runs only in debug builds. It refuses to start in profile or release mode, and the default entry point never imports it, so it is not part of the release app.

The shared widget gallery is available in debug and profile builds with `flutter run --route=/kit`.

## Release build

Build with Dart obfuscation and keep the split debug symbols to decode crash stack traces later:

```bash
# Android APK
flutter build apk --release --obfuscate --split-debug-info=build/symbols

# Android App Bundle (Google Play)
flutter build appbundle --release --obfuscate --split-debug-info=build/symbols

# iOS
flutter build ipa --release --obfuscate --split-debug-info=build/symbols
```

To read an obfuscated stack trace:

```bash
flutter symbolize -i <stack-trace-file> -d build/symbols/app.android-arm64.symbols
```

Keep `build/symbols` for every published version; it is not committed to the repository.
