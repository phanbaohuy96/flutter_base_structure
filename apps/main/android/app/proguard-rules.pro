## Flutter wrapper
-keep class io.flutter.app.** { *; }
-keep class io.flutter.plugin.**  { *; }
-keep class io.flutter.util.**  { *; }
-keep class io.flutter.view.**  { *; }
-keep class io.flutter.**  { *; }
-keep class io.flutter.plugins.**  { *; }
-dontwarn io.flutter.embedding.**

# GooglePlay Services
-keep class com.google.android.gms.** { *; }
-dontwarn com.google.android.gms.**
-keep class com.google.common.** { *; }
-dontwarn com.google.common.**

## Gson rules
# Gson uses generic type information stored in a class file when working with fields. Proguard
# removes such information by default, so configure it to keep all of it.
-keepattributes Signature

# For using GSON @Expose annotation
-keepattributes *Annotation*

# Gson specific classes
-dontwarn sun.misc.**
#-keep class com.google.gson.stream.** { *; }

# Prevent proguard from stripping interface information from TypeAdapter, TypeAdapterFactory,
# JsonSerializer, JsonDeserializer instances (so they can be used in @JsonAdapter)
-keep class * extends com.google.gson.TypeAdapter
-keep class * implements com.google.gson.TypeAdapterFactory
-keep class * implements com.google.gson.JsonSerializer
-keep class * implements com.google.gson.JsonDeserializer

# Prevent R8 from leaving Data object members always null
-dontwarn com.google.android.play.core.splitcompat.SplitCompatApplication
-keepclassmembers,allowobfuscation class * {
  @com.google.gson.annotations.SerializedName <fields>;
}

-keep class androidx.lifecycle.DefaultLifecycleObserver

# AGP 9 dropped proguard-android.txt, which carried -dontoptimize; release and
# profile builds now start from proguard-android-optimize.txt. Keep R8's code
# optimizations (inlining, class merging) off so reflection-based plugins
# behave as they did before the Flutter 3.50 upgrade. The optimize file also
# adds -allowaccessmodification, which has no negation; it can only widen
# member visibility, not rename or remove members.
-dontoptimize

# file_picker bundles Apache Tika, whose XMLReaderUtils references the optional
# javax.xml.stream API (not on Android). R8 reports it as a missing class.
-dontwarn javax.xml.stream.XMLStreamException