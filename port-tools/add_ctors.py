#!/usr/bin/env python3
"""add_ctors.py <stubs_dir> : give stub View subclasses the standard inflation constructors and stub
Drawables a public no-arg constructor (layout/drawable inflation instantiates them by reflection)."""
import sys, os, re
VIEW = {"Landroid/widget/" + c + ";" for c in "FrameLayout GridView TextView Toolbar ImageView ListView RelativeLayout ScrollView SearchView LinearLayout".split()}
SIGS = ["Landroid/content/Context;", "Landroid/content/Context;Landroid/util/AttributeSet;", "Landroid/content/Context;Landroid/util/AttributeSet;I"]
DRAW = ("Landroid/graphics/drawable/",)
def ctor(sup, sig):
    n = sig.count(";") + sig.count("I") - sig.count("I;") + 1  # this + args (I is 1 reg)
    regs = ", ".join(f"p{i}" for i in range(n))
    return f"\n.method public constructor <init>({sig})V\n.locals 0\ninvoke-direct {{{regs}}}, {sup}-><init>({sig})V\nreturn-void\n.end method\n"
for root, _, fs in os.walk(sys.argv[1]):
    for f in fs:
        p = os.path.join(root, f); s = open(p).read()
        m = re.search(r"^\.super (\S+)", s, re.M)
        if not m: continue
        sup = m.group(1); add = []
        sigs = SIGS if sup in VIEW else ([""] if sup.startswith(DRAW) else [])
        for sig in sigs:
            if f"constructor <init>({sig})V" not in s: add.append(ctor(sup, sig))
        if add: open(p, "w").write(s + "".join(add)); print("ctors", f, len(add))
