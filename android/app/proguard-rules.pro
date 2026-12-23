# ─────────────────────────────────────────────────────────────
# WiFi Monitor Plus — R8 / ProGuard rules
#
# Minification is enabled so that Play's "DEX code optimisation"
# check passes. Libraries ship their own consumer rules, so only
# add what is needed on top of those: every extra -keep lowers the
# share of the app that actually gets obfuscated.
# ─────────────────────────────────────────────────────────────

# ─── App code ────────────────────────────────────────────────
# Native modules are resolved from JS by the string getName() returns,
# and the service and receivers are named in the manifest. This is a
# few dozen classes, so keeping the package whole costs almost nothing
# and avoids failures that would only appear in release builds.
-keep class com.clicksolution.wifimonitor.** { *; }

# ─── React Native bridge ─────────────────────────────────────
-keepclassmembers class * { @com.facebook.react.bridge.ReactMethod <methods>; }
-keep,allowobfuscation @interface com.facebook.proguard.annotations.DoNotStrip
-keep @com.facebook.proguard.annotations.DoNotStrip class *
-keepclassmembers class * { @com.facebook.proguard.annotations.DoNotStrip *; }
-keepclassmembers class * { @com.facebook.common.internal.DoNotStrip *; }

# JNI entry points
-keepclasseswithmembernames,includedescriptorclasses class * { native <methods>; }

# Hermes / JNI
-keep class com.facebook.hermes.** { *; }
-keep class com.facebook.jni.** { *; }

# react-native-reanimated
-keep class com.swmansion.reanimated.** { *; }
-keep class com.facebook.react.turbomodule.** { *; }

# ─── Firebase ────────────────────────────────────────────────
# Firestore is written with plain maps here, not annotated POJOs, so
# the libraries' own consumer rules are enough. Only silence the
# optional dependencies R8 cannot resolve.
-dontwarn com.google.firebase.**
-dontwarn com.google.android.gms.**
-dontwarn javax.annotation.**

# ─── Crash reports ───────────────────────────────────────────
# Keep line numbers so Play Console can deobfuscate stack traces
# against the mapping file the bundle ships with.
-keepattributes SourceFile,LineNumberTable
-renamesourcefileattribute SourceFile
-keepattributes *Annotation*,Signature,InnerClasses,EnclosingMethod
