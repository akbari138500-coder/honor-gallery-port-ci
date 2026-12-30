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
# static fields were left null -> NPE (BucketNames.formatPath uses ExternalStorageFile.separator). Give every stub
# static field a value in <clinit>: own-type constants get an instance, known strings get their real values.
STR = {"Lcom/hihonor/android/libcore/io/ExternalStorageFile;->separator": "/",
       "Lcom/hihonor/android/app/GtaPkgNameConstant;->GTA_PRODUCT_VENDOR_LOWER": "hihonor",
       "Lcom/hihonor/android/app/GtaPkgNameConstant;->GTA_PACKAGE_NAME_SCANNER": "com.hihonor.scanner",
       "Lcom/hihonor/android/app/GtaPkgNameConstant;->GTA_PACKAGE_NAME_MOVIE": "com.hihonor.himovie",
       "Lcom/hihonor/android/app/GtaPkgNameConstant;->GTA_PACKAGE_NAME_MUSIC": "com.hihonor.music",
       "Lcom/hihonor/android/os/Build;->MAGIC_VERSION": ""}
for root, _, fs in os.walk(d):
    for f in fs:
        p = os.path.join(root, f); s = open(p).read()
        if "<clinit>" in s: continue
        cls = re.search(r"^\.class [^\n]*?(L[^;\s]+;)", s, re.M).group(1)
        body = []
        for name, ty in re.findall(r"^\.field public static (\w+):(\S+)$", s, re.M):
            ref = f"{cls}->{name}:{ty}"
            if ty == cls: body += [f"new-instance v0, {cls}", f"invoke-direct {{v0}}, {cls}-><init>()V", f"sput-object v0, {ref}"]
            elif ty == "Ljava/lang/String;":
                k = f"{cls}->{name}"
                if k == "Lcom/hihonor/android/os/Build;->DISPLAY": body += ["sget-object v0, Landroid/os/Build;->DISPLAY:Ljava/lang/String;", f"sput-object v0, {ref}"]
                else: body += [f'const-string v0, "{STR.get(k, "")}"', f"sput-object v0, {ref}"]
            elif ty == "C" and name == "separatorChar": body += ["const/16 v0, 0x2f", f"sput-char v0, {ref}"]
        if body:
            open(p, "w").write(s + "\n.method static constructor <clinit>()V\n.locals 1\n" + "\n".join(body) + "\nreturn-void\n.end method\n")
            print("clinit", f, len(body) // 2)
# LivePhotoCore (com.motion.core, absent on non-Honor) is stubbed by gen_stubs (prefix added); report init failure
patch("com/motion/core/LivePhotoCore.smali", "initCore(Landroid/content/Context;)I", ".locals 2\nconst/4 v0, -0x1\nreturn v0")
