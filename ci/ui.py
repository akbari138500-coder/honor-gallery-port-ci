#!/usr/bin/env python3
"""Tiny uiautomator helper. usage:
  ui.py tap <regex> [dumpfile]   tap first node whose text/content-desc/resource-id matches (case-insens.) -> exit 0 if tapped
  ui.py exists <regex>
  ui.py dump <file>"""
import re, subprocess, sys, time
def dump(path="/tmp/ui.xml"):
    for _ in range(3):
        subprocess.run(["adb", "shell", "uiautomator", "dump", "/sdcard/ui.xml"], capture_output=True, timeout=60)
        r = subprocess.run(["adb", "shell", "cat", "/sdcard/ui.xml"], capture_output=True, timeout=30)
        x = r.stdout.decode("utf8", "replace")
        if "<hierarchy" in x:
            open(path, "w").write(x); return x
        time.sleep(1)
    return ""
def find(rx, x):
    pat = re.compile(rx, re.I)
    nodes = [dict(re.findall(r'([\w-]+)="([^"]*)"', m.group(0))) for m in re.finditer(r'<node [^>]*>', x)]
    # visible text / content-desc first; resource-id substring only as a fallback
    for keys in (("text", "content-desc"), ("resource-id",)):
        for attrs in nodes:
            for k in keys:
                v = attrs.get(k, "")
                if v and (pat.fullmatch(v) if k != "resource-id" else pat.search(v.split("/")[-1])):
                    b = re.findall(r'\d+', attrs.get("bounds", ""))
                    if len(b) == 4:
                        x1, y1, x2, y2 = map(int, b)
                        if x2 > x1 and y2 > y1: return (x1 + x2) // 2, (y1 + y2) // 2, v
    return None
cmd = sys.argv[1]
if cmd == "dump": dump(sys.argv[2]); sys.exit(0)
x = dump(sys.argv[3] if len(sys.argv) > 3 else "/tmp/ui.xml")
f = find(sys.argv[2], x)
if not f: print("not found:", sys.argv[2]); sys.exit(1)
if cmd == "tap":
    subprocess.run(["adb", "shell", "input", "tap", str(f[0]), str(f[1])]); print("tapped", f)
else: print("found", f)
