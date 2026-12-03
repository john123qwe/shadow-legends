# Android APK build

The GitHub Actions workflow `.github/workflows/shadow-ninja-android.yml` builds a debug-signed Android APK and uploads it as the `SHADOW-NINJA-Android-APK` artifact.

This debug-signed APK is for installation/testing only. A persistent private release keystore must be configured before publishing updates to app stores.
