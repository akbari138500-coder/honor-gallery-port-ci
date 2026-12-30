#!/bin/bash
# Emulator smoke test for the Honor Gallery port. Runs inside reactivecircus/android-emulator-runner.
set -x
PKG=com.hihonor.photos
OUT=out; mkdir -p $OUT/shots $OUT/ui
UI="python3 ci/ui.py"
n=0
shot() { n=$((n+1)); f=$(printf "%02d-%s" $n "$1"); adb exec-out screencap -p > $OUT/shots/$f.png; $UI dump $OUT/ui/$f.xml; adb shell dumpsys activity activities | grep -m2 -E "ResumedActivity|mResumedActivity" > $OUT/ui/$f.activity.txt; }
dismiss() { for i in 1 2 3 4 5 6 7 8 9 10; do $UI tap '(agree|accept|allow|allow all|ok|continue|got it|start|next|skip|done|enable now|get started|start now|try now|jumptohomepage|while using the app|only this time|同意|允许|确定|继续|知道了|我知道了|开始使用|立即开启|立即体验|同意并继续|下一步|跳过|完成).*' || break; sleep 3; done; }
alive() { adb shell pidof $PKG >/dev/null || { echo "APP NOT RUNNING after $1" | tee -a $OUT/steps.txt; adb shell am start -n $PKG/$ACT >/dev/null 2>&1; sleep 6; }; }
W=$(adb shell wm size | grep -oE '[0-9]+x[0-9]+' | tail -1 | cut -dx -f1); H=$(adb shell wm size | grep -oE '[0-9]+x[0-9]+' | tail -1 | cut -dx -f2)
gx() { echo $(( W * $1 / 100 )); }; gy() { echo $(( H * $1 / 100 )); }

adb shell getprop ro.build.version.sdk > $OUT/device.txt; adb shell getprop ro.product.cpu.abilist >> $OUT/device.txt
# --- sample media ---
mkdir -p media
for i in $(seq 1 12); do convert -size 1600x1200 "plasma:hsl($((i*30)),80%,50%)-hsl($((i*30+90)),80%,40%)" -gravity center -pointsize 120 -fill white -annotate 0 "IMG $i" media/IMG_2026120${i}_1200$i.jpg 2>/dev/null || convert -size 1600x1200 xc:"hsl($((i*30)),80%,50%)" media/IMG_2026120${i}_1200$i.jpg; done
ffmpeg -loglevel error -f lavfi -i testsrc=size=1280x720:rate=30 -f lavfi -i sine=frequency=440 -t 6 -c:v libx264 -pix_fmt yuv420p -c:a aac -shortest media/VID_20261230_120000.mp4
adb shell mkdir -p /sdcard/DCIM/Camera /sdcard/Pictures/Screenshots
for f in media/*.jpg; do adb push $f /sdcard/DCIM/Camera/ >/dev/null; done
adb push media/IMG_2026120{1,2}_*.jpg /sdcard/Pictures/Screenshots/ >/dev/null
adb push media/VID_20261230_120000.mp4 /sdcard/DCIM/Camera/ >/dev/null
adb shell touch /sdcard/DCIM/Camera/VID_20261230_120000.mp4
adb shell content call --method scan_volume --uri content://media --arg external_primary || \
  for f in $(adb shell ls /sdcard/DCIM/Camera/); do adb shell am broadcast -a android.intent.action.MEDIA_SCANNER_SCAN_FILE -d file:///sdcard/DCIM/Camera/$f >/dev/null; done
sleep 3
adb shell content query --uri content://media/external/file --projection _display_name | wc -l > $OUT/media_count.txt

# --- install ---
ls -la app.apk; sha256sum app.apk | tee $OUT/apk.sha256
adb logcat -c
adb logcat -v threadtime > $OUT/logcat.txt 2>&1 &
LOGPID=$!
timeout 600 adb install -r -g app.apk 2>&1 | tee $OUT/install.txt
grep -q Success $OUT/install.txt || { echo INSTALL_FAILED; kill $LOGPID; exit 2; }
for p in READ_MEDIA_IMAGES READ_MEDIA_VIDEO READ_MEDIA_AUDIO READ_EXTERNAL_STORAGE WRITE_EXTERNAL_STORAGE ACCESS_MEDIA_LOCATION POST_NOTIFICATIONS CAMERA; do adb shell pm grant $PKG android.permission.$p 2>/dev/null; done
adb shell appops set $PKG MANAGE_EXTERNAL_STORAGE allow
adb shell appops set --uid $PKG MANAGE_EXTERNAL_STORAGE allow
adb shell appops set $PKG MANAGE_MEDIA allow 2>/dev/null
adb shell dumpsys package $PKG | grep -E "versionName|targetSdk|granted=true" | head -30 > $OUT/package.txt
ACT=$(adb shell cmd package resolve-activity --brief -c android.intent.category.LAUNCHER $PKG | tail -1 | cut -d/ -f2)
echo "launcher=$ACT" | tee -a $OUT/steps.txt

# --- scripted flow ---
adb shell monkey -p $PKG -c android.intent.category.LAUNCHER 1; sleep 10; shot launch
dismiss; sleep 3; shot after-dialogs
alive launch
echo "== timeline scroll" >> $OUT/steps.txt
for i in 1 2 3; do adb shell input swipe $(gx 50) $(gy 75) $(gx 50) $(gy 30) 300; sleep 1; done
for i in 1 2 3; do adb shell input swipe $(gx 50) $(gy 30) $(gx 50) $(gy 80) 300; sleep 1; done
shot timeline; alive timeline
echo "== open photo" >> $OUT/steps.txt
adb shell input tap $(gx 17) $(gy 30); sleep 4; shot open-item; alive open
# if first item was the video, try play
$UI tap '(play|播放).*' && sleep 4 && shot video-play
adb shell input tap $(gx 50) $(gy 50); sleep 3; shot video-or-photo-tap
adb shell input keyevent BACK; sleep 2
adb shell input tap $(gx 50) $(gy 30); sleep 4; shot open-photo2; alive open2
echo "== details" >> $OUT/steps.txt
$UI tap '(details|info|详情|详细信息)' || { $UI tap '(more|更多)' && sleep 2 && $UI tap '(details|详细信息|详情).*'; } || adb shell input swipe $(gx 50) $(gy 70) $(gx 50) $(gy 25) 300
sleep 3; shot details; alive details
adb shell input keyevent BACK; sleep 2
echo "== editor" >> $OUT/steps.txt
$UI tap '(edit|编辑)' ; sleep 6; shot editor; alive editor
$UI tap '(crop|裁剪|剪裁)' && sleep 3 && shot editor-crop
$UI tap '(filter|filters|滤镜)' && sleep 3 && shot editor-filter
for i in 1 2 3; do adb shell input keyevent BACK; sleep 2; $UI tap '(discard|don.t save|不保存|放弃|退出)' ; done
sleep 2; shot back-to-grid; alive editor-exit
echo "== select multiple" >> $OUT/steps.txt
adb shell input swipe $(gx 17) $(gy 30) $(gx 17) $(gy 30) 1200; sleep 2
adb shell input tap $(gx 50) $(gy 30); sleep 1; adb shell input tap $(gx 83) $(gy 30); sleep 2; shot multiselect; alive multiselect
echo "== delete selected -> trash" >> $OUT/steps.txt
$UI tap '(delete|删除)' && sleep 2 && shot delete-confirm && $UI tap '(delete|删除|move to recently deleted|移到最近删除).*' ; sleep 3; shot after-delete; alive delete
adb shell input keyevent BACK; sleep 1
echo "== albums" >> $OUT/steps.txt
$UI tap '(albums|album|相册)' ; sleep 4; shot albums; alive albums
for i in 1 2; do $UI tap '(recently deleted|最近删除).*' && break; adb shell input swipe $(gx 50) $(gy 75) $(gx 50) $(gy 30) 300; sleep 2; done
sleep 3; shot trash; alive trash
adb shell input keyevent BACK; sleep 1
echo "== video via intent" >> $OUT/steps.txt
VURI=$(adb shell content query --uri content://media/external/video/media --projection _id | grep -oE '_id=[0-9]+' | head -1 | cut -d= -f2)
[ -n "$VURI" ] && adb shell am start -a android.intent.action.VIEW -t video/mp4 -d content://media/external/video/media/$VURI -p $PKG; sleep 6; shot video-intent
$UI tap '(play|播放).*'; sleep 3; shot video-intent-play; alive video
adb shell input keyevent BACK; sleep 2
echo "== search" >> $OUT/steps.txt
$UI tap '(search|搜索).*' && sleep 3 && shot search
adb shell input keyevent BACK; adb shell input keyevent BACK
echo "== monkey" >> $OUT/steps.txt
adb shell am start -n $PKG/$ACT; sleep 4
adb shell monkey -p $PKG --throttle 200 --pct-syskeys 0 --ignore-crashes --ignore-timeouts --ignore-security-exceptions -v 600 > $OUT/monkey.txt 2>&1
sleep 3; shot after-monkey
kill $LOGPID 2>/dev/null; sleep 1

# --- crash check ---
python3 - <<'EOF' > out/crashes.txt
import re
L = open("out/logcat.txt", errors="replace").read().splitlines()
out = []; i = 0
while i < len(L):
    l = L[i]
    if "FATAL EXCEPTION" in l and any("com.hihonor.photos" in x for x in L[i:i+3]):
        blk = [l]; j = i + 1
        tag = l.split()[2] if len(l.split()) > 2 else ""
        while j < len(L) and j < i + 80 and (" E AndroidRuntime" in L[j] or "AndroidRuntime" in L[j]): blk.append(L[j]); j += 1
        out.append("\n".join(blk)); i = j; continue
    if "ANR in com.hihonor.photos" in l: out.append("\n".join(L[i:i+12]))
    i += 1
print(f"CRASH_BLOCKS={len(out)}")
for b in out: print("-" * 60); print(b)
EOF
grep -E "NoClassDefFoundError|NoSuchMethodError|NoSuchFieldError|ClassNotFoundException: com.hihonor|SecurityException" $OUT/logcat.txt | grep -v "^--" | sort | uniq -c | sort -rn | head -80 > $OUT/linkage-errors.txt
head -1 $OUT/crashes.txt
grep -q "CRASH_BLOCKS=0" $OUT/crashes.txt
