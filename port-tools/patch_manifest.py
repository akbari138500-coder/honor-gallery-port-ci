#!/usr/bin/env python3
"""Patch binary AndroidManifest.xml in place: minSdk/targetSdk ints, same-length string replacements.
usage: patch_manifest.py in.xml out.xml MIN TARGET [old=new ...]"""
import struct, sys
src, dst, mn, tg = sys.argv[1], sys.argv[2], int(sys.argv[3]), int(sys.argv[4])
reps = [a.split("=", 1) for a in sys.argv[5:]]
b = bytearray(open(src, "rb").read())
assert struct.unpack("<H", b[0:2])[0] == 3
p = 8; resmap = []; spool = None
while p < len(b):
    t, hs, sz = struct.unpack("<HHI", b[p:p+8])
    if t == 0x0001: spool = p
    elif t == 0x0180: resmap = list(struct.unpack(f"<{(sz-8)//4}I", b[p+8:p+sz]))
    elif t == 0x0102:  # start element
        ac_start, ac_size, ac_count = struct.unpack("<HHH", b[p+24:p+30])
        a0 = p + 16 + ac_start
        for i in range(ac_count):
            a = a0 + i * ac_size
            name = struct.unpack("<I", b[a+4:a+8])[0]
            rid = resmap[name] if name < len(resmap) else 0
            dtype = b[a+15]
            if rid == 0x0101020c and dtype == 0x10: b[a+16:a+20] = struct.pack("<I", mn); print("minSdk ->", mn)
            if rid == 0x01010270 and dtype == 0x10: b[a+16:a+20] = struct.pack("<I", tg); print("targetSdk ->", tg)
    p += sz
# same-length string replacements in string pool (UTF-8 or UTF-16)
flags = struct.unpack("<I", b[spool+16:spool+20])[0]
enc = "utf-8" if flags & 0x100 else "utf-16-le"
term = b"\x00" if enc == "utf-8" else b"\x00\x00"
for old, new in reps:
    first = old.startswith("^")   # ^old=new : exact string, first pool entry only
    if first: old = old[1:]
    exact = first or old.startswith("@")
    if old.startswith("@"): old = old[1:]
    assert len(old) == len(new)
    o, n = old.encode(enc), new.encode(enc)
    if exact: o, n = o + term, n + term
    if first:
        i = b.find(b"\x00" + o) if enc == "utf-16-le" else b.find(o)
        assert i >= 0, old; i += 1 if enc == "utf-16-le" else 0
        b[i:i+len(o)] = n; print(f"{old} -> {new}: first@{i}")
    else:
        c = b.count(o); b[:] = b.replace(o, n); print(f"{old} -> {new}: {c}")
open(dst, "wb").write(b)
