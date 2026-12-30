#!/usr/bin/env python3
"""memberfix.py <smali_dir> <dexname> : add the no-op methods listed in member_adds.txt to the app's own classes."""
import os, sys
d, dex = sys.argv[1:3]; n = 0
for l in open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "member_adds.txt")):
    p = l.split()
    if not p or p[0].startswith("#") or p[0] != dex: continue
    cls, m = p[1], p[2]; static = len(p) > 3
    f = os.path.join(d, cls[1:-1] + ".smali"); s = open(f).read()
    if m == "CATCH-ALL":
        k = ".catch Ljava/lang/NoSuchFieldException; {:try_start_4 .. :try_end_c} :catch_d"
        if k in s and "Ljava/lang/RuntimeException; {:try_start_4" not in s:
            s = s.replace(k, k + "\n    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_c} :catch_d"
                                  "\n    .catch Ljava/lang/LinkageError; {:try_start_4 .. :try_end_c} :catch_d", 1)
            open(f, "w").write(s); n += 1
        continue
    if f" {m}\n" in s: continue
    r = m[m.index(")") + 1:]
    if r == "V": body = "return-void"
    elif r in ("Z", "I", "B", "S", "C", "F"): body = "const/4 v0, 0x0\nreturn v0"
    elif r in ("J", "D"): body = "const-wide/16 v0, 0x0\nreturn-wide v0"
    elif r == "Ljava/util/Map;": body = "new-instance v0, Ljava/util/HashMap;\ninvoke-direct {v0}, Ljava/util/HashMap;-><init>()V\nreturn-object v0"
    elif r == cls and not static: body = "return-object p0"
    else: body = "const/4 v0, 0x0\nreturn-object v0"
    s += f"\n.method public {'static ' if static else ''}{m}\n.locals 2\n{body}\n.end method\n"
    open(f, "w").write(s); n += 1
print("memberfix:", n, "methods")
