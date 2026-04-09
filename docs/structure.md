> **Do cheezen:** Neeche wala tree **ideal / full-scale template** hai (har nayi app mein poora hona zaroori nahin).  
> **Is repo (`asif_codes_custom`) mutabiq hai?** **Partially** — same layers ka idea (app → core → data → presentation → services) match karta hai, lekin tum **feature-first** use kar rahe ho (`features/<x>/domain|data`) aur kai template folders abhi **implement nahin** (splash, auth screens, DI modules, `config/` root, wagaira).  
> Poora **as-is map** file ke **end** pe section **“Repo: `lib/` vs yeh doc”** mein hai.

---

## Reference template (`lib/` — ideal)

lib/
├── main.dart                          # App entry point, runs bootstrap

├── app/                               # App-level configuration
│   ├── app.dart                       # Main app widget (MaterialApp/CupertinoApp)
│   ├── bootstrap.dart                 # App initialization (called before runApp)
│   ├── constants/
│   │   ├── app_constants.dart         # App-wide constants (app name, version, etc.)
│   │   └── environment.dart           # Environment config (dev/staging/prod)
│   ├── di/                            # Dependency Injection
│   │   ├── injector.dart              # Service locator setup
│   │   └── modules/
│   │       ├── network_module.dart    # Dio, API client registration
│   │       └── storage_module.dart    # SharedPrefs, DB registration
│   ├── routes/
│   │   ├── app_routes.dart            # Route name constants
│   │   ├── app_pages.dart             # Route mappings (name -> widget)
│   │   └── route_middleware.dart      # Auth guards, route interceptors
│   └── theme/
│       ├── app_theme.dart             # Theme configuration entry point
│       ├── app_colors.dart            # Color palette
│       ├── app_text_styles.dart       # Text style definitions
│       └── app_theme_data.dart        # ThemeData builder

├── core/                             # Core utilities (NO BUSINESS LOGIC)
│   ├── base/
│   │   ├── base_view.dart            # Base View widget for all screens
│   │   ├── base_viewmodel.dart       # Base ViewModel with common methods
│   │   └── base_state.dart           # Base state for ViewModels
│   ├── constants/
│   │   ├── api_constants.dart        # API URLs, endpoints, headers
│   │   ├── asset_constants.dart      # Asset paths (images, fonts)
│   │   └── string_constants.dart     # Static strings, error messages
│   ├── enums/
│   │   ├── request_state.dart        # Loading/Success/Error states
│   │   ├── view_state.dart           # Idle/Busy/Empty states
│   │   └── environment_type.dart     # Dev/Staging/Prod
│   ├── exceptions/
│   │   ├── app_exception.dart        # Base custom exception class
│   │   ├── network_exception.dart    # Network related errors
│   │   └── cache_exception.dart      # Cache/storage errors
│   ├── extensions/
│   │   ├── context_extensions.dart   # Context helpers (snackbar, dialogs)
│   │   ├── string_extensions.dart    # String validations, manipulations
│   │   ├── date_extensions.dart      # Date formatting, calculations
│   │   └── list_extensions.dart      # List operations, filters
│   ├── helpers/
│   │   ├── validation_helper.dart    # Form validation helpers
│   │   ├── date_time_helper.dart     # Date/time calculations
│   │   ├── number_helper.dart        # Number conversions, rounding
│   │   └── permission_helper.dart    # Permission check & request
│   ├── network/
│   │   ├── api_client.dart           # Dio HTTP client wrapper
│   │   ├── api_interceptor.dart      # Request/Response interceptors
│   │   ├── api_response.dart         # Standard API response model
│   │   └── endpoints/
│   │       ├── auth_endpoints.dart   # Auth API paths
│   │       └── user_endpoints.dart   # User API paths
│   ├── storage/
│   │   ├── local_storage.dart        # SharedPreferences wrapper
│   │   ├── secure_storage.dart       # FlutterSecureStorage wrapper
│   │   └── storage_keys.dart         # Storage key constants
│   ├── utils/
│   │   ├── logger.dart               # Logging utility (debugPrint wrapper)
│   │   ├── validators.dart           # Common validation functions
│   │   └── formatters.dart           # Data formatting functions
│   └── widgets/
│       ├── custom_button.dart        # Reusable button widget
│       ├── custom_textfield.dart     # Reusable input field
│       ├── custom_appbar.dart        # Custom app bar
│       ├── loading_widget.dart       # Loader indicator
│       ├── error_widget.dart         # Error display widget
│       └── empty_state_widget.dart   # Empty data placeholder

├── data/                            # Data Layer (Repository Implementations)
│   ├── datasources/
│   │   ├── remote/
│   │   │   ├── auth_remote_datasource.dart    # Auth API calls
│   │   │   ├── user_remote_datasource.dart    # User API calls
│   │   │   └── home_remote_datasource.dart    # Home API calls
│   │   └── local/
│   │       ├── auth_local_datasource.dart     # Auth local cache
│   │       ├── user_local_datasource.dart     # User local cache
│   │       └── database/
│   │           ├── app_database.dart          # Floor/SQFlite DB setup
│   │           ├── dao/
│   │           │   ├── user_dao.dart          # User DB operations
│   │           │   └── product_dao.dart       # Product DB operations
│   │           └── entities/
│   │               ├── user_entity.dart       # DB user model
│   │               └── product_entity.dart    # DB product model
│   ├── models/                       # Data Models (JSON serializable)
│   │   ├── request/
│   │   │   ├── login_request.dart    # Login request payload
│   │   │   └── signup_request.dart   # Signup request payload
│   │   └── response/
│   │       ├── login_response.dart   # Login response parser
│   │       ├── user_response.dart    # User data parser
│   │       └── error_response.dart   # Error response parser
│   └── repositories/                 # Repository Implementations
│       ├── auth_repository_impl.dart     # Implements AuthRepository
│       ├── user_repository_impl.dart     # Implements UserRepository
│       └── home_repository_impl.dart     # Implements HomeRepository

├── domain/                          # Domain Layer (Business Logic)
│   ├── entities/                    # Business Entities
│   │   ├── user.dart                # User business model
│   │   ├── product.dart             # Product business model
│   │   └── order.dart               # Order business model
│   ├── repositories/                # Abstract Repositories
│   │   ├── auth_repository.dart     # Abstract auth methods
│   │   ├── user_repository.dart     # Abstract user methods
│   │   └── home_repository.dart     # Abstract home methods
│   └── usecases/                    # Use Cases / Interactors
│       ├── auth/
│       │   ├── login_usecase.dart   # Login business logic
│       │   ├── signup_usecase.dart  # Signup business logic
│       │   └── logout_usecase.dart  # Logout business logic
│       ├── user/
│       │   ├── get_user_profile_usecase.dart  # Get profile logic
│       │   └── update_user_usecase.dart       # Update user logic
│       └── home/
│           └── get_home_data_usecase.dart     # Home data logic

├── presentation/                    # Presentation Layer (UI)
│   ├── screens/                     # Screens/Pages
│   │   ├── splash/
│   │   │   ├── splash_screen.dart   # Splash UI
│   │   │   └── splash_viewmodel.dart # Splash logic
│   │   ├── auth/
│   │   │   ├── login_screen.dart    # Login UI
│   │   │   ├── signup_screen.dart   # Signup UI
│   │   │   ├── forgot_password_screen.dart # Forgot password UI
│   │   │   └── viewmodels/
│   │   │       ├── login_viewmodel.dart   # Login logic
│   │   │       └── signup_viewmodel.dart  # Signup logic
│   │   ├── home/
│   │   │   ├── home_screen.dart     # Home UI
│   │   │   ├── home_viewmodel.dart  # Home logic
│   │   │   └── widgets/
│   │   │       ├── home_appbar.dart      # Home app bar
│   │   │       ├── home_banner.dart      # Banner carousel
│   │   │       └── home_product_list.dart # Product grid/list
│   │   ├── profile/
│   │   │   ├── profile_screen.dart  # Profile UI
│   │   │   ├── profile_viewmodel.dart # Profile logic
│   │   │   └── widgets/
│   │   │       └── profile_header.dart  # Profile header widget
│   │   └── settings/
│   │       ├── settings_screen.dart # Settings UI
│   │       ├── settings_viewmodel.dart # Settings logic
│   │       └── widgets/
│   │           └── settings_tile.dart  # Settings list tile
│   │
│   ├── widgets/                     # Reusable Shared Widgets
│   │   ├── common/
│   │   │   ├── custom_button.dart    # App-wide button
│   │   │   ├── custom_textfield.dart # App-wide input
│   │   │   ├── custom_appbar.dart    # App-wide app bar
│   │   │   ├── loading_indicator.dart # App-wide loader
│   │   │   ├── error_view.dart       # App-wide error view
│   │   │   └── empty_view.dart       # App-wide empty state
│   │   ├── dialogs/
│   │   │   ├── alert_dialog.dart     # Alert popup
│   │   │   ├── confirm_dialog.dart   # Yes/No confirmation
│   │   │   └── loading_dialog.dart   # Loading overlay
│   │   └── bottom_sheets/
│   │       ├── custom_bottom_sheet.dart  # Bottom sheet wrapper
│   │       └── filter_bottom_sheet.dart  # Filter options sheet
│   │
│   └── providers/                   # State Management Providers
│       ├── auth_provider.dart       # Auth state (logged in/out)
│       ├── theme_provider.dart      # Theme state (light/dark)
│       ├── language_provider.dart   # Language state
│       └── notification_provider.dart # Notification state

├── config/                          # Configuration Files
│   ├── env/
│   │   ├── env_config.dart          # Environment config interface
│   │   ├── dev_config.dart          # Dev environment values
│   │   ├── prod_config.dart         # Production environment values
│   │   └── staging_config.dart      # Staging environment values
│   └── flavors/
│       ├── flavor_config.dart       # Flavor config (free/paid)
│       └── flavor_builder.dart      # Flavor-specific builders

├── services/                        # External Services
│   ├── api/
│   │   ├── api_service.dart         # API service wrapper
│   │   └── api_endpoints.dart       # All API endpoint URLs
│   ├── notification/
│   │   ├── fcm_service.dart         # Firebase Cloud Messaging
│   │   ├── local_notification_service.dart # Local push notifications
│   │   └── notification_handler.dart # Handle notification clicks
│   ├── analytics/
│   │   └── analytics_service.dart   # Firebase/GA analytics
│   ├── payment/
│   │   ├── payment_service.dart     # Payment gateway interface
│   │   └── payment_gateways/
│   │       ├── easypaisa_service.dart # Easypaisa integration
│   │       └── jazzcash_service.dart  # JazzCash integration
│   └── location/
│       ├── location_service.dart    # GPS location fetching
│       └── geocoding_service.dart   # Address from coordinates

├── utils/                          # Utility Functions
│   ├── logger/
│   │   ├── app_logger.dart          # App-wide logging
│   │   └── log_printer.dart         # Log formatting
│   ├── validators/
│   │   ├── email_validator.dart     # Email format validation
│   │   ├── password_validator.dart  # Password strength check
│   │   └── phone_validator.dart     # Phone number validation
│   ├── formatters/
│   │   ├── date_formatter.dart      # Date to string conversion
│   │   ├── currency_formatter.dart  # Price formatting (PKR/USD)
│   │   └── number_formatter.dart    # Number formatting
│   └── permissions/
│       ├── permission_handler.dart  # Permission request wrapper
│       └── permission_constants.dart # Permission types

└── mixins/                         # Reusable Mixins
    ├── validation_mixin.dart        # Form validation helpers
    ├── loading_mixin.dart           # Loading state management
    ├── error_handler_mixin.dart     # Error catching & handling
    └── snackbar_mixin.dart          # Snackbar show helper

---

## Repo: `lib/` vs yeh doc (asif_codes_custom)

### Jawab seedha

**Poori mutabiqat (100% tree match)? — Nahi.**  
Yeh doc **badi production app** ka **reference template** hai. Tumhari `lib/` **same philosophy** follow karti hai (layers, MVVM-style presentation, DI, core utilities) lekin **structure thodi different** hai: zyada logic **`features/<name>/`** ke andar **domain + data** mein split hai, globally **`domain/` + `data/repositories/`** poori doc jaisa heavy **nahi** hai.

### Jo cheezen match / near-match karti hain

| Doc (template) | Tumhari `lib` (actual) |
|------------------|-------------------------|
| `app/app.dart`, `bootstrap` | `app/app.dart`, `app/bootstrap.dart` |
| `app/di/injector` | `app/di/locator.dart` (GetIt; modules alag files mein **nahi**) |
| `app/routes/*` | `app/router/app_router.dart` (single file; `app_routes` constants isi class mein) |
| `app/theme/*` | `app/theme/app_theme.dart`, `app_colors.dart`, `app_text_style.dart` |
| env / base URL | `app/config/app_config.dart`, `app/config/api_endpoints.dart` |
| `core/base/base_viewmodel` | `core/base/base_view_model.dart` |
| `core/constants/*` | `core/constants/app_strings.dart`, `app_images.dart`, `app_constant.dart` |
| exceptions / errors | `core/error/*` (`app_exception`, `failure`, `error_handler`, `exceptions`) |
| `core/network` | **Is repo mein global `core/network/` folder nahi** — HTTP mostly `app/di` + `Dio` + future mein banao |
| `core/storage` | **`data/datasources/local/storage/`** + `BaseLocalStorageService` (doc jaisa `core/storage/` path nahi) |
| `presentation/screens/*` | `presentation/screens/home/`, `products/` + nested `viewmodel/` |
| reusable widgets | `presentation/widgets/common/widgets/*` + `presentation/widgets/responsive/*` |
| `shared/widgets` | `shared/widgets/widgets.dart` → presentation exports |
| `services/notification` | `services/notification/notifications/*` (FCM, sound, bootstrap placeholder) |
| `utils/logger` | `utils/logger/logger_customizations/*` |
| global `domain/usecases` tree | **`domain/usecase.dart`** sirf base class; **use cases zyada tar `features/*/domain/usecases/`** |
| global `data/repositories` | **Implementations `features/*/data/repositories/`** + `data/datasources/*` |
| `features` folder doc mein | Doc **root** `domain/` / `data/` stress karti hai; tum **feature-sliced** ho (`features/home`, `features/products`) |

### Doc mein hai, abhi `lib` mein missing (ya stub level)

- Root **`config/env`**, **`flavors/`** — nahi.
- **`app/constants/`** (`app_constants`, `environment`) — nahi; env `app_config` + `core/constants` mix.
- **DI `modules/`** (`network_module`, `storage_module`) — nahi.
- **`route_middleware` / auth guards** — nahi.
- **`core/enums`**, **`core/extensions`** — nahi.
- **`core/helpers/*`** — nahi; helpers **`app/helpers/`** mein hain.
- **`core/network/*`** (api_client, interceptors alag) — nahi.
- **`core/widgets/*`** — nahi; widgets **presentation** + **shared** mein.
- **`data/...` full** (auth/user/home remote DS, DB, dao, global `models/request|response`, global `repositories/*_impl`) — **nahi**; sirf **local storage + sample remote JSON** + feature repos.
- Global **`domain/entities`**, **`domain/repositories`**, **`domain/usecases/auth|user|home`** — **nahi**; ye sab **per-feature** `features/` ke under hai.
- **Screens:** splash, auth, profile, settings — **nahi**.
- **`presentation/widgets/dialogs`**, **`bottom_sheets`** — nahi.
- **`presentation/providers/*`** — nahi; **`app/providers/*`** use ho rahe.
- **`services/api`**, **analytics**, **payment**, **location** — nahi (sirf notification chunk).
- **`utils/validators`**, **`formatters`**, **`permissions`** split — nahi (validators `app/helpers/validator_helper` / core utils agar add karo).
- **`mixins/`** — nahi.

### As-is directory (high level)

```
lib/
├── main.dart
├── app/           app.dart, bootstrap, config/, di/, router/, theme/, providers/, helpers/, utils/, index.dart
├── core/          base/, constants/, error/, localization/, types/, index.dart
├── data/          datasources/local/storage/, datasources/remote/
├── domain/        usecase.dart
├── features/      home/, products/  (each: data/, domain/, presentation/widgets where used)
├── presentation/  screens/, widgets/
├── services/      notification/notifications/
├── shared/        widgets/
└── utils/         logger/
```

### Agar doc ke **zyada qareeb** jana ho (optional checklist)

1. `core/network/` banao + `Dio` wrapper wahan shift karo (ab locator mein seedha `Dio`).
2. Ya to root `domain/` + `data/repositories/` expand karo **ya** doc update rakho ke **feature-first** official pattern hai (recommended: doc ko hi “hybrid” declare karna, jo ab is section mein hai).
3. `app/routes/` split: `app_routes.dart` + `app_pages.dart`.
4. DI modules: `app/di/modules/network_module.dart` etc.
5. `presentation/providers/` vs `app/providers/` — ek hi jagah decide karo.

**Note:** Poori template ek saath implement karna zaroori nahin; **starter** ke liye tumhara **feature + presentation + app/core** setup **consistent** hai — bas yeh doc ab **clear** kar deti hai ke kya **ideal** hai aur tum **kahan** stand karte ho.