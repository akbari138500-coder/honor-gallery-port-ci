#!/bin/bash
# Rebuild the patched Honor Gallery APK from the original (downloaded at CI time, never committed).
# Signs with a throwaway CI debug key.  usage: ci/build.sh <original.apk> <out.apk> [keystore pwfile alias]
set -euo pipefail
SRC=$(realpath "$1"); OUT=$2; KS=${3:-}; PW=${4:-}; ALIAS=${5:-port}
R=$(cd "$(dirname "$0")/.." && pwd); T=${TOOLS:-$R/tools}
BT=${BUILD_TOOLS:-$(ls -d ${ANDROID_HOME:-/usr/lib/android-sdk}/build-tools/* 2>/dev/null | sort -V | tail -1)}
ZA=$(command -v zipalign || echo $BT/zipalign); AS=$(command -v apksigner || echo $BT/apksigner)
W=$(mktemp -d); mkdir -p "$W/dex" "$W/patched_dex"
# 1. manifest: minSdk 31 / targetSdk 33, provider authorities -> com.hihonor.*
unzip -p "$SRC" AndroidManifest.xml > "$W/m.orig.xml"
python3 "$R/port-tools/patch_manifest.py" "$W/m.orig.xml" "$W/AndroidManifest.xml" 31 33 \
  "com.android.gallery3d.provider=com.hihonor.gallery3d.provider" \
  "@com.hihonor.gallery3d.provider.GalleryProvider=com.android.gallery3d.provider.GalleryProvider" \
  "@com.hihonor.gallery3d.provider.GallerySettingsProvider=com.android.gallery3d.provider.GallerySettingsProvider" \
  "@com.hihonor.gallery3d.provider.GallerySettingsSearchProvider=com.android.gallery3d.provider.GallerySettingsSearchProvider" \
  "^com.hihonor.gallery3d.provider.WidgetGalleryProvider=com.android.gallery3d.provider.WidgetGalleryProvider"
# 2. dex string rewrite: every dotted com.android.gallery3d.provider (authorities, content:// URIs, field constants) -> com.hihonor.*
#    (slash-form class descriptors are untouched; smali output equals the local build)
(cd "$W/dex" && unzip -q "$SRC" 'classes*.dex')
SEQ=$(python3 "$R/port-tools/seqscan.py" "$W"/dex/classes*.dex | cut -d' ' -f1)
for d in "$W"/dex/classes*.dex; do
  P=0; grep -qa 'com\.android\.gallery3d\.provider' "$d" && P=1
  Q=0; echo "$SEQ" | grep -qx "$d" && Q=1
  M=0; grep -q "^$(basename $d .dex) " "$R/port-tools/member_adds.txt" && M=1
  [ $P = 1 ] || [ $Q = 1 ] || [ $M = 1 ] || continue
  b=$(basename $d .dex); s="$W/smali_$b"
  java -jar "$T/baksmali.jar" d "$d" -o "$s"
  n=0; [ $P = 1 ] && n=$(grep -rl 'com\.android\.gallery3d\.provider' "$s" | wc -l || true)
  [ "$n" -gt 0 ] && grep -rl 'com\.android\.gallery3d\.provider' "$s" | xargs sed -i 's/com\.android\.gallery3d\.provider/com.hihonor.gallery3d.provider/g'
  # 2b. List.getFirst() & co. (API 35) -> static helper in the stub dex, so API 31-34 work too
  [ $Q = 1 ] && python3 "$R/port-tools/seqfix.py" "$s"
  # 2c. no-op methods for newer Honor APIs the app calls on its own bundled compat classes
  [ $M = 1 ] && python3 "$R/port-tools/memberfix.py" "$s" "$b"
  java -jar "$T/smali.jar" a "$s" --api 35 -o "$W/patched_dex/$b.dex"; [ -s "$W/patched_dex/$b.dex" ] || { echo "smali failed for $b"; exit 1; }; rm -rf "$s"; echo "rewrote $b (provider files: $n, seq: $Q)"
done
# 3. stub dex for missing Honor framework classes
java -jar "$T/smali.jar" a "$R/port-tools/stubs" --api 35 -o "$W/stub.dex"
# 4. Honor framework resources (androidhnext, pkg 0x02) embedded as a second resource package.
#    Downloaded at build time from a public MagicOS 10 (Android 16) system dump; never committed.
HNEXT_URL=${HNEXT_URL:-https://gitlab.com/Van-Firmware-Dumps/honor/HNPGT/-/raw/magic-user-16-BP2A.250605.031.A2-eng.root-test-keys-29305/system/system/framework/framework-res-hnext.apk}
HNEXT_SHA=d2b93d7acf5825bdff32bad7334ee1691344e40dcd0b9a1eec9df1746805bc83
HN=${HNEXT_APK:-$W/hnext.apk}
[ -f "$HN" ] || for i in 1 2 3; do curl -fsSL --retry 3 -o "$HN" "$HNEXT_URL" && break; sleep 10; done
echo "$HNEXT_SHA  $HN" | sha256sum -c -
python3 "$R/port-tools/hnext.py" "$SRC" "$HN" "$W" "$T"
python3 "$R/port-tools/assemble.py" "$SRC" "$W" "$W/unsigned.apk"
"$ZA" -p -f 4 "$W/unsigned.apk" "$W/aligned.apk"
if [ -z "$KS" ]; then
  KS=$W/ci.jks; PW=$W/pw; head -c 18 /dev/urandom | base64 | tr -d '/+=' > "$PW"; ALIAS=ci
  keytool -genkeypair -keystore "$KS" -storepass:file "$PW" -keypass:file "$PW" -alias ci -keyalg RSA -keysize 2048 -validity 365 -dname "CN=CI debug" >/dev/null 2>&1
fi
export KSPW="$(cat "$PW")"
"$AS" sign --ks "$KS" --ks-pass env:KSPW --key-pass env:KSPW --ks-key-alias "$ALIAS" --v4-signing-enabled false --out "$OUT" "$W/aligned.apk"
unset KSPW; "$AS" verify "$OUT"; ls -la "$OUT"; rm -rf "$W"
