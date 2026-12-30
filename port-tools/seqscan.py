#!/usr/bin/env python3
"""seqscan.py dex... : print dex files that call API 35-only members (SequencedCollection on List/ArrayList, Math.clamp, ...) rewritten by seqfix.py."""
import struct, sys
NAMES = {b"getFirst", b"getLast", b"removeFirst", b"removeLast", b"addFirst", b"addLast"}
CLS = {b"Ljava/util/List;", b"Ljava/util/ArrayList;", b"Ljava/util/concurrent/CopyOnWriteArrayList;"}
# other API 35 members rewritten to Lcom/hihonor/port/Api35Compat; by seqfix.py
EXTRA = {(b"Ljava/util/HashMap;", b"newHashMap"), (b"Ljava/lang/Math;", b"clamp"), (b"Ljava/lang/Math;", b"ceilDiv"),
         (b"Ljava/lang/CharSequence;", b"isEmpty"), (b"Landroid/graphics/Paint;", b"getFontMetricsForLocale"),
         (b"Landroid/database/sqlite/SQLiteDatabase;", b"getLastInsertRowId"), (b"Landroid/graphics/Gainmap;", b"<init>")}
def uleb(d, o):
    r = s = 0
    while True:
        b = d[o]; o += 1; r |= (b & 0x7f) << s; s += 7
        if b < 0x80: return r, o
def hits(p):
    d = open(p, "rb").read()
    sid_n, sid_o, tid_n, tid_o = struct.unpack_from("<4I", d, 0x38); mid_n, mid_o = struct.unpack_from("<2I", d, 0x58)
    def s(i):
        o = struct.unpack_from("<I", d, sid_o + 4 * i)[0]; _, o = uleb(d, o); e = d.index(b"\0", o); return d[o:e]
    n = 0
    for i in range(mid_n):
        c, _, nm = struct.unpack_from("<HHI", d, mid_o + 8 * i)
        nn = s(nm); cc = s(struct.unpack_from("<I", d, tid_o + 4 * c)[0])
        if (nn in NAMES and cc in CLS) or (cc, nn) in EXTRA: n += 1
    return n
for p in sys.argv[1:]:
    k = hits(p)
    if k: print(p, k)
