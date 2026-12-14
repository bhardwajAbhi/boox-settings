#!/usr/bin/env bash
# Builds BooxSettings.apk on Ubuntu without Android Studio.
set -euo pipefail
cd "$(dirname "$0")"

JAR=/usr/lib/android-sdk/platforms/android-23/android.jar

rm -rf build
mkdir -p build/classes

javac --release 8 -cp "$JAR" -d build/classes src/app/booxsettings/MainActivity.java
dalvik-exchange --dex --output=build/classes.dex build/classes
aapt package -f -M AndroidManifest.xml -S res -I "$JAR" -F build/unsigned.apk
(cd build && aapt add unsigned.apk classes.dex)
zipalign -f 4 build/unsigned.apk build/aligned.apk

# A signing key is created once and reused. Keep it private.
if [ ! -f release.jks ]; then
    keytool -genkeypair -keystore release.jks -alias booxsettings \
        -keyalg RSA -keysize 2048 -validity 10000 -dname "CN=Boox Settings"
fi

apksigner sign --ks release.jks --out BooxSettings.apk build/aligned.apk
apksigner verify BooxSettings.apk
echo "Done: BooxSettings.apk"
