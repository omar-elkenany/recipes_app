# مطبخي — تطبيق وصفات أكل (Flutter Final Project)

تطبيق موبايل مكتوب بـFlutter بيعرض وصفات أكل حقيقية من **TheMealDB**، مع تسجيل دخول،
بحث، تصفية بالأقسام، صفحة تفاصيل لكل وصفة، وقائمة مفضلة بتفضل محفوظة على الجهاز.

الواجهة **عربي وإنجليزي** (زرار 🌐 في الشريط العلوي بتبدّل اللغة، والاتجاه بيتقلب لوحده: عربي RTL وإنجليزي LTR)،
وفيها **فلترة بالمطبخ** — أولها المطبخ المصري — ووضع ليلي بيتحفظ.

---

## صور من التطبيق

| تسجيل الدخول | الرئيسية | تفاصيل الوصفة |
|---|---|---|
| ![login](docs/screenshots/01-login.png) | ![home](docs/screenshots/02-home.png) | ![details](docs/screenshots/03-meal-details.png) |

| المفضلة | الوضع الليلي |
|---|---|
| ![favorites](docs/screenshots/04-favorites.png) | ![dark](docs/screenshots/05-dark-mode.png) |

---

## فكرة التطبيق

المستخدم بيسجل دخول (تسجيل تجريبي محلي)، بيشوف شبكة وصفات من الـAPI، بيدور باسم وصفة،
بيفلتر بقسم (Beef / Chicken / Dessert ...) أو بمطبخ (**مصري** مثلاً)، بيدوس على أي وصفة فيشوف
مكوناتها وخطوات تحضيرها، وبيضيف اللي يعجبه للمفضلة. المفضلة والوضع الليلي وتسجيل الدخول كلهم محفوظين
بـ`shared_preferences` وبيفضلوا بعد ما يقفل التطبيق.

### الـAPI

- الموقع: <https://www.themealdb.com/api.php>
- الـBase URL: `https://www.themealdb.com/api/json/v1/1/`
- المفتاح `1` هو مفتاح تجريبي مجاني ومش محتاج تسجيل.
- الـEndpoints المستخدمة:
  - `search.php?s=<name>` — بحث بالاسم، ولما الاسم يبقى فاضي بيرجع اقتراحات للصفحة الرئيسية.
  - `filter.php?c=<category>` — كل وصفات قسم معين.
  - `lookup.php?i=<id>` — تفاصيل وصفة واحدة.
  - `categories.php` — أقسام الأكل لشريط الفلترة.

---

## المكاتب (Packages) وليه اخترتها

| Package | الإصدار | ليه |
|---|---|---|
| `go_router` | ^18.2.0 | التنقل والمسارات، وفيه `redirect` اللي بيعمل route guard، و`refreshListenable` عشان الـguard يتفعل أول ما حالة الدخول تتغير. |
| `dio` | ^5.11.1 | طلبات الشبكة: `BaseOptions` للـbase url والـtimeouts، و`DioException` بأنواعه عشان نفرق بين مفيش نت والسيرفر رجع 500 والوقت خلص. |
| `flutter_riverpod` | ^3.5.0 | إدارة الحالة: `Provider` للخدمات، `NotifierProvider` للحالة المتزامنة، `FutureProvider` للداتا اللي جاية من النت، و`AsyncValue` لحالات تحميل/خطأ/داتا. |
| `shared_preferences` | ^2.5.6 | تخزين محلي بسيط (مفتاح/قيمة) لتسجيل الدخول والمفضلة والوضع الليلي. |
| `material_ui` | ^1.13.0 | مكتبة ويدجتس Material الرسمية اللي بتيجي مع Flutter من إصدار 3.47 (بديل `package:flutter/material.dart` القديم). |
| `cupertino_icons` | ^1.0.8 | أيقونات iOS الافتراضية اللي بيضيفها `flutter create`. |

مكتبات التطوير: `flutter_test` و`flutter_lints`.

---

## إدارة الحالة (State Management)

استخدمت **Riverpod** لأنه الاختيار المفضل في المتطلبات، وبيخلي اللوجيك بره الويدجتس:

| Provider | النوع | بيعمل إيه |
|---|---|---|
| `sharedPreferencesProvider` | `Provider` | بيدينا نسخة `SharedPreferences` جاهزة (بتتعمل override في `main`). |
| `localStorageProvider` | `Provider` | غلاف حوالين التخزين المحلي. |
| `dioProvider` | `Provider` | نسخة `Dio` واحدة للتطبيق كله. |
| `mealApiServiceProvider` | `Provider` | كلاس الـAPI. |
| `authControllerProvider` | `NotifierProvider` | مسجل داخل ولا لأ، ومين المستخدم + `signIn` / `signOut`. |
| `themeControllerProvider` | `NotifierProvider` | الوضع الليلي (بيتحفظ). |
| `localeControllerProvider` | `NotifierProvider` | لغة التطبيق: عربي/إنجليزي (بتتحفظ). |
| `favoritesControllerProvider` | `NotifierProvider` | مجموعة IDs المفضلة + `toggle`. |
| `mealsControllerProvider` | `AsyncNotifierProvider` | قايمة الوصفات + البحث والفلترة والـretry. |
| `categoriesProvider` | `FutureProvider` | أقسام الأكل. |
| `mealDetailsProvider(id)` | `FutureProvider.family` | تفاصيل وصفة واحدة (نسخة لكل id). |
| `favoriteMealsProvider` | `FutureProvider` | الوصفات اللي في المفضلة. |

**إزاي الحالة بتتحرك:** الويدجت بتنادي ميثود على الـNotifier → الـNotifier بيغير `state` →
أي ويدجت بتعمل `ref.watch` للـprovider ده بتتبني من جديد لوحدها.
مثال: تدوس على القلب في شاشة التفاصيل → `FavoritesController.toggle` بيحفظ في
`shared_preferences` وبيغير `state` → القلب في الشبكة وفي المفضلة بيتحدثوا كلهم.

**فين لسه بنستخدم StatefulWidget:** في الويدجتس اللي عندها حاجة مؤقتة خاصة بيها،
زي `SearchField` (بتملك `TextEditingController` وتعمله `dispose`) و`HomeScreen`
(بتملك `ScrollController` وعدّاد الصفحات). دي حاجات مالهاش علاقة بباقي التطبيق،
فمش منطقي نحطها في provider.

---

## هيكل الفولدرات

```
lib/
├── main.dart                  # نقطة البداية + تجهيز SharedPreferences
├── app.dart                   # MaterialApp.router والثيم واللغة
├── core/
│   ├── constants/             # المسارات والثوابت
│   ├── i18n/                  # AppStrings: كل نصوص الواجهة عربي وإنجليزي
│   ├── network/               # dio client + تحويل DioException لرسائل
│   ├── theme/                 # ThemeData + AppPalette (ThemeExtension)
│   └── utils/                 # validators + مساعدات JSON + رسائل الأخطاء
├── models/                    # MealSummary / MealDetails / MealCategory (+ fromJson)
├── services/                  # MealApiService + LocalStorageService
├── providers/                 # كل providers التطبيق
├── router/                    # go_router + المسارات + الـroute guard
├── screens/                   # login / home / meal details / favorites
└── widgets/                   # ويدجتس صغيرة قابلة لإعادة الاستخدام
test/                          # اختبارات unit + widget
```

---

## المتطلبات وإزاي اتنفذت

| المتطلب | التنفيذ |
|---|---|
| 3-4 شاشات | 4 شاشات: `login`, `home`, `meal details`, `favorites`. |
| go_router | كل المسارات في `lib/router/app_router.dart`. |
| تمرير داتا بين الشاشات | `context.pushNamed('meal-details', pathParameters: {'id': meal.id}, extra: meal)` — الـid في المسار والوصفة نفسها في `extra`. |
| Route guard بـredirect | `redirect` في `app_router.dart`: أي مسار غير `/login` والمستخدم مش داخل → يتحول لـ`/login`، والعكس. |
| Layouts | `Column` و`Row` في أغلب الشاشات، `Stack` في كارت الوصفة (الصورة + القلب)، `GridView` في الرئيسية، `ListView.builder` في الخطوات والمفضلة. |
| مفيش overflow | الشبكة بتغير عدد الأعمدة حسب العرض (`LayoutBuilder`)، وصور الكارت جوه `Expanded`، وفيه `SingleChildScrollView` في الفورم. |
| Form + validation | `Form` + `GlobalKey<FormState>` + `TextFormField` في `login_screen.dart`، وقواعد التحقق في `core/utils/validators.dart`. |
| dio على API حقيقي | `MealApiService` + `createDio()`. |
| fromJson | في التلات موديلات. |
| الكول في service مش في الويدجت | الويدجتس بتقرا من providers بس، والـproviders بتنادي `MealApiService`. |
| loading / error / empty | `AsyncValueView` بيتعامل مع التلاتة + `LoadingView` و`ErrorView` و`EmptyView`. |
| DioException | `mapDioException` في `core/network/api_exception.dart` بترجع رسالة مختلفة لكل نوع خطأ. |
| Retry | زرار "جرب تاني" في `ErrorView` بينادي `retry` أو `ref.invalidate`. |
| Pagination | الصفحة الرئيسية بتعرض 12 وصفة وبتزود 12 لما تنزل لتحت (تفاصيل في الـREADME تحت). |
| shared_preferences | تسجيل الدخول + المفضلة + الوضع الليلي، كلهم بيفضلوا بعد إغلاق التطبيق. |
| ThemeData | `lib/core/theme/app_theme.dart`، ومفيش لون مكتوب جوه أي ويدجت. |
| صور محلية | `assets/images/app_logo.png` و`assets/images/empty_state.png` بـ`Image.asset` ومسجلين في `pubspec.yaml`. |
| لغة مزدوجة | `AppStrings` + `LocalizationsDelegate` في `lib/core/i18n/`، والاختيار بيتحفظ في `shared_preferences`. |
| فلترة بالمطبخ | `AreaFilterBar` + `MealApiService.getMealsByArea('Egypt')` على `filter.php?a=Egypt`. |
| جودة الكود | فولدرات منظمة، ويدجتس صغيرة، `const`، `super.key`، كلاسات `_State` خاصة، و`dispose` لكل controller. |

### ملاحظة عن الـPagination

TheMealDB مش بتدعم باراميتر `page`، فالباجينيشن هنا **محلي**: بنجيب نتيجة البحث كاملة مرة واحدة،
وبنعرض منها 12 وصفة، ولما المستخدم يوصل لآخر الشاشة (`ScrollController`) بنزود 12 كمان
مع مؤشر تحميل تحت. الكود في `HomeScreen._onScroll` و`_loadMore`.

---

## تشغيل المشروع (من غير أي أوامر)

1. نزّل **Android Studio** (بيجي معاه Flutter plugin وAndroid SDK).
2. من الشاشة الرئيسية اختار **Open** واختار فولدر المشروع `recipes_app`.
3. استنى شريط الـGradle يخلص (أول مرة بياخد وقت لأنه بينزل حاجات).
4. من فوق اختار جهاز: **Device Manager → Create device** (أي Pixel) أو وصّل موبايلك بالكابل.
5. دوس على زرار **Run** (المثلث الأخضر) أو `Shift + F10`.

### بناء ملف APK

- من القائمة: **Build → Flutter → Build APK(s)**.
- الملف بيطلع في: `build/app/outputs/flutter-apk/app-release.apk`.
- أو من Terminal جوه Android Studio (سطر واحد):

```
flutter build apk --release
```

### لو التطبيق قال "مفيش اتصال بالإنترنت" وهو متصل

ده كان عطل حقيقي في أول نسخة: ملف `android/app/src/main/AndroidManifest.xml` مكانش فيه
`<uses-permission android:name="android.permission.INTERNET"/>`. فلاتر بتحط الإذن ده في
`debug` و`profile` بس، فالتطبيق في وضع التطوير كان شغال، ونسخة الـrelease مكانتش بتعرف
تعمل أي طلب شبكة. الإذن اتضاف، ولو رجعت المشكلة تاني أول حاجة تتأكد منها هي السطر ده.

### لو البناء وقف وهو بينزّل Gradle

ده أشهر عطل، والسبب النت مش الكود: أول بناء بينزّل Gradle (حوالي 150 ميجا) وحاجات الأندرويد،
ولو النت قطع في النص البناء بيفشل وبيتكلم عن `Could not download` أو `Connection reset`.

1. **جرب تاني الأول** — Gradle بيكمّل من اللي اتنزّل، فغالبًا المرة التانية بتنجح.
   من Android Studio: **Build → Flutter → Build APK(s)** تاني، أو من Terminal: `flutter build apk --release`.
2. **شوف الكاش فين:** الملفات الناقصة بتتحفظ في
   `C:\Users\<اسمك>\.gradle\wrapper\dists\gradle-9.5.0-all\` (ويندوز) أو
   `~/.gradle/wrapper/dists/` (ماك ولينكس). لو لقيت فولدر جواه ملف `.part` أو `.lck`،
   امسح الفولدر ده وجرب تاني، هينزّل من الأول نضيف.
3. **نزّل الـGradle بنفسك أو من مرآة — بس اقفل التنزيل ببصمة (مهم):**
   الملف اللي المشروع بيطلبه هو `gradle-9.5.0-all.zip` وبصمته الرسمية (من
   <https://gradle.org/release-checksums/>) هي:
   `a3c4ba4aca8f0075688b9c5b18939fd28e8cb4357c227da5c1d9f38343791439`
   — وهي متسجلة بالفعل في `gradle-wrapper.properties` في السطر `distributionSha256Sum`،
   فجرادل بيرفض أي ملف مش مطابق للبصمة دي، حتى لو جاي من مرآة.
   لو غيّرت `distributionUrl` لمرآة (أو للنسخة الأخف `-bin`)، لازم تغيّر `distributionSha256Sum`
   معاها لبصمة نفس الملف بالظبط:
   - `gradle-9.5.0-all.zip` → `a3c4ba4aca8f0075688b9c5b18939fd28e8cb4357c227da5c1d9f38343791439`
   - `gradle-9.5.0-bin.zip` → `553c78f50dafcd54d65b9a444649057857469edf836431389695608536d6b746`
   والبصمات الرسمية موجودة دايماً على `https://services.gradle.org/distributions/<اسم الملف>.sha256`
   أو في صفحة <https://gradle.org/release-checksums/>.
   ولو كنت بنيت قبل كده من مرآة من غير البصمة: يا تتأكد من الـzip بنفسك (`certutil -hashfile gradle-9.5.0-all.zip SHA256`
   في ويندوز)، يا تمسح فولدر الـdists وتنزّل تاني بعد ما تحط البصمة.
4. **بديل من غير ما تبني على جهازك:** في الريبو ملف
   `.github/workflows/build-apk.yml` بيبني الـAPK على GitHub Actions.
   من صفحة الريبو: تبويب **Actions** → **Build Android APK** → **Run workflow**،
   وبعد ما يخلص نزّل الملف من **Artifacts** تحت اسم `app-release-apk`.

### رفع المشروع على GitHub

- **GitHub Desktop** أسهل طريقة: Add local repository → اختار فولدر المشروع → Publish repository →
  شيل علامة "Keep this code private".
- أو من Android Studio: **Git → GitHub → Share Project on GitHub**.

المشروع جاهز كـgit repo وفيه commits مرتبة (كل خطوة لوحدها).

---

## الاختبارات

```
flutter test
```

- `test/validators_test.dart` — قواعد التحقق.
- `test/meal_models_test.dart` — `fromJson` والمكونات والخطوات.
- `test/login_screen_test.dart` — إن رسائل الخطأ بتظهر في الفورم.

---

## ملاحظات صغيرة

- تسجيل الدخول تجريبي محلي (مفيش سيرفر مستخدمين)؛ الهدف منه إن الـroute guard يبقى ليه معنى.
- الـAPI عام ومجاني، فممكن يكون بطيء أحيانًا؛ عشان كده فيه timeout وزرار retry.
- الصور بتتحمل من النت، ولو الصورة فشلت بيظهر بديل محلي بدل ما الكارت يبقى مكسور.
