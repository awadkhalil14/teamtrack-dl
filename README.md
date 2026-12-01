# TeamTrack — Android app

تطبيق أندرويد لـ TeamTrack (إدارة فرق كرة القدم). نسخة Flutter أصلية (webview_flutter) بتفتح
نسخة الويب على https://teamtrack.alwaysdata.net — أي تحديث على السيرفر يظهر في التطبيق من غير APK جديد.

## التحميل
آخر نسخة: صفحة الإصدارات في الريبو (Assets → `TeamTrack-Android.apk`).

## البناء
`Actions → build → Run workflow` بيبني APK بالإصدار، يختبره على محاكي أندرويد 13 (تثبيت + تشغيل +
سكرين شوت)، وبعدها ينشر الإصدار لو الاختبار نجح.

## المواصفات
- Package: `com.awadkhalil.teamtrack`
- Flutter stable، `flutter build apk --release` (توقيع بمفتاح debug زي أي بناء Flutter بدون keystore)
- الأذونات: INTERNET فقط
