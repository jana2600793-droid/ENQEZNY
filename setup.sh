#!/bin/bash
# One-time setup: generates android/ios folders and adds permissions.
set -e
flutter create . --org com.gp9 --project-name enqezny --platforms android,ios
rm -f test/widget_test.dart
M=android/app/src/main/AndroidManifest.xml
grep -q ACCESS_FINE_LOCATION $M || perl -0pi -e 's|<application|<uses-permission android:name="android.permission.INTERNET"/>\n    <uses-permission android:name="android.permission.ACCESS_FINE_LOCATION"/>\n    <uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION"/>\n    <queries><intent><action android:name="android.intent.action.DIAL"/></intent><intent><action android:name="android.intent.action.VIEW"/><data android:scheme="https"/></intent></queries>\n    <application|' $M
P=ios/Runner/Info.plist
grep -q NSLocationWhenInUse $P || perl -0pi -e 's|</dict>\s*</plist>|<key>NSLocationWhenInUseUsageDescription</key><string>ENQEZNY uses your location to find nearby hospitals and pharmacies.</string>\n<key>LSApplicationQueriesSchemes</key><array><string>tel</string><string>https</string></array>\n</dict>\n</plist>|' $P
flutter pub get
echo "Done. Run: flutter run   |   flutter test   |   flutter build apk --release"
