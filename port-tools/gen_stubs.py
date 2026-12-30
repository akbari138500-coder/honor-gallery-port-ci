#!/usr/bin/env python3
"""Generate smali stubs for missing Honor framework classes.
usage: gen_stubs.py missing.json android.jar outdir"""
import json, os, re, sys
sys.argv_saved = sys.argv
mj, jar, outdir = sys.argv[1:4]
sys.argv = [sys.argv[0], "/dev/null", jar, "/dev/null"]
# reuse class-model parser from memberscan
import importlib.util, zipfile, struct
src = open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "memberscan.py")).read()
parse_src = src[src.index("def parse"):src.index("C = {}")]
ns = {"struct": struct}; exec(parse_src, ns); parse = ns["parse"]
C = {}
with zipfile.ZipFile(jar) as z:
    for n in z.namelist():
        if n.endswith(".class"):
            t, s, i, m = parse(z.read(n)); C[t] = (s, i, m)
def real_has(cls, key, seen=None):
    seen = seen or set()
    if cls is None or cls in seen or cls not in C: return False
    seen.add(cls); s, ifs, m = C[cls]
    return key in m or real_has(s, key, seen) or any(real_has(i, key, seen) for i in ifs)

D = json.load(open(mj))
STUB_PREFIX = ("Lcom/motion/core/", "Lcom/hihonor/aipluginengine/", "Lcom/hihonor/agpcharge/", "Lcom/hihonor/android/", "Lcom/hihonor/libcore/", "Lcom/hihonor/secure/", "Lcom/obric/", "Lcom/hihonor/mcs/")
# widgets referenced from layout XML that code never references
XML_ONLY = ["Lcom/hihonor/android/widget/HwTextView;", "Lcom/hihonor/android/widget/HwToolbar;", "Lcom/hihonor/android/widget/ImageView;",
            "Lcom/hihonor/android/widget/ListView;", "Lcom/hihonor/android/widget/HnIconVectorDrawable;",
            "Lcom/hihonor/android/widget/SearchView;", "Lcom/hihonor/android/app/HwFragmentFrameLayout;"]
for x in XML_ONLY: D.setdefault(x, {"methods": {}, "fields": {}, "subclassed_by": [], "implemented_by": []})
SUPER = {
 "widget/ListView;": "android/widget/ListView", "widget/HwPopupWindow;": "android/widget/PopupWindow",
 "widget/ImageView;": "android/widget/ImageView", "widget/HwGridView;": "android/widget/GridView",
 "widget/ScrollView;": "android/widget/ScrollView", "widget/RemoteableRelativeLayout;": "android/widget/RelativeLayout",
 "widget/HwTextView;": "android/widget/TextView", "widget/HwToolbar;": "android/widget/Toolbar",
 "widget/SearchView;": "android/widget/SearchView", "app/HwFragmentFrameLayout;": "android/widget/FrameLayout",
 "widget/HnIconVectorDrawable;": "android/graphics/drawable/VectorDrawable",
 "io/ExternalStorageFile;": "java/io/File", "io/ExternalStorageRandomAccessFile;": "java/io/RandomAccessFile",
 "io/ExternalStorageFileOutputStream;": "java/io/FileOutputStream", "io/ExternalStorageFileInputStream;": "java/io/FileInputStream",
 "appclip/AppClipHolderService;": "android/app/Service",
}
def super_of(c):
    for k, v in SUPER.items():
        if c.endswith(k): return v
    if c.endswith("$Stub;"): return "android/os/Binder"
    return "java/lang/Object"
stubs = {c: e for c, e in D.items() if c.startswith(STUB_PREFIX)}
def is_iface(c, e):
    kinds = {k for v in e["methods"].values() for k in v}
    if e.get("implemented_by"): return True
    if "invoke-interface" in kinds: return True
    return False
IFACE = {c for c, e in stubs.items() if is_iface(c, e) and not e.get("subclassed_by")}
CONCRETE_OBJ = {c for c in stubs if c not in IFACE and super_of(c) == "java/lang/Object"}
TOK = re.compile(r'\[*(?:L[^;]+;|[ZBSCIJFDV])')
def split(desc):
    a, r = desc[1:].split(")"); return TOK.findall(a), r
def ret_code(r, params, static, cls):
    # register of each param
    regs = []; n = 0 if static else 1
    for p in params: regs.append(n); n += 2 if p in ("J", "D") else 1
    if r == "V": return ["return-void"]
    if params and params[-1] == r and r not in ("Z",):
        reg = regs[-1]
        op = "return-wide" if r in ("J", "D") else ("return" if len(r) == 1 else "return-object")
        return [f"{op} p{reg}"]
    if r in ("J", "D"): return ["const-wide/16 v0, 0x0", "return-wide v0"]
    if len(r) == 1: return ["const/4 v0, 0x0", "return v0"]
    if r == "Ljava/lang/String;": return ['const-string v0, ""', "return-object v0"]
    for t, impl in (("Ljava/util/List;", "Ljava/util/ArrayList;"), ("Ljava/util/ArrayList;", "Ljava/util/ArrayList;"),
                    ("Ljava/util/Collection;", "Ljava/util/ArrayList;"), ("Ljava/util/Map;", "Ljava/util/HashMap;"),
                    ("Ljava/util/HashMap;", "Ljava/util/HashMap;"), ("Ljava/util/Set;", "Ljava/util/HashSet;")):
        if r == t: return [f"new-instance v0, {impl}", f"invoke-direct {{v0}}, {impl}-><init>()V", "return-object v0"]
    if r.startswith("["): return ["const/4 v0, 0x0", f"new-array v0, v0, {r}", "return-object v0"]
    if r in CONCRETE_OBJ: return [f"new-instance v0, {r}", f"invoke-direct {{v0}}, {r}-><init>()V", "return-object v0"]
    return ["const/4 v0, 0x0", "return-object v0"]
def ctor(cls, sup, desc):
    params, _ = split(desc)
    lines = []
    if sup == "java/lang/Object" or not params and real_has(sup, "<init>()V"):
        lines.append(f"invoke-direct {{p0}}, L{sup};-><init>()V")
    elif real_has(sup, "<init>" + desc):
        n = 1 + sum(2 if p in ("J", "D") else 1 for p in params)
        regs = ", ".join(f"p{i}" for i in range(n)) if n <= 5 else None
        lines.append(f"invoke-direct {{{regs}}}, L{sup};-><init>{desc}" if regs else f"invoke-direct/range {{p0 .. p{n-1}}}, L{sup};-><init>{desc}")
    elif params and params[0] == "Landroid/content/Context;" and real_has(sup, "<init>(Landroid/content/Context;)V"):
        lines.append(f"invoke-direct {{p0, p1}}, L{sup};-><init>(Landroid/content/Context;)V")
    elif real_has(sup, "<init>()V"):
        lines.append(f"invoke-direct {{p0}}, L{sup};-><init>()V")
    else:
        # e.g. File(String) fallback: pass "/" path
        if real_has(sup, "<init>(Ljava/lang/String;)V"):
            lines += ['const-string v0, "/"', f"invoke-direct {{p0, v0}}, L{sup};-><init>(Ljava/lang/String;)V"]
        elif real_has(sup, "<init>(Ljava/lang/String;Ljava/lang/String;)V"):
            lines += ['const-string v0, "/"', 'const-string v1, "r"', f"invoke-direct {{p0, v0, v1}}, L{sup};-><init>(Ljava/lang/String;Ljava/lang/String;)V"]
        else: raise SystemExit(f"no ctor for {cls} {desc} super {sup}")
    return lines + ["return-void"]
count = 0; report = []
for c, e in stubs.items():
    sup = super_of(c); iface = c in IFACE
    out = [f".class public {'abstract interface ' if iface else ''}{c}", f".super Ljava/lang/Object;" if iface else f".super L{sup};", ""]
    for f, kinds in e["fields"].items():
        name, typ = f.split(":", 1)
        out.append(f".field public {'static ' if 'static' in kinds else ''}{name}:{typ}")
    methods = dict(e["methods"])
    if not iface and sup == "java/lang/Object": methods.setdefault("<init>()V", ["invoke-direct"])
    for m, kinds in methods.items():
        name = m[:m.index("(")]; desc = m[len(name):]
        params, r = split(desc)
        if name == "<clinit>": continue
        if name == "<init>":
            if iface: continue
            out += [f".method public constructor <init>{desc}", ".locals 2"] + ctor(c, sup, desc) + [".end method", ""]
            continue
        static = "invoke-static" in kinds
        if not static and sup != "java/lang/Object" and real_has(sup, name + desc): continue
        if iface and not static:
            out += [f".method public abstract {name}{desc}", ".end method", ""]; continue
        out += [f".method public {'static ' if static else ''}{name}{desc}", ".locals 2"] + ret_code(r, params, static, c) + [".end method", ""]
    p = os.path.join(outdir, c[1:-1] + ".smali"); os.makedirs(os.path.dirname(p), exist_ok=True)
    open(p, "w").write("\n".join(out) + "\n"); count += 1
    report.append(f"{c[1:-1]}\t{'interface' if iface else 'extends ' + sup}\t{len(methods)} methods\t{len(e['fields'])} fields")
open(os.path.join(os.path.dirname(outdir.rstrip('/')), "stubs_report.tsv"), "w").write("\n".join(sorted(report)) + "\n")
print(count, "stub classes")
