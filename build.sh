#!/usr/bin/env bash
set -euo pipefail
jar=${ANDROID_JAR:-$ANDROID_HOME/platforms/android-35/android.jar}
if [[ -n ${ANDROID_HOME:-} ]]; then export PATH="$ANDROID_HOME/build-tools/35.0.0:$PATH"; fi
out=$PWD
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
cd "$tmp"
file=Turnip_v27.0.0-R4-Oneui.zip
curl -fsSL --retry 3 "https://github.com/StevenMXZ/Adreno-Tools-Drivers/releases/download/v27-r4/$file" -o driver.zip
echo "d76551863ced6e311bbaa906ba1213a09573b3f33b608f09f9de97fed1c6de51  driver.zip" | sha256sum -c -
mkdir -p lib/arm64-v8a
lib=lib/arm64-v8a/libvulkan_freedreno.so
unzip -p driver.zip libvulkan_freedreno.so > "$lib"
readelf -h "$lib" | grep AArch64
cat >AndroidManifest.xml <<'XML'
<manifest xmlns:android="http://schemas.android.com/apk/res/android" package="io.github.cntrft.fcl.turnip.r2700r4oneui" android:versionCode="1" android:versionName="27.0.0-R4">
<uses-sdk android:minSdkVersion="28" android:targetSdkVersion="35"/>
<application android:label="FCL Turnip R4 OneUI" android:extractNativeLibs="true" android:allowBackup="false">
<activity android:name=".Main" android:exported="true" android:theme="@android:style/Theme.NoDisplay">
<intent-filter><action android:name="android.intent.action.MAIN"/><category android:name="android.intent.category.LAUNCHER"/></intent-filter>
</activity>
<meta-data android:name="fclPlugin" android:value="true"/>
<meta-data android:name="driver" android:value="Turnip 27.0.0-R4 OneUI (StevenMXZ)"/>
<meta-data android:name="driver_lib" android:value="libvulkan_freedreno.so"/>
<meta-data android:name="driver_gpu" android:value="adreno"/>
</application></manifest>
XML
cat >Main.java <<'JAVA'
package io.github.cntrft.fcl.turnip.r2700r4oneui;
public class Main extends android.app.Activity {
    public void onCreate(android.os.Bundle state) {
        super.onCreate(state);
        android.widget.Toast.makeText(this, "FCL → Настройки версии → Драйвер → Turnip 27.0.0-R4 OneUI (StevenMXZ)", 1).show();
        finish();
    }
}
JAVA
javac --release 8 -encoding UTF-8 -cp "$jar" Main.java
d8 --min-api 28 --lib "$jar" Main.class
aapt2 link -I "$jar" --manifest AndroidManifest.xml -o base.apk
zip -q base.apk classes.dex "$lib"
zipalign -f 4 base.apk aligned.apk
keytool -genkeypair -keystore test.jks -alias test -storepass android -keypass android -keyalg RSA -keysize 3072 -validity 3650 -dname "CN=FCL local test"
apk="$out/FCL-Turnip-27.0.0-R4-OneUI.apk"
apksigner sign --ks test.jks --ks-pass pass:android --out "$apk" aligned.apk
apksigner verify --verbose "$apk"
unzip -p "$apk" "$lib" | cmp - "$lib"
aapt2 dump badging "$apk" | grep -E 'package:|native-code|launchable'
