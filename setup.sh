#!/bin/bash
# Run ONCE inside this folder (Git Bash on Windows, or any terminal on Mac/Linux).
# It creates the android/ and ios/ folders, sets the app label, adds the
# INTERNET permission, installs packages and applies the BB icon.
set -e
flutter create --org com.bikash --project-name bikash_kitchen .
sed -i.bak 's/android:label="[^"]*"/android:label="Bikash Kitchen"/' android/app/src/main/AndroidManifest.xml
if ! grep -q "android.permission.INTERNET" android/app/src/main/AndroidManifest.xml; then
  sed -i.bak 's#<application#<uses-permission android:name="android.permission.INTERNET"/>\n    <application#' android/app/src/main/AndroidManifest.xml
fi
rm -f android/app/src/main/AndroidManifest.xml.bak
flutter pub get
dart run flutter_launcher_icons
echo "Done. Start an emulator and run: flutter run"
