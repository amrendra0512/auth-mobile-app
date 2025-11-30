# Keep SmartAuth plugin
-keep class fman.ge.smart_auth.** { *; }

# Keep old Google Credentials API
-keep class com.google.android.gms.auth.api.credentials.** { *; }
-dontwarn com.google.android.gms.auth.api.credentials.**

# Keep Google Play Services Tasks API
-keep class com.google.android.gms.tasks.** { *; }
