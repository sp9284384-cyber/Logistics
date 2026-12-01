# Ganraj Logistics Service – Flutter app

All content (name, services, contact details, address, GST, tagline, colours) comes from the banner.

## Run
```
flutter create . --project-name ganraj_logistics --org com.ganraj
flutter pub get
flutter run
```
`flutter create .` generates the android/ and ios/ folders around the existing lib/ and pubspec.yaml (keep these two when it asks).

## Needed for call / mail / WhatsApp / maps buttons
Android – `android/app/src/main/AndroidManifest.xml`, inside `<manifest>`:
```xml
<queries>
  <intent><action android:name="android.intent.action.VIEW"/><data android:scheme="tel"/></intent>
  <intent><action android:name="android.intent.action.VIEW"/><data android:scheme="mailto"/></intent>
  <intent><action android:name="android.intent.action.VIEW"/><data android:scheme="https"/></intent>
</queries>
```
iOS – `ios/Runner/Info.plist`:
```xml
<key>LSApplicationQueriesSchemes</key>
<array><string>tel</string><string>mailto</string><string>https</string></array>
```

## Notes
- No backend: the quote form sends a pre-filled WhatsApp message to +91 8108767159.
- The logo is drawn in text. To use the real one, crop it from the banner into assets/ and swap it in `GlsLogo` (lib/widgets.dart).
