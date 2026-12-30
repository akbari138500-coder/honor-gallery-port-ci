#!/usr/bin/env python3
"""Scan baksmali output; list referenced classes/members absent from both the APK and the API-35 SDK.
usage: scan.py <smali_root> <sdk_classes.txt> <out.json>"""
import os, re, sys, json
from multiprocessing import Pool
from collections import defaultdict
root, sdkf, outf = sys.argv[1:4]
SDK = set(l.strip() for l in open(sdkf))
MREF = re.compile(r'^\s*(invoke-\w+(?:/range)?)\s+\{[^}]*\},\s*(L[^;]+;)->([^(]+)(\([^)]*\))(\S+)')
FREF = re.compile(r'^\s*([si](?:get|put)[-\w]*)\s+[^,]+(?:,\s*[^,]+)?,\s*(L[^;]+;)->([^:]+):(\S+)')
TREF = re.compile(r'L[a-zA-Z0-9_$/\-]+;')
def scan(path):
    d = {"def": None, "super": None, "ifaces": [], "m": [], "f": [], "t": set()}
    with open(path, errors="replace") as fh:
        for ln in fh:
            if ln.startswith(".class"): d["def"] = ln.split()[-1]
            elif ln.startswith(".super"): d["super"] = ln.split()[-1]
            elif ln.startswith(".implements"): d["ifaces"].append(ln.split()[-1])
            m = MREF.match(ln)
            if m: d["m"].append(m.groups()); continue
            f = FREF.match(ln)
            if f: d["f"].append(f.groups()); continue
            if 'L' in ln and ('const-class' in ln or 'check-cast' in ln or 'instance-of' in ln or 'new-instance' in ln or '.field' in ln or '.method' in ln or 'catch' in ln):
                d["t"].update(TREF.findall(ln))
    d["t"] = list(d["t"]); d["path"] = path
    return d
files = [os.path.join(dp, f) for dp, _, fs in os.walk(root) for f in fs if f.endswith(".smali")]
with Pool(2) as p: res = p.map(scan, files, chunksize=400)
defined = {r["def"] for r in res}
def missing(t):
    if not t.startswith("L"): return False
    return t not in defined and t[1:-1] not in SDK and not t.startswith(("Ljava/", "Ljavax/", "Ldalvik/", "Lsun/", "Llibcore/", "Lorg/json/", "Lorg/xml/", "Lorg/w3c/"))
miss = defaultdict(lambda: {"methods": {}, "fields": {}, "users": set(), "subclassed_by": [], "implemented_by": []})
for r in res:
    who = r["def"]
    if r["super"] and missing(r["super"]): miss[r["super"]]["subclassed_by"].append(who)
    for i in r["ifaces"]:
        if missing(i): miss[i]["implemented_by"].append(who)
    for kind, cls, name, args, ret in r["m"]:
        if missing(cls):
            e = miss[cls]; e["users"].add(who)
            e["methods"].setdefault(name + args + ret, set()).add(kind.split("/")[0])
    for kind, cls, name, typ in r["f"]:
        if missing(cls):
            e = miss[cls]; e["users"].add(who)
            e["fields"].setdefault(name + ":" + typ, set()).add("static" if kind.startswith("s") else "inst")
    for t in r["t"]:
        if missing(t): miss[t]["users"].add(who)
out = {c: {"methods": {k: sorted(v) for k, v in e["methods"].items()}, "fields": {k: sorted(v) for k, v in e["fields"].items()},
           "nusers": len(e["users"]), "users": sorted(e["users"])[:5], "subclassed_by": e["subclassed_by"], "implemented_by": e["implemented_by"]}
       for c, e in miss.items()}
json.dump(out, open(outf, "w"), indent=1)
json.dump(sorted(defined), open(outf + ".defined.json", "w"))
print(len(files), "classes;", len(out), "missing types")
