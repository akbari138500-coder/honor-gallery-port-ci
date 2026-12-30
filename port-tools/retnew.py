#!/usr/bin/env python3
"""retnew.py <stubs_dir> : stub methods returning Rect/Bundle/Intent/Boolean give an empty object instead of null
(callers read e.g. Rect.left without a null check: ProductFeature.getSlideSize <- ExtDisplaySizeUtilEx.getDisplaySafeInsets)."""
import os, re, sys
NEW = {"Landroid/graphics/Rect;", "Landroid/os/Bundle;", "Landroid/content/Intent;", "Landroid/graphics/RectF;", "Landroid/graphics/Point;"}
n = 0
for root, _, fs in os.walk(sys.argv[1]):
    for f in fs:
        p = os.path.join(root, f); s = open(p).read()
        def fix(m):
            global n
            r = m.group(2)
            if r in NEW: body = f"new-instance v0, {r}\ninvoke-direct {{v0}}, {r}-><init>()V\nreturn-object v0"
            elif r == "Ljava/lang/Boolean;": body = "sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;\nreturn-object v0"
            else: return m.group(0)
            n += 1; return m.group(1) + body + "\n.end method"
        s2 = re.sub(r"(\.method [^\n]*\)(L[^;\n]+;)\n\.locals \d+\n)const/4 v0, 0x0\nreturn-object v0\n\.end method", fix, s)
        if s2 != s: open(p, "w").write(s2)
print("retnew:", n, "methods")
