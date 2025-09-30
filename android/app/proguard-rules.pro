# Add project specific ProGuard rules here.
# You can control the set of applied configuration files using the
# proguardFiles setting in build.gradle.
#
# For more details, see
#   http://developer.android.com/guide/developing/tools/proguard.html

# If your project uses WebView with JS, uncomment the following
# and specify the fully qualified class name to the JavaScript interface
# class:
#-keepclassmembers class fqcn.of.javascript.interface.for.webview {
#   public *;
#}

# Uncomment this to preserve the line number information for
# debugging stack traces.
-keepattributes SourceFile,LineNumberTable

# If you keep the line number information, uncomment this to
# hide the original source file name.
#-renamesourcefileattribute SourceFile

# Flutter specific rules
-keep class io.flutter.app.** { *; }
-keep class io.flutter.plugin.**  { *; }
-keep class io.flutter.util.**  { *; }
-keep class io.flutter.view.**  { *; }
-keep class io.flutter.**  { *; }
-keep class io.flutter.plugins.**  { *; }

# Keep native methods
-keepclasseswithmembernames class * {
    native <methods>;
}

# Keep custom exceptions
-keep public class * extends java.lang.Exception

# Keep OneSignal classes
-keep class com.onesignal.** { *; }

# Keep PDF viewer classes
-keep class com.syncfusion.flutter.** { *; }

# Keep camera and image picker classes
-keep class io.flutter.plugins.camera.** { *; }
-keep class io.flutter.plugins.imagepicker.** { *; }

# Keep all model classes to prevent crashes
-keep class * extends java.lang.Object {
    public <methods>;
}

# Keep all serializable classes
-keepclassmembers class * implements java.io.Serializable {
    static final long serialVersionUID;
    private static final java.io.ObjectStreamField[] serialPersistentFields;
    private void writeObject(java.io.ObjectOutputStream);
    private void readObject(java.io.ObjectInputStream);
    java.lang.Object writeReplace();
    java.lang.Object readResolve();
}

# Keep all enum classes
-keepclassmembers enum * {
    public static **[] values();
    public static ** valueOf(java.lang.String);
}

# Keep all annotation classes
-keep class * extends java.lang.annotation.Annotation { *; }

# Keep all reflection classes
-keepclassmembers class * {
    @android.webkit.JavascriptInterface <methods>;
}

# Keep all network classes
-keep class okhttp3.** { *; }
-keep class retrofit2.** { *; }
-keep class com.google.gson.** { *; }

# Keep all database classes
-keep class * extends android.database.sqlite.SQLiteOpenHelper { *; }

# Keep all shared preferences
-keep class android.content.SharedPreferences { *; }
-keep class android.content.SharedPreferences$Editor { *; }

# SDK 35 compatibility rules
-keep class androidx.** { *; }
-keep class android.** { *; }

# Keep all data classes and models
-keep class * {
    @com.google.gson.annotations.SerializedName <fields>;
}

# Keep all parcelable classes
-keep class * implements android.os.Parcelable {
    public static final android.os.Parcelable$Creator *;
}

# Keep all R8 mapping for deobfuscation
-printmapping mapping.txt
-printseeds seeds.txt
-printusage unused.txt

# Keep Flutter Play Store deferred components (even though we don't use Play Core)
-keep class io.flutter.embedding.engine.deferredcomponents.** { *; }
-keep class io.flutter.embedding.android.FlutterPlayStoreSplitApplication { *; }

# Keep all Flutter embedding classes
-keep class io.flutter.embedding.** { *; }

# Keep all Flutter engine classes
-keep class io.flutter.embedding.engine.** { *; }

# Keep all Flutter plugins
-keep class io.flutter.plugins.** { *; }

# Keep all Flutter platform channels
-keep class io.flutter.plugin.common.** { *; }

# Keep all Flutter method channels
-keep class io.flutter.plugin.platform.** { *; }

# Keep all Flutter classes to prevent R8 issues
-keep class io.flutter.** { *; }

# Keep all Flutter native methods
-keepclassmembers class * {
    native <methods>;
}

# Keep all Flutter JNI methods
-keepclassmembers class * {
    @io.flutter.plugin.common.MethodChannel$MethodCallHandler <methods>;
}