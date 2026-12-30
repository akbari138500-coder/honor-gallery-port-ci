#!/usr/bin/env python3
"""seqfix.py <smali_dir> : rewrite List/ArrayList getFirst/getLast/removeFirst/removeLast/addFirst/addLast (API 35+)
to static calls into Lcom/hihonor/port/SeqCompat; (stub dex) so the app also runs on API 31-34."""
import os, re, sys
R = re.compile(r"invoke-(?:interface|virtual)(/range)? \{([^}]*)\}, Ljava/util/(?:List|ArrayList);->(getFirst|getLast|removeFirst|removeLast)\(\)Ljava/lang/Object;")
A = re.compile(r"invoke-(?:interface|virtual)(/range)? \{([^}]*)\}, Ljava/util/(?:List|ArrayList);->(addFirst|addLast)\(Ljava/lang/Object;\)V")
n = 0
for root, _, fs in os.walk(sys.argv[1]):
    for f in fs:
        p = os.path.join(root, f); s = open(p, encoding="utf-8").read()
        if "Ljava/util/List;->" not in s and "Ljava/util/ArrayList;->" not in s: continue
        s2, k1 = R.subn(lambda m: f"invoke-static{m.group(1) or ''} {{{m.group(2)}}}, Lcom/hihonor/port/SeqCompat;->{m.group(3)}(Ljava/util/List;)Ljava/lang/Object;", s)
        s2, k2 = A.subn(lambda m: f"invoke-static{m.group(1) or ''} {{{m.group(2)}}}, Lcom/hihonor/port/SeqCompat;->{m.group(3)}(Ljava/util/List;Ljava/lang/Object;)V", s2)
        if k1 + k2: open(p, "w", encoding="utf-8").write(s2); n += k1 + k2
print("seqfix:", n, "call sites")
