#!/usr/bin/env python3
"""List references to members of SDK (android.jar 35) classes that don't exist in API 35 (API-36+ or hidden/OEM members).
usage: memberscan.py <smali_root> <android.jar> <out.txt>"""
import os, re, sys, zipfile, struct
from multiprocessing import Pool
from collections import defaultdict
root, jar, outf = sys.argv[1:4]
def parse(data):
    p = 10; cnt = struct.unpack(">H", data[8:10])[0]; cp = [None] * cnt; i = 1
    while i < cnt:
        t = data[p]; p += 1
        if t == 1:
            l = struct.unpack(">H", data[p:p+2])[0]; cp[i] = data[p+2:p+2+l].decode("utf8", "replace"); p += 2 + l
        elif t in (3, 4): p += 4
        elif t in (5, 6): p += 8; i += 1
        elif t == 7 or t == 8 or t == 16 or t == 19 or t == 20: cp[i] = ("c", struct.unpack(">H", data[p:p+2])[0]) if t == 7 else None; p += 2
        elif t == 15: p += 3
        else: p += 4
        i += 1
    p += 2; this = cp[cp[struct.unpack(">H", data[p:p+2])[0]][1]]; p += 2
    si = struct.unpack(">H", data[p:p+2])[0]; sup = cp[cp[si][1]] if si else None; p += 2
    ni = struct.unpack(">H", data[p:p+2])[0]; p += 2
    ifs = [cp[cp[struct.unpack(">H", data[p+2*k:p+2*k+2])[0]][1]] for k in range(ni)]; p += 2 * ni
    mem = set()
    for kind in ("f", "m"):
        n = struct.unpack(">H", data[p:p+2])[0]; p += 2
        for _ in range(n):
            _, ni_, di, ac = struct.unpack(">HHHH", data[p:p+8]); p += 8
            name, desc = cp[ni_], cp[di]
            mem.add(name + (desc if kind == "m" else ":" + desc))
            for _ in range(ac):
                l = struct.unpack(">I", data[p+2:p+6])[0]; p += 6 + l
    return this, sup, ifs, mem
C = {}
with zipfile.ZipFile(jar) as z:
    for n in z.namelist():
        if n.endswith(".class"):
            t, s, i, m = parse(z.read(n)); C[t] = (s, i, m)
def has(cls, key, seen=None):
    seen = seen or set()
    if cls is None or cls in seen: return False
    seen.add(cls)
    if cls not in C: return True  # unknown (app class) -> assume ok
    s, ifs, m = C[cls]
    if key in m: return True
    return has(s, key, seen) or any(has(i, key, seen) for i in ifs)
MREF = re.compile(r'(L[^;]+;)->([^(:\s]+)(\([^)]*\)\S+)')
FREF = re.compile(r'(L[^;]+;)->([^(:\s]+):(\S+)')
def scan(path):
    out = []
    cur = None
    for ln in open(path, errors="replace"):
        if ln.startswith(".class"): cur = ln.split()[-1]
        s = ln.strip()
        if not (s.startswith("invoke") or s[1:4] in ("get", "put")): continue
        m = MREF.search(s) or FREF.search(s)
        if not m: continue
        cls = m.group(1)[1:-1]
        if cls not in C: continue
        key = m.group(2) + m.group(3) if "(" in m.group(3) else m.group(2) + ":" + m.group(3)
        if not has(cls, key): out.append((cls + "->" + key, cur))
    return out
files = [os.path.join(dp, f) for dp, _, fs in os.walk(root) for f in fs if f.endswith(".smali")]
with Pool(2) as p: res = p.map(scan, files, chunksize=400)
agg = defaultdict(set)
for r in res:
    for k, w in r: agg[k].add(w)
with open(outf, "w") as fh:
    for k in sorted(agg): fh.write(f"{k}\t{len(agg[k])}\t{' '.join(sorted(agg[k])[:3])}\n")
print(len(agg), "missing SDK members")
