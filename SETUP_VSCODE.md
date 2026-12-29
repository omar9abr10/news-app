# إنشاء التطبيق من الصفر في VS Code

المشروع ده جاهز يفتح في VS Code على طول، وفيه إعدادات التشغيل
(`.vscode/launch.json`) وامتدادات Flutter المقترحة.

## الطريقة السريعة (المشروع الجاهز)

1. فك ضغط `news_app_vscode.zip`.
2. افتح VS Code واختر **File → Open Folder** وافتح فولدر `news_app_new`.
3. لو VS Code اقترح تثبيت امتدادات Dart/Flutter، وافق.
4. افتح التيرمينال من جوه VS Code: **Terminal → New Terminal** (أو Ctrl+`).
5. شغّل سكربت الإعداد مرة واحدة:
   - Windows: `.\setup.ps1`
   - macOS/Linux: `bash setup.sh`

   السكربت بينفذ `flutter create .` لتوليد فولدرات android/ios/web،
   وبعدها `flutter pub get`.
6. حط الـ API Key بتاعك من https://newsapi.org/register مكان
   `YOUR_NEWS_API_KEY` في `lib/core/constants/api_constants.dart`
   أو في `.vscode/launch.json`.
7. شغّل إيميوليتور أو وصّل موبايلك، واضغط **F5** للتشغيل.

## الطريقة اليدوية (تطبيق جديد تمامًا من VS Code)

1. `Ctrl+Shift+P` واكتب **Flutter: New Project** واختار **Application**.
2. اختار مكان المشروع وسمّيه `news_app`.
3. استبدل فولدر `lib` وملفات `pubspec.yaml` و `l10n.yaml` و
   `analysis_options.yaml` بنسخ المشروع الجاهز.
4. شغّل `flutter pub get` ثم F5.

## ملحوظة

لازم Flutter SDK يكون متثبت على جهازك ومتضاف للـ PATH.
اتأكد بـ `flutter doctor` في التيرمينال قبل ما تبدأ.
