# `lib` — app source

MVVM folder rules, flow, and tree: see [MVVM_STRUCTURE.md](MVVM_STRUCTURE.md).

- `app/` — startup, DI, router, config, global providers  
- `core/` — network, storage, theme, errors, shared technical code  
- `features/` — one folder per feature (`data` / `domain` / `presentation`)  
- `shared/` — reusable UI (`widgets/`) and responsive helpers (`responsive/`)




Overall idea (big picture)
Hum lib ko teen broad zones mein baant te hain taake har cheez ki jagah fix ho aur next project copy-paste / yaad rakhna easy ho:
app/ — app ka “chalu karna”, routing, DI, config, global providers. Yahan business feature ka core logic nahi, sirf wiring.
core/ — poori app ka technical base: network, storage, errors, theme, strings helpers. Yeh kis ek screen ka nahin, sab ke liye hai.
features/<name>/ — har bada module (login, home, orders, …) apna folder. Andar MVVM layers: data → domain → presentation.
shared/ alag se: jo UI / responsive cheezen 2+ features use karein, wahan rakho taake duplicate na ho.
main.dart — kyun simple rakha?
Kaam: Sirf bootstrap call karke App chala do.
Kyun: WidgetsFlutterBinding, async init, GetIt — sab bootstrap mein ek jagah. main saaf rehta hai, next project mein bhi same pattern.
app/ folder — “app level”, feature level nahin
File / folder	Simple Urdu-English
app.dart	Poori app ka shell: MaterialApp, theme, routes. Ek hi root se theme/control.
bootstrap.dart	App start hone se pehle jo bhi “ready” karna ho (binding, locator).
di/locator.dart	Services register karo (Dio, storage…). Screens constructors se lazy dependency chain na bane.
router/app_router.dart	Kaun sa route kis screen pe khule — navigation ek jagah.
config/	Env, base URL, headers — URL screens mein hard-code na hon.
providers/	Global state jaise theme toggle — poori tree ke liye.
utils/app_helper.dart	Poori app wali cheezen (jaise keyboard dismiss, auth helpers) — agar generic ho to core/utils bhi OK; line yeh hai ke feature-specific logic yahan overload na ho.
core/ — “infrastructure”, koi specific user flow nahin
Area	Urdu-English
network	Ek tarah se API: DioClient, interceptors — har feature apna HTTP stack na banaye.
local_storage	Token, prefs — ek wrapper, implementation change karo to call sites kam change hon.
error	API failure → user message mapping ek hi style.
theme / constants / localization	Design + static text + languages — scatter nahin.
notifications	FCM etc. — vertical slice, features ke andar ghusao mat.
Rule: Jo cheez “is ek flow / screen” ki hai, woh core mein nahin — woh features/... mein.
features/<name>/ — MVVM ka asli kaam
Teen layers, dependency andar se bahar:
presentation/ (UI + ViewModel)
view/ — screen: sirf UI, user tap → ViewModel ko bulao.
viewmodel/ — state, loading, errors, UseCase call. notifyListeners().
widgets/ — sirf is feature ke andar use hone wale pieces.
domain/ (rules, contracts)
repositories/ — abstract interface: “mujhe data chahiye”, kaise fetch hoga batata nahin.
usecases/ — ek action = ek class (thin): “login karo”, “list lao”. Reuse asaan.
entities/ (optional) — business object, JSON se independent.
data/ (asli dunia: API / disk)
datasources/ — raw HTTP / file I/O.
models/ — JSON shape.
repositories/ — domain wale abstract ko implement karta hai, datasources jodta hai.
Golden rule: domain ko presentation ya data se “ulat” import mat karwao (clean architecture style).
shared/ — dobara use
shared/widgets — button, text field, app bar jo multiple features lein.
shared/responsive — scale / breakpoints — har screen par same logic repeat na ho.
Agar widget abhi ek feature ka hai, pehle features/.../presentation/widgets; jab doosri jagah chahiye ho tab shared shift karo.
Tumhari assign karne wali “language” mein summary (one line)
main sirf chalu kare, app poori app ko jode, core sab ka engine hai, features alag alag kaam, shared jo sab mil kar chheente hain — MVVM mein screen dumb, dimagh ViewModel + domain/data layers mein.
Agar chaho to agli message mein sirf ek example flow (jaise “login button dabaya”) step-by-step isi Urdu-English mein likh sakta hoon — bolo “login example chahiye”.