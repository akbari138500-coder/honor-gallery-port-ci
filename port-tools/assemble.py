#!/usr/bin/env python3
"""assemble.py original.apk workdir out.apk : original entries + patched manifest/dex + stub dex as next classesN.dex"""
import zipfile, os, sys, re
src, w, outp = sys.argv[1:4]
s = zipfile.ZipFile(src); out = zipfile.ZipFile(outp, "w")
repl = {"AndroidManifest.xml": os.path.join(w, "AndroidManifest.xml")}
for f in os.listdir(os.path.join(w, "patched_dex")): repl[f] = os.path.join(w, "patched_dex", f)
if os.path.exists(os.path.join(w, "resources.arsc")): repl["resources.arsc"] = os.path.join(w, "resources.arsc")
nmax = 1
for i in s.infolist():
    n = i.filename
    m = re.fullmatch(r"classes(\d*)\.dex", n)
    if m: nmax = max(nmax, int(m.group(1) or 1))
    if n.startswith("META-INF/") and n.split(".")[-1] in ("SF", "RSA", "EC", "DSA", "MF"): continue
    data = open(repl[n], "rb").read() if n in repl else s.read(n)
    zi = zipfile.ZipInfo(n, date_time=i.date_time); zi.compress_type = i.compress_type; zi.external_attr = i.external_attr
    out.writestr(zi, data)
zi = zipfile.ZipInfo(f"classes{nmax+1}.dex", date_time=(2026, 12, 30, 0, 0, 0)); zi.compress_type = zipfile.ZIP_DEFLATED
out.writestr(zi, open(os.path.join(w, "stub.dex"), "rb").read())
hx = os.path.join(w, "hnx"); nh = 0
for r, _, fs in os.walk(hx):
    for f in sorted(fs):
        fp = os.path.join(r, f); n = os.path.relpath(fp, hx); zi = zipfile.ZipInfo(n, date_time=(2026, 12, 30, 0, 0, 0))
        zi.compress_type = zipfile.ZIP_STORED if n.endswith((".png", ".webp", ".jpg", ".ogg")) else zipfile.ZIP_DEFLATED
        out.writestr(zi, open(fp, "rb").read()); nh += 1
out.close(); print("androidhnext files added:", nh)
print("stub ->", f"classes{nmax+1}.dex", "patched:", sorted(repl))
