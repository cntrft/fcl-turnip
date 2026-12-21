#!/usr/bin/env bash
set -euo pipefail
jar=${ANDROID_JAR:-$ANDROID_HOME/platforms/android-35/android.jar}
if [[ -n ${ANDROID_HOME:-} ]]; then export PATH="$ANDROID_HOME/build-tools/35.0.0:$PATH"; fi
out=$PWD
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
cd "$tmp"
variant=${VARIANT:-OneUI}
case "$variant" in
    Standard)
        : "${URL:?Standard archive required}" "${DIGEST:?}" "${PACKAGE:?}" "${VERSION:?}"
        ;;
    OneUI) ;;
    *) exit 1 ;;
esac
version=${VERSION:-27.0.0-R4}
package=${PACKAGE:-a873547998}
[[ $version =~ ^[0-9]+\.[0-9]+\.[0-9]+-R[0-9]+$ && $package =~ ^a[0-9]+$ ]]
curl -fsSL --retry 3 "${URL:-https://github.com/StevenMXZ/Adreno-Tools-Drivers/releases/download/v27-r4/Turnip_v27.0.0-R4-Oneui.zip}" -o driver.zip
echo "${DIGEST:-d76551863ced6e311bbaa906ba1213a09573b3f33b608f09f9de97fed1c6de51}  driver.zip" | sha256sum -c -
unzip -p driver.zip meta.json | jq -e '.libraryName == "libvulkan_freedreno.so" and (.minApi <= 28)' 
mkdir -p lib/arm64-v8a
lib=lib/arm64-v8a/libvulkan_freedreno.so
unzip -p driver.zip libvulkan_freedreno.so > "$lib"
readelf -h "$lib" | grep AArch64
mkdir -p assets/licenses
cp "$out/LICENSE" "$out/THIRD_PARTY_NOTICES.md" assets/licenses/
unzip -p driver.zip meta.json > assets/licenses/upstream-meta.json
rev=$(python3 "$out/notices.py")
curl -fsSL --retry 2 "https://gitlab.freedesktop.org/mesa/mesa/-/archive/$rev/mesa-$rev.tar.gz" -o mesa.tar.gz ||
  curl -fsSL --retry 2 "https://codeload.github.com/chaotic-cx/mesa-mirror/tar.gz/$rev" -o mesa.tar.gz
python3 "$out/notices.py" mesa.tar.gz
cat >AndroidManifest.xml <<XML
<manifest xmlns:android="http://schemas.android.com/apk/res/android" package="io.github.cntrft.fcl.turnip.$package" android:versionCode="1" android:versionName="$version">
<uses-sdk android:minSdkVersion="28" android:targetSdkVersion="35"/>
<application android:label="FCL Turnip $version $variant" android:extractNativeLibs="true" android:allowBackup="false">
<activity android:name=".Main" android:exported="true" android:theme="@android:style/Theme.NoDisplay">
<intent-filter><action android:name="android.intent.action.MAIN"/><category android:name="android.intent.category.LAUNCHER"/></intent-filter>
</activity>
<meta-data android:name="fclPlugin" android:value="true"/>
<meta-data android:name="driver" android:value="Turnip $version $variant (StevenMXZ)"/>
<meta-data android:name="driver_lib" android:value="libvulkan_freedreno.so"/>
<meta-data android:name="driver_gpu" android:value="adreno"/>
</application></manifest>
XML
cat >Main.java <<JAVA
package io.github.cntrft.fcl.turnip.$package;
public class Main extends android.app.Activity {
    public void onCreate(android.os.Bundle state) {
        super.onCreate(state);
        android.widget.Toast.makeText(this, "FCL / Zalith → Vulkan → Turnip $version $variant (StevenMXZ)", 1).show();
        finish();
    }
}
JAVA
javac --release 8 -encoding UTF-8 -cp "$jar" Main.java
d8 --min-api 28 --lib "$jar" Main.class
aapt2 link -I "$jar" --manifest AndroidManifest.xml -o base.apk
zip -q base.apk classes.dex "$lib" assets/licenses/*
zipalign -f 4 base.apk aligned.apk
keytool -genkeypair -keystore test.jks -alias test -storepass android -keypass android -keyalg RSA -keysize 3072 -validity 3650 -dname "CN=FCL local test"
apk="$out/FCL-Turnip-$version-$variant.apk"
apksigner sign --ks test.jks --ks-pass pass:android --out "$apk" aligned.apk
apksigner verify --verbose "$apk"
unzip -p "$apk" "$lib" | cmp - "$lib"
for notice in assets/licenses/*; do
    test -s "$notice"
    unzip -p "$apk" "$notice" | cmp - "$notice"
done
cp assets/licenses/mesa.txt "$out/mesa.txt"
aapt2 dump badging "$apk" | grep -E 'package:|native-code|launchable'
