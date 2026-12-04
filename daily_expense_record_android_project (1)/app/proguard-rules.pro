# Keep @JavascriptInterface methods used by the embedded offline HTML app
-keepclassmembers class com.dailyexpenserecord.app.MainActivity$AndroidExportBridge {
    @android.webkit.JavascriptInterface <methods>;
}
