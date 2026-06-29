# Flutter standard rules
-keep class io.flutter.app.** { *; }
-keep class io.flutter.plugin.** { *; }
-keep class io.flutter.util.** { *; }
-keep class io.flutter.view.** { *; }
-keep class io.flutter.** { *; }
-keep class io.flutter.plugins.** { *; }

# Fix for androidx.window errors in AGP 8+
# Fix for androidx.window errors in AGP 8+
-dontwarn androidx.window.extensions.**
-dontwarn androidx.window.sidecar.**

# Fix for Play Core missing classes (deferred components)
-dontwarn com.google.android.play.core.**

# Common dontwarn rules for various plugins
-dontwarn com.google.android.gms.**
-dontwarn com.google.firebase.**
-dontwarn org.jetbrains.annotations.**
