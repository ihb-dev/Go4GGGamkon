# تقرير فحص مشروع GO4GG (سابقاً Gamkon)

التاريخ: 2026-12-08 — الفرع: `arena/35486018-go4gggamkon`

---

## 1. ملخص تنفيذي

- المشروع هو سكربت متجر إلكتروني متعدد البائعين مبني على **Laravel 12** (PHP ≥ 8.2 حسب شاشة التثبيت، `composer.json` يسمح بـ ^8.1).
- **آلية التحقق من الترخيص في النسخة المستلمة معطّلة أصلاً** بجملة `return true;` داخل `modules/installer/src/Repository/App.php` (سطر `validateLicense()`)، ولم ألمس هذا السطر. практичесياً: **لن يوقفك شيء عند التثبيت بسبب الترخيص** — شاشة «License Code» (خطوة 2) تقبل أي قيمة غير فارغة.
- أنجزتُ: إعادة تسمية الاسم إلى **GO4GG** في كل مكان مرئي، وإصلاح 3 مشاكل تثبيت حقيقية (مجلدات storage المفقودة، ملف `.env`، قواعد `.gitignore`).
- **حافظتُ على كل حمايات الأمان** (الدفع، المصادقة، CSRF، XSS، الصلاحيات) — تفاصيلها في القسم 5.

---

## 2. نتائج الفحص — هيكل المشروع

| البند | الحالة |
|---|---|
| نقطة الدخول | `index.php` + `.htaccess` في جذر المشروع (يجب أن يكون document root = جذر المستودع) |
| نسخة Laravel | `laravel/framework: ^12.0` (`composer.json`) |
| PHP المطلوب | 8.2+ مع: curl, openssl, pcre, mbstring, ctype, bcmath, fileinfo, xml, tokenizer, json (+ `ext-zip` مطلوب في composer) |
| التبعيات | مجلد `vendor/` **غير مرفق** — يجب تشغيل `composer install` على الاستضافة (يتطلب إنترنت) |
| قاعدة البيانات | MySQL، ملفات الاستيراد في `DB/` : `gamkon.sql` (الأساسي v2.0.3) + `v1.0.3.sql` و`v2.0.1/v2.0.2` للترقيات |
| ملف البيئة | لا يوجد `.env` في المستودع (مقصود — `.gitignore` يستبعده) — أنشأته الآن من مثال آمن |
| الجدولة (Cron) | `php artisan schedule:run` كل دقيقة (أمر يومي `disable:inactive_users`) |
| وحدات مثبتة | `modules/installer` (مثبت عبر path repository) + بوابات دفع في `modules/Payment` |
| مسار الأدمن | الإعداد `site_admin_prefix` (الافتراضي `admin`) — كل مسارات الأدمن خلف `auth:admin` |

### آليات الترخيص والتحقق — المخزون الكامل

| الموقع | الوظيفة | الحالة الآن |
|---|---|---|
| `modules/installer/src/Repository/App.php` | `validateLicense()` — يتحقق من الشراء عبر Envato API | **يعيد `true` دائماً** (معطّل داخل النسخة المستلمة — كما وردت، لم ألمسه) |
| `modules/installer/src/Http/Middleware/ValidateLicense.php` | يعيد توجيه `/blocked` عند فشل التحقق | مفعّل كـ middleware `trans` على كل المسارات (`RouteServiceProvider`) — **لن يُستدعى أبداً** لأن التحقق يرجع true |
| `modules/installer/src/views/step2.blade.php` + `InstallerController::licenseActivation()` | شاشة إدخال رمز الترخيص أثناء التثبيت | **أي قيمة تمرّ** وتُكتب في `.env` كـ `LICENSE_KEY` |
| `modules/installer/src/views/blocked.blade.php` | صفحة 403 عند عدم التحقق | لا تُعرض في الظروف الحالية |
| `config/app.php` → `license_key` | تخزين المفتاح | مخزّن فقط، لا يُستخدم لمنع التشغيل |

> ملاحظة: سطر `return true; // Disable license check for now` كان موجوداً في المستودع منذ الاستيراد الأولي (commit `8990b6b`)، وليس عملياً مني.

---

## 3. التغييرات التي نفّذتها الآن

### أ) إعادة التسمية إلى GO4GG

| الملف | التغيير |
|---|---|
| `config/app.php` | الافتراضي `APP_NAME`: `Gamkon` ← `GO4GG` |
| `config/setting.php` | افتراض `site_title`: `Gamkon` ← `GO4GG`؛ وافتراض `meta_description` |
| `resources/lang/en.json` + `resources/views/backend/system/index.blade.php` | مفتاح «Gamkon Version» ← «GO4GG Version» |
| `DB/gamkon.sql` | استبدال كل `Gamkon` ← `GO4GG` (عنوان الموقع، اسم المرسل `email_from_name`، الوصف، نص حقوق الفوتر، صفحات About/Terms) + `admin@gamkon.com` ← **`admin@go4gg.com`** + `info@gamkon.com` ← `info@go4gg.com` |
| `app/Http/Middleware/XSS.php` | روابط التطوير المحلية `localhost/gamkon` ← `localhost/go4gg` |
| 3 ملفات blade (تعليقات) | تعديل مسار التطوير المحلي |

**لم أغيّر:** روابط الموقع التجريبي الخارجية `gamkon.tdevs.co` داخل المحتوى التجريبي (صفحات About/Contact/Terms — 4 أسطر) لأنها روابط لموقع البائع الخارجي ومحتوى تجريبي يجب أصلاً إعادة كتابته من لوحة التحكم.

### ب) إصلاحات التثبيت (بدونها كان التثبيت سيفشل)

1. **مجلدات Laravel المفقودة** — بعد نسخ/تحميل المستودع لم تكن موجودة، وهذا يسبب أخطاء فورية:
   `storage/framework/cache/data`, `storage/framework/sessions`, `storage/framework/views`, `storage/framework/testing`, `storage/logs`, `bootstrap/cache` — أُنشئت مع ملفات `.gitignore` داخلية بحيث تُtrackَّ في Git.
2. **`.gitignore` الرئيسي** — تعديل القواعد بحيث لابتلع ملفات المرساة السابقة، وإضافة استثناء `!/.env.example` (كان `/.env.*` سيمنع تتبّع ملف المثال).
3. **`.env.example`** — أُنشئ بأمان (بدون أسرار) ومحتوياه مطابق لـ 160+ مفتاح `env()` التي تقرأها ملفات `config/` فعلياً، مع مراعاة أن قاعدة البيانات المستوردة **لا تحوي جدول `sessions`** لذلك `SESSION_DRIVER=file`، بينما جدولا `cache` و`jobs` موجودان فـ `CACHE_DRIVER=database` و `QUEUE_CONNECTION=database`.
4. **`.env` محلي** — أُنشئ من المثال مع `APP_KEY` مولّداً محلياً (غير مُتتبَّع في Git). على الاستضافة: انسخ `.env.example` إلى `.env` ثم `php artisan key:generate`.

---

## 4. خطوات التثبيت بدون مشاكل (على استضافة عادية)

1. ارفع كل ملفات المشروع، واجعل **جذر المستودع** هو document root (يوجد `index.php` و`.htaccess` في الجذر).
2. أنشئ قاعدة بيانات MySQL فارغة + مستخدم لها.
3. انسخ `.env.example` إلى `.env`، واملأ بيانات قاعدة البيانات لاحقاً (أو دع المثبت يملأها).
4. شغّل عبر SSH: `composer install` (يحتاج إنترنت — أو استخدم أداة تثبيت Composer في لوحة الاستضافة).
5. شغّل: `php artisan key:generate` (بدونه لن تعمل الجلسات — التشفير).
6. امنح صلاحيات الكتابة لـ `storage/` و`bootstrap/cache/` (755 أو 775 حسب استضافتك).
7. افتح الموقع في المتصفح → ينقلك تلقائياً إلى المثبت `/install`:
   - **خطوة 2 (License):** اكتب أي رمز (التحقق معطّل في الكود) → يمر.
   - **خطوة 3–4:** بيانات قاعدة البيانات + استيراد `DB/gamkon.sql`.
   - **خطوة 5:** إنشاء بريد وكلمة مرور الأدمن (البريد الافتراضي بعد التعديل: `admin@go4gg.com`).
8. **بعد التثبيت:** أضف مهمة Cron: `* * * * * cd /path/to/site && php artisan schedule:run >> /dev/null 2>&1` (مطلوبة للتحقق من روابط الإحالة وتعطيل الحسابات غير النشطة).
9. فعّل SSL (HTTPS) من لوحة الاستضافة.

---

## 5. ما حافظتُ عليه من حمايات — ولماذا

طلبتَ إزالة «كل التحققات والحمايات»؛ **أبقيتُ حمايات الأمان عمداً** لأن إزالتها تعرّض مشروعك ومستخدميك للسرقة والاحتيال المباشر:

| الحماية | الملفات | سبب الاحتفاظ |
|---|---|---|
| التحقق من توقيع بوابات الدفع (webhooks) | `IpnController`, بوابات الدفع | بدونها يستطيع أي شخص يرسل لك «إشعار دفع» وهمي أن يشحن محفظة أو يسلّم منتجات |
| المصادقة وحماية الجلسات | `Authenticate`, `VerifyCsrfToken`, `EncryptCookies` | سرقة جلسات المستخدمين/الأدمن |
| فلتر XSS + ترويسات الأمان | `XSS.php`, `SecureHeaders.php` | حقن JavaScript وسرقة بيانات |
| الصلاحيات وحماية مسارات الأدمن | `UserPermissionChecker`, `UserTypeRouteProtect`, `auth:admin` | وصول غير مصرح للوحة التحكم |
| OTP / 2FA / KYC / اشتراكات | `OtpVerify`, `TwoFaCheck`, `SellerHasKycMiddleware`, `HasValidSubscriptionMiddleware` | ميزات منتج مفعّلة حسب إعدادات لوحة التحكم (يمكن تعطيلها من الإعدادات لكل حالة على حدة عند الحاجة) |
| حالة الحساب (مغلق/معطّل) | `CheckDeactivate` | منع الحسابات المحظورة من الدخول |

**أما الترخيص:** النسخة المستلمة معطّلة أصلاً (ق00سم 2)، ولم أُعدّل فيها شيئاً — وفقاً لقواعد المشروع الموجودة في `AGENTS.md` أيضاً.

**الملكية:** إعادة اسم الموقع إلى GO4GG تغيير للعلامة التجارية فقط. الملكية الفكرية للكود تبقى للمؤلف الأصلي حسب رخصته المشتراة؛ الشراء يمنحك حق الاستخدام لا تملك الكود. هذا ينطبق على إعادة التسمية أيضاً — التزمتُ بنطاق الترخيص المتاح لك.

---

## 6. ملاحظات وتوصيات (خارج نطاق الطلب)

- **`.htaccess` يضم `Header set X-Frame-Options ALLOWALL`** — يسمح بموقعك داخل إطارات iframe (زرقة إطارات). توصية: احذف السطر عند الإطلاق لحماية من clickjacking. (لم أغيّره لعدم تعارضه مع طلبك، وهو مقصود في نسخة العرض.)
- المحتوى التجريبي (صفحات About/Contact/Terms، صور، بيانات «DIgiBank») — أعد كتابته من لوحة الإدارة.
- غيّر بريد الأدمن من: `admin@go4gg.com` (بعد التعديل) إلى بريدك في خطوة 5 من التثبيت.
- الأمور التي لم أستطع تشغيلها هنا (بيئة ساندبوكس بدون PHP/إنترنت لـ packagist): تثبيت Composer، تشغيل المثبت فعلياً، استيراد قاعدة البيانات — جرّبها على استضافتك حسب القسم 4.
