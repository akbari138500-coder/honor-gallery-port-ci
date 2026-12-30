#!/usr/bin/env python3
"""seqfix.py <smali_dir> : rewrite List/ArrayList getFirst/getLast/removeFirst/removeLast/addFirst/addLast (API 35+)
to static calls into Lcom/hihonor/port/SeqCompat; (stub dex) so the app also runs on API 31-34."""
import os, re, sys
R = re.compile(r"invoke-(?:interface|virtual)(/range)? \{([^}]*)\}, Ljava/util/(?:List|ArrayList|concurrent/CopyOnWriteArrayList);->(getFirst|getLast|removeFirst|removeLast)\(\)Ljava/lang/Object;")
A = re.compile(r"invoke-(?:interface|virtual)(/range)? \{([^}]*)\}, Ljava/util/(?:List|ArrayList|concurrent/CopyOnWriteArrayList);->(addFirst|addLast)\(Ljava/lang/Object;\)V")
AC = "Lcom/hihonor/port/Api35Compat;"
X = [(re.compile(r"invoke-static(/range)? \{([^}]*)\}, Ljava/util/HashMap;->newHashMap\(I\)Ljava/util/HashMap;"), r"invoke-static\1 {\2}, " + AC + "->newHashMap(I)Ljava/util/HashMap;"),
     (re.compile(r"invoke-static(/range)? \{([^}]*)\}, Ljava/lang/Math;->(clamp\(JII\)I|clamp\(FFF\)F|ceilDiv\(II\)I)"), r"invoke-static\1 {\2}, " + AC + r"->\3"),
     (re.compile(r"invoke-interface(/range)? \{([^}]*)\}, Ljava/lang/CharSequence;->isEmpty\(\)Z"), r"invoke-static\1 {\2}, " + AC + "->isEmpty(Ljava/lang/CharSequence;)Z"),
     (re.compile(r"invoke-virtual(/range)? \{([^}]*)\}, Landroid/graphics/Paint;->getFontMetricsForLocale\(Landroid/graphics/Paint\$FontMetrics;\)V"), r"invoke-static\1 {\2}, " + AC + "->getFontMetricsForLocale(Landroid/graphics/Paint;Landroid/graphics/Paint$FontMetrics;)V"),
     (re.compile(r"invoke-virtual(/range)? \{([^}]*)\}, Landroid/database/sqlite/SQLiteDatabase;->getLastInsertRowId\(\)J"), r"invoke-static\1 {\2}, " + AC + "->getLastInsertRowId(Landroid/database/sqlite/SQLiteDatabase;)J"),
     (re.compile(r"invoke-direct \{([vp]\d+), ([vp]\d+), ([vp]\d+)\}, Landroid/graphics/Gainmap;-><init>\(Landroid/graphics/Gainmap;Landroid/graphics/Bitmap;\)V"),
      r"invoke-static {\2, \3}, " + AC + r"->newGainmap(Landroid/graphics/Gainmap;Landroid/graphics/Bitmap;)Landroid/graphics/Gainmap;\n    move-result-object \1")]
KEYS = ("Ljava/util/List;->", "Ljava/util/ArrayList;->", "CopyOnWriteArrayList;->", "HashMap;->newHashMap", "Math;->clamp", "Math;->ceilDiv",
        "CharSequence;->isEmpty", "getFontMetricsForLocale", "getLastInsertRowId", "Gainmap;-><init>(Landroid/graphics/Gainmap;")
n = 0
for root, _, fs in os.walk(sys.argv[1]):
    for f in fs:
        p = os.path.join(root, f); s = open(p, encoding="utf-8").read()
        if not any(k in s for k in KEYS): continue
        s2, k1 = R.subn(lambda m: f"invoke-static{m.group(1) or ''} {{{m.group(2)}}}, Lcom/hihonor/port/SeqCompat;->{m.group(3)}(Ljava/util/List;)Ljava/lang/Object;", s)
        s2, k2 = A.subn(lambda m: f"invoke-static{m.group(1) or ''} {{{m.group(2)}}}, Lcom/hihonor/port/SeqCompat;->{m.group(3)}(Ljava/util/List;Ljava/lang/Object;)V", s2)
        k3 = 0
        for rx, rep in X:
            s2, k = rx.subn(rep, s2); k3 += k
        k2 += k3
        if "Api35Compat;->newGainmap" in s2:  # the object allocated for the removed constructor call is no longer needed
            s2 = re.sub(r"new-instance ([vp]\d+), Landroid/graphics/Gainmap;", r"const/16 \1, 0x0", s2)
        if k1 + k2: open(p, "w", encoding="utf-8").write(s2); n += k1 + k2
print("seqfix:", n, "call sites")
