#!/usr/bin/env python3
"""hnext.py <orig.apk> <framework-res-hnext.apk> <workdir> <tools_dir>
Embed Honor's framework resource package 'androidhnext' (id 0x02) into the app's resources.arsc as a second package,
so every 0x02xxxxxx reference resolves on non-Honor phones without renumbering anything.
Honor-private android (0x01) ids used by androidhnext are rewritten per hnext_policy01.txt:
  I = view id mapped by name to AOSP 35, S = private style -> nearest public ancestor, D = dropped (@null / key removed).
Writes <workdir>/resources.arsc and <workdir>/hnx/res/hnx/... (androidhnext's files, 0x01 refs patched)."""
import sys, os, zipfile, struct, subprocess, tempfile
orig, hapk, w, T = sys.argv[1:5]
H = os.path.dirname(os.path.abspath(__file__))
pol = {}
for l in open(os.path.join(H, "hnext_policy01.txt")):
    p = l.split()
    if len(p) == 3: pol[int(p[0], 16)] = (p[1], int(p[2], 16))
t = tempfile.mkdtemp()
zo, zh = zipfile.ZipFile(orig), zipfile.ZipFile(hapk)
open(t + "/app.arsc", "wb").write(zo.read("resources.arsc")); open(t + "/hn.arsc", "wb").write(zh.read("resources.arsc"))
jar = os.path.join(T, "APKEditor.jar")
subprocess.check_call(["javac", "-nowarn", "-cp", jar, "-d", t, os.path.join(H, "HnextMerge.java")])
subprocess.check_call(["java", "-Xmx4g", "-cp", jar + os.pathsep + t, "HnextMerge", t + "/app.arsc", t + "/hn.arsc",
                       os.path.join(H, "hnext_policy01.txt"), os.path.join(w, "resources.arsc"), "res/hnx/"])
def patch_xml(d):
    d = bytearray(d)
    if len(d) < 8 or struct.unpack_from("<H", d, 0)[0] != 3: return bytes(d), 0
    n = 0; p = struct.unpack_from("<H", d, 2)[0]
    while p + 8 <= len(d):
        ty, hs, sz = struct.unpack_from("<HHI", d, p)
        if sz < 8: break
        if ty == 0x180:
            for o in range(p + 8, p + sz, 4):
                v = struct.unpack_from("<I", d, o)[0]
                if v in pol: struct.pack_into("<I", d, o, pol[v][1] if pol[v][0] == "I" else 0); n += 1
        elif ty == 0x102:
            ast, asz, cnt = struct.unpack_from("<HHH", d, p + 24)
            for i in range(cnt):
                o = p + 16 + ast + i * asz; vt = d[o + 15]; v = struct.unpack_from("<I", d, o + 16)[0]
                if vt in (1, 2) and v in pol:
                    if pol[v][1] == 0: d[o + 15] = 1
                    struct.pack_into("<I", d, o + 16, pol[v][1]); n += 1
        p += sz
    return bytes(d), n
CBI = (b"\x17\x17cubicBezierInterpolator\x00", b"\x12\x12linearInterpolator\x00" + b"\x00" * 5)
def fix_interp(d):  # Honor-only <cubicBezierInterpolator> tag is unknown to AOSP -> crash; fall back to linear (same-size utf8 pool entry)
    return d.replace(*CBI)
tot = nf = 0
for i in zh.infolist():
    if not i.filename.startswith("res/"): continue
    data = zh.read(i)
    if i.filename.endswith(".xml"): data, k = patch_xml(data); tot += k; data = fix_interp(data)
    out = os.path.join(w, "hnx", "res/hnx/" + i.filename[4:]); os.makedirs(os.path.dirname(out), exist_ok=True)
    open(out, "wb").write(data); nf += 1
print(f"hnext: merged arsc, {nf} files, {tot} private-id patches in xml")
