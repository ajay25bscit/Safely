# apk/

Release APKs copied here after `flutter build apk --release` from `Source-Code/`. Generated artifacts — do not edit by hand.

## Delivered build

- `SAFELY-1.0.0.apk`
  - App: SAFELY — Know Your Rights. Stay Safe.
  - Package: `com.safely.safely`
  - Version: `1.0.0` (version code `1`)
  - Build: release APK, compileSdk 37, targetSdk 36
  - Size: 60,630,012 bytes (~57.8 MB)
  - SHA-256: `8CF970C16BD5A1BFFA21AFE485B8A92D8212C344B3EB07FBAD3C9F8B2CCA1AE2`
  - Signing: APK Signature Scheme v2 verified with `apksigner`; certificate `CN=SAFELY, OU=Mobile, O=SAFELY, L=Chennai, ST=Tamil Nadu, C=IN`, certificate SHA-256 `cb11532d6530662927119128b5c2a97589590f10c21eac5ff20c431b14c54f60`

This APK is signed with the local release keystore generated for this project (`Source-Code/android/app/safely-release.jks` + `Source-Code/android/key.properties`, alias `safely`). Keep those files private and backed up. For a public Play Store release, replace them with your own production upload keystore as described in `Source-Code/README.md`.

## Install

On a connected Android phone with USB debugging enabled:

```powershell
adb install -r .\SAFELY-1.0.0.apk
```

Or copy the APK to the phone and open it from a file manager, allowing installs from that source if prompted. If an older SAFELY build was signed with a different key, uninstall it first (`adb uninstall com.safely.safely`).

## Rebuild

```powershell
cd ..\Source-Code
flutter pub get
flutter gen-l10n
flutter analyze
flutter test
flutter build apk --release
Copy-Item build\app\outputs\flutter-apk\app-release.apk ..\apk\SAFELY-1.0.0.apk
```

The build is verified offline with `flutter analyze` (no issues) and 14 passing Flutter tests (7 database + 7 widget). No emulator or physical device was attached in the build environment, so testing was performed via the automated widget/database suites and APK signing/manifest verification.
