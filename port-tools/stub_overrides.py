#!/usr/bin/env python3
"""stub_overrides.py <stubs_dir> : hand fixes applied after gen_stubs.py (found by emulator CI)."""
import sys, os, re
d = sys.argv[1]
def patch(rel, method, body):
    p = os.path.join(d, rel); s = open(p).read()
    pat = re.compile(r"(\.method [^\n]*" + re.escape(method) + r"\n).*?(\.end method)", re.S)
    s2, n = pat.subn(lambda m: m.group(1) + body + "\n" + m.group(2), s); assert n == 1, (rel, method)
    open(p, "w").write(s2); print("override", rel, method)
# callers null-check the result but index [0] of a non-null array -> AIOOBE on empty array (CloudOucUpdataUtils)
patch("com/hihonor/android/cust/HwCfgFilePolicy.smali", "getDownloadCfgFile(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;",
      ".locals 1\nconst/4 v0, 0x0\nreturn-object v0")
