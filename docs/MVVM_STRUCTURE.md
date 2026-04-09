# Flutter MVVM — `lib` folder / file guide

Yeh doc batata hai ke **`lib/`** ke andar **kya kahan rakho** aur **kyun** — next project mein bhi same pattern use kar sako.

---

### Ek line mein roadmap (Urdu–English)

**`MVVM_STRUCTURE.md` tumhe roadmap deta hai:** `main` halka, `app` puri app ko switchboard ki tarah jode, `core` sab ka common engine hai, `features` mein har kaam ki poori kahani layers mein, `shared` mein jo sab mil kar use karte ho — aur neeche checklist hai ke roz marra kaam kahan likho.

---

## Pehle — yeh structure kyun?

- **Alag feature folders:** ek module change karo to poora app touch na karna pade.
- **data / domain / presentation:** UI, business rules, aur network alag — test aur change easy.
- **core vs app vs shared:** poori app ki **base** vs **wiring** (routes, DI) vs **dobara use** UI / responsive.
- **MVVM:** View sirf dikhao; ViewModel state + use case; data layer mein asli I/O (API / save).

---

## `lib/main.dart`

**Kaam:** `WidgetsFlutterBinding` aur heavy startup **`bootstrap`** mein rakho; yahan bas **`runApp`** wala flow.

**Kyun:** Flutter ka entry point **`main`** hi hai, lekin isko **halka** rakho taake `main` clean rahe aur sari prep **`app/bootstrap.dart`** mein ek pattern ho.

---

## `lib/app/` — puri app ka “switchboard”

Yahan **screen ka business logic nahi** — sirf **MaterialApp, routes, DI, config, global providers** — matlab app ko **jorna**.

### `app/app.dart`

**Kaam:** `MaterialApp` (ya `CupertinoApp`), `theme`, `routes`, `initialRoute`.

**Kyun:** UI ka **root** ek jagah; theme aur routing **ek control** se.

### `app/bootstrap.dart`

**Kaam:** `WidgetsFlutterBinding.ensureInitialized()`, async init (jaise `setupLocator()`), phir `builder()` se root widget.

**Kyun:** `main` ke aas-paas async / init **ek hi pattern**; baar baar `main` mein na phailao.

### `app/di/locator.dart`

**Kaam:** GetIt (ya koi aur DI) — `Dio`, `SharedPreferences`, storage waghera **register**.

**Kyun:** constructors mein lambi **dependency chain** na bane; tests mein **mock** lagana asaan.

### `app/router/app_router.dart`

**Kaam:** `onGenerateRoute` / named routes — kaun sa route kis **screen** pe le jaye.

**Kyun:** navigation ki **saari jagahein** ek file; baad mein deep link / analytics add karna easy.

### `app/config/app_config.dart`

**Kaam:** environment, `baseUrl`, timeouts, default headers.

**Kyun:** dev / prod **ek jagah** switch; URL **screens mein hard-code** na ho.

### `app/config/api_endpoints.dart`

**Kaam:** relative paths jaise `/auth/login` — base URL **`app_config`** se mila ke poora URL bane.

**Kyun:** endpoints ki **list alag**; backend badle to zyada tar waqt **yahi file** update.

### `app/providers/app_providers.dart`

**Kaam:** `MultiProvider` ke liye `List<SingleChildWidget> appProviders`.

**Kyun:** `main` / `App` mein provider list **ek export**; naya global provider yahan add.

### `app/providers/app_theme_provider.dart`

**Kaam:** `ChangeNotifier` — dark / light, role-based theme waghera.

**Kyun:** theme state **poori UI tree** ke liye; agar **sirf ek feature** ka na ho to **`app/providers`** theek.

### `app/utils/app_helper.dart`

**Kaam:** keyboard dismiss, auth helpers, woh utilities jo **poori app** use kare.

**Kyun:** `core` zyada **technical** base; `app` **application-wide behaviour**. Patli line: agar sirf generic UI helper ho to **`core/utils`** bhi theek hai.

### `app/index.dart` (optional)

**Kaam:** `export` se bar bar lambe **import** kam.

**Kyun:** **farz nahi** — team chahe to rakhe.

---

## `lib/core/` — sab ka “common engine” (feature se azad)

Yahan woh code jo **kis ek screen ke liye nahi** — **poori app** chalane ke liye.

### `core/network/`

**Kaam:** `DioClient`, interceptors, `NetworkInfo`.

**Kyun:** HTTP **ek style**; har feature apna `Dio` na banaye.

### `core/local_storage/`

**Kaam:** SharedPreferences / secure storage **wrapper**.

**Kyun:** token / settings **ek jagah**; implementation badlo to har jagah na chheero.

### `core/error/`

**Kaam:** `Failure`, `AppException`, `ErrorHandler`.

**Kyun:** API error ko user message **ek system** se map.

### `core/theme/`

**Kaam:** `AppTheme`, `AppColors`, `AppTextStyle`.

**Kyun:** **design system**; har widget mein rang / font scatter na ho.

### `core/constants/`

**Kaam:** `AppStrings`, `AppImages` paths waghera.

**Kyun:** **magic strings** kam; localization ke sath align easy.

### `core/localization/`

**Kaam:** `AppLocalizations` / delegates.

**Kyun:** strings **language** ke hisaab se bant sakain.

### `core/utils/`

**Kaam:** validators, debouncer, logger — **generic** helpers.

**Kyun:** formatting / validation tools; **Flutter-free** jahan ho sake wahan better.

### `core/notifications/`

**Kaam:** FCM bootstrap, local notifications.

**Kyun:** push **ek vertical slice**; har feature folder mein na ghaseeto.

**Yad rakhna — `core` mein mat rakho:** kisi **ek user flow** ka state (woh **`features/.../presentation/viewmodel`** mein hai).

---

## `lib/features/<feature_name>/` — har kaam ki “poori kahani” layers mein

Har bada module ka **apna folder**; andar teen layer: **data → domain → presentation**.

### `data/datasources/`

**Kaam:** raw API calls, local file — **sirf I/O**.

**Kyun:** network / path badle to **yahi touch**; ViewModel ko URL ka scene na ho.

### `data/models/`

**Kaam:** JSON ↔ Dart DTOs (`fromJson` / `toJson`).

**Kyun:** server ki **shape** yahan; domain entity alag ho to map yahan ya **repository** mein.

### `data/repositories/`

**Kaam:** domain wala **abstract repository** `implement` karo; datasources **jodo**.

**Kyun:** data layer ka **ek gate**; cache / retry yahan suit.

### `domain/repositories/` (abstract)

**Kaam:** `abstract class XRepository` — methods, **implementation nahi**.

**Kyun:** domain ko **`dio` / `shared_preferences`** se **azad** rakho — sirf **contract**.

### `domain/usecases/`

**Kaam:** ek class = ek action, jaise `LoginUseCase` — andar zyada tar **repo call**.

**Kyun:** ViewModel **patli**; do screens **ek use case** share kar saken.

### `domain/entities/` (optional)

**Kaam:** **pure** objects — zaroori nahi `fromJson` yahan ho.

**Kyun:** business meaning **alag** server field names se.

### `presentation/viewmodel/`

**Kaam:** `ChangeNotifier` (ya aur state), loading / error, **use case** call.

**Kyun:** yahi **MVVM ka dimagh**; business flow **widget** mein nahi.

### `presentation/view/`

**Kaam:** screens — `build` mein UI; user action → **ViewModel** method.

**Kyun:** view **dumb** ho to test aur redesign easy.

### `presentation/widgets/`

**Kaam:** sirf **is feature** ke andar chhote pieces.

**Kyun:** `shared/widgets` overload na ho; **2+ features** use karein to tab **`shared`** move.

**Dependency direction (yad rakhna):**  
`presentation` → `domain` ← `data`  
Matlab **`domain`** ko **`presentation`** ya **`data`** import nahi karna chahiye (clean rule).

---

## `lib/shared/` — jo sab mil kar use karte ho

### `shared/widgets/`

**Kaam:** `CustomButton`, `CustomTextField`, `AppInputDecoration` — **kai features** same UI.

**Kyun:** design **ek jaisa**; ek jagah fix, sab jagah faida.

### `shared/responsive/`

**Kaam:** ScreenUtil extensions, breakpoints; kabhi **`responsive.dart`** barrel (jahan name clash na ho).

**Kyun:** responsive logic **features se alag**; har screen duplicate scale na likho.

---

## `lib/README.md`

**Kaam:** `lib` ka chhota pointer — detail **yahi `MVVM_STRUCTURE.md`**.

**Kyun:** naya banda jaldi **sahi doc** pe aa jaye.

---

## Roz marra checklist (aadat)

1. Naya API endpoint → **`app/config/api_endpoints.dart`** (+ zarurat ho to datasource mein use).
2. Naya global service → **`app/di/locator.dart`**.
3. Naya screen → **`features/<name>/presentation/view`** + **router**.
4. Dobara use widget → pehle feature mein; doosri jagah bhi chahiye ho to **`shared/widgets`**.

Agar **package name** badlo to **`package:your_app_name/...`** sab imports update karo.




my_app/
├── lib/
│   ├── main.dart
│   ├── app/
│   ├── core/
│   ├── features/
│   └── shared/
├── assets/
│   ├── images/
│   ├── fonts/
│   └── translations/
├── test/
└── pubspec.yaml




lib/
│
├── main.dart
│
├── app/
│   ├── app.dart
│   ├── bootstrap.dart
│   ├── index.dart
│   │
│   ├── config/
│   │   ├── app_config.dart
│   │   └── api_endpoints.dart
│   │
│   ├── di/
│   │   └── locator.dart
│   │
│   ├── providers/
│   │   ├── app_providers.dart
│   │   └── app_theme_provider.dart
│   │
│   ├── router/
│   │   └── app_router.dart
│   │
│   └── utils/
│       └── app_helper.dart
│
├── core/
│   ├── constants/
│   │   ├── app_colors.dart
│   │   ├── app_images.dart
│   │   ├── app_strings.dart
│   │   └── app_text_styles.dart
│   │
│   ├── error/
│   │   ├── app_exception.dart
│   │   ├── error_handler.dart
│   │   └── failure.dart
│   │
│   ├── localization/
│   │   ├── app_localizations.dart
│   │   └── locale_constants.dart
│   │
│   ├── network/
│   │   ├── api_client.dart
│   │   ├── dio_client.dart
│   │   ├── interceptors/
│   │   │   ├── auth_interceptor.dart
│   │   │   ├── logging_interceptor.dart
│   │   │   └── retry_interceptor.dart
│   │   └── network_info.dart
│   │
│   ├── local_storage/
│   │   ├── shared_pref_helper.dart
│   │   ├── secure_storage_helper.dart
│   │   └── storage_keys.dart
│   │
│   ├── notifications/
│   │   ├── fcm_service.dart
│   │   └── local_notification_service.dart
│   │
│   ├── theme/
│   │   ├── app_theme.dart
│   │   └── theme_constants.dart
│   │
│   └── utils/
│       ├── date_formatter.dart
│       ├── debouncer.dart
│       ├── logger.dart
│       ├── validator.dart
│       └── number_formatter.dart
│
├── features/
│   │
│   ├── auth/
│   │   ├── data/
│   │   │   ├── datasources/
│   │   │   │   └── auth_remote_datasource.dart
│   │   │   ├── models/
│   │   │   │   ├── login_request_model.dart
│   │   │   │   ├── login_response_model.dart
│   │   │   │   └── user_model.dart
│   │   │   └── repositories/
│   │   │       └── auth_repository_impl.dart
│   │   │
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   │   └── user_entity.dart
│   │   │   ├── repositories/
│   │   │   │   └── auth_repository.dart
│   │   │   └── usecases/
│   │   │       ├── login_usecase.dart
│   │   │       ├── logout_usecase.dart
│   │   │       └── check_auth_status_usecase.dart
│   │   │
│   │   └── presentation/
│   │       ├── viewmodel/
│   │       │   ├── login_viewmodel.dart
│   │       │   └── auth_state.dart
│   │       ├── view/
│   │       │   ├── login_screen.dart
│   │       │   └── splash_screen.dart
│   │       └── widgets/
│   │           └── auth_text_field.dart
│   │
│   ├── home/
│   │   ├── data/
│   │   │   ├── datasources/
│   │   │   │   └── home_remote_datasource.dart
│   │   │   ├── models/
│   │   │   │   └── product_model.dart
│   │   │   └── repositories/
│   │   │       └── home_repository_impl.dart
│   │   │
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   │   └── product_entity.dart
│   │   │   ├── repositories/
│   │   │   │   └── home_repository.dart
│   │   │   └── usecases/
│   │   │       ├── get_products_usecase.dart
│   │   │       └── get_product_details_usecase.dart
│   │   │
│   │   └── presentation/
│   │       ├── viewmodel/
│   │       │   ├── home_viewmodel.dart
│   │       │   └── home_state.dart
│   │       ├── view/
│   │       │   ├── home_screen.dart
│   │       │   └── product_detail_screen.dart
│   │       └── widgets/
│   │           ├── product_card.dart
│   │           └── home_app_bar.dart
│   │
│   ├── profile/
│   │   ├── data/
│   │   │   ├── datasources/
│   │   │   │   └── profile_remote_datasource.dart
│   │   │   ├── models/
│   │   │   │   └── profile_model.dart
│   │   │   └── repositories/
│   │   │       └── profile_repository_impl.dart
│   │   │
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   │   └── profile_entity.dart
│   │   │   ├── repositories/
│   │   │   │   └── profile_repository.dart
│   │   │   └── usecases/
│   │   │       ├── get_profile_usecase.dart
│   │   │       └── update_profile_usecase.dart
│   │   │
│   │   └── presentation/
│   │       ├── viewmodel/
│   │       │   ├── profile_viewmodel.dart
│   │       │   └── profile_state.dart
│   │       ├── view/
│   │       │   └── profile_screen.dart
│   │       └── widgets/
│   │           └── profile_avatar.dart
│   │
│   └── settings/
│       ├── data/
│       │   ├── datasources/
│       │   │   └── settings_local_datasource.dart
│       │   ├── models/
│       │   │   └── settings_model.dart
│       │   └── repositories/
│       │       └── settings_repository_impl.dart
│       │
│       ├── domain/
│       │   ├── entities/
│       │   │   └── settings_entity.dart
│       │   ├── repositories/
│       │   │   └── settings_repository.dart
│       │   └── usecases/
│       │       ├── get_theme_usecase.dart
│       │       └── toggle_theme_usecase.dart
│       │
│       └── presentation/
│           ├── viewmodel/
│           │   └── settings_viewmodel.dart
│           ├── view/
│           │   └── settings_screen.dart
│           └── widgets/
│               └── settings_tile.dart
│
└── shared/
    ├── widgets/
    │   ├── custom_button.dart
    │   ├── custom_text_field.dart
    │   ├── loading_indicator.dart
    │   ├── error_widget.dart
    │   ├── app_bar_widget.dart
    │   └── bottom_nav_bar.dart
    │
    ├── responsive/
    │   ├── responsive_builder.dart
    │   ├── screen_utils.dart
    │   └── breakpoints.dart
    │
    └── extensions/
        ├── context_extensions.dart
        ├── string_extensions.dart
        └── date_extensions.dart