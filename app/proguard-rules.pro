# ProGuard rules for CarromRoyale
-keepclassmembers class com.carromroyale.game.MainActivity$AndroidBridge {
    @android.webkit.JavascriptInterface <methods>;
}
