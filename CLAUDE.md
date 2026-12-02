# First Clean — Flutter app

One Flutter app for a laundry business. After login, the backend role decides the experience:
`User` → customer screens, `Admin` / `SuperAdmin` → admin screens.

Read these before any task:
- `docs/design-spec.md` — colors, typography, spacing, components, every screen and its route
- `docs/screens/*.png` — the pixel reference for each screen. Open the matching image before building or changing a screen
- `docs/api.md` — the backend contract. Never invent endpoints or fields
- `assets/icons/` — logo and garment icons (SVG)

## Stack
- Flutter stable, Dart 3, null safety
- State: `flutter_bloc` (Cubit + sealed/freezed states)
- DI: `get_it` + `injectable`
- Routing: `go_router` with `StatefulShellRoute.indexedStack` for both bottom navigations
- Network: `dio` + interceptors (auth header, 401 → logout, error mapping)
- Models: `freezed` + `json_serializable`
- Errors: `fpdart` `Either<Failure, T>` from repositories
- Storage: `flutter_secure_storage` for the token
- Role: decode the JWT with `jwt_decoder`
- SVG: `flutter_svg`
- Font: Cairo bundled in `assets/fonts` (Regular 400, SemiBold 600, Bold 700)

## Architecture — feature-first clean architecture
```
lib/
  main.dart
  app.dart
  core/
    config/        env, api constants, endpoints
    di/            get_it setup
    error/         failures, exceptions, dio error mapper
    network/       dio client, interceptors, ApiResponse<T>
    router/        app_router.dart, routes.dart, guards
    theme/         app_colors, app_text_styles, app_dimens, app_radius, app_theme
    utils/         formatters (money, dates, days), status mapper, validators
    widgets/       shared UI kit (buttons, fields, cards, badges, app bars, nav bars, loaders, empty/error states)
  features/
    auth/          login, register, session, role
    catalog/       items + services (customer home, item page)
    cart/          cart state (local), checkout
    addresses/     list + create
    orders/        customer orders list + details
    profile/       customer + admin profile
    admin_orders/  all orders, details, status updates, offline order
    admin_items/   items + services management
    admin_coupons/ create coupon
    admin_users/   persons list + details
```
Each feature: `data/` (datasources, models, repository impl) · `domain/` (entities, repository contracts, use cases) · `presentation/` (cubits, pages, widgets).

## Code rules (strict)
- No comments anywhere. No TODO comments. Names must explain the code
- Small files: aim under 80 lines, hard limit 120. One public widget per file
- `build` methods stay short: split every visual section into its own widget file inside the feature's `presentation/widgets/`
- Pages only compose widgets and listen to cubits. No logic, no styling details in pages
- No hard-coded colors, font sizes, radii, paddings or strings in widgets. Use `AppColors`, `AppTextStyles`, `AppDimens`, `AppRadius`, `AppStrings`
- `const` constructors everywhere possible. Prefer `StatelessWidget`
- No `setState` for business state. Cubits only
- Repositories return `Either<Failure, T>`. Cubits never touch Dio
- Money and dates are formatted only through `core/utils` formatters
- The app is Arabic and RTL: `locale: Locale('ar')`, `Directionality` RTL from `MaterialApp`
- Run `dart format .` and `flutter analyze` after each task. Zero warnings is required
- Do not add packages beyond the stack list without asking

## Behaviour rules
- Match the reference images exactly: layout, order of sections, colors, radii, font sizes and weights, icons
- Every screen has loading, empty and error states using the shared widgets
- Statuses come from the API in English. Show them in Arabic with the colors in `docs/design-spec.md` through one mapper
- The server computes all totals. The client shows estimates in the cart only
- When the API has no endpoint for something in the design, build the UI and leave the action disabled. List these gaps in your final message, never in code
- Never send Arabic text to the live server with curl (or any shell argument) from the Windows shell: it arrives as `?` characters. Send it through the app's own data layer or a Dart script, so the request body is UTF-8
