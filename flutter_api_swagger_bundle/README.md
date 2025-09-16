# Flutter + API + Swagger Bundle (Generated)

محتويات الحزمة:
- مشروع Flutter (قالب) داخل مجلد `lib/` مع شاشات تسجيل دخول وصفحة رئيسية وخدمات API/Auth.
- مجلد `swagger/` يحتوي على `index.html` (تم تحديثه لاستخدام `openapi.json`) وملف `openapi.json` نموذجي.
- `pubspec.yaml` مع الحزم الأساسية (http, shared_preferences).

تعليمات سريعة:
1. افتح مجلد المشروع في محرر (VS Code أو Android Studio).
2. شغّل `flutter pub get`.
3. عدّل `baseUrl` في `auth_service.dart` و `api_service.dart` إلى رابط الـ API الحقيقي لديك.
4. لإختبار Swagger محلياً:
   - افتح `swagger/index.html` في المتصفح (File → Open).
   - أو إرفع مجلد `swagger/` على GitHub Pages / Netlify.
5. إذا أردت تحويل Swagger UI إلى استضافة: ارفع ملفات `swagger/` كلها (index.html + openapi.json + assets).

ملاحظات:
- استبدل `example.com/api` بالـURL الخاص بخادمك.
- ملف `openapi.json` الموجود هو مثال؛ استبدله بنسخة OpenAPI الحقيقية لديك ثم افتح `index.html`.
