#!/usr/bin/env python3
"""excfix.py <stubs_dir> : stub exception classes must extend Throwable, or methods that catch them fail verification
(VerifyError in SafeKVDatabase.get: 'unexpected non-throwable class KvException')."""
import os, sys
EX = {"com/hihonor/android/efs/EfsException": "Ljava/lang/Exception;", "com/hihonor/android/kvdb/KvException": "Ljava/lang/Exception;",
      "com/hihonor/android/mcp/McpException": "Ljava/lang/Exception;", "com/hihonor/android/redb/SQLiteException": "Ljava/lang/RuntimeException;",
      "com/hihonor/android/util/NoExtAPIException": "Ljava/lang/RuntimeException;"}
for c, sup in EX.items():
    p = os.path.join(sys.argv[1], c + ".smali"); s = open(p).read()
    if ".super Ljava/lang/Object;" not in s: continue
    s = s.replace(".super Ljava/lang/Object;", f".super {sup}").replace("Ljava/lang/Object;-><init>()V", f"{sup}-><init>()V")
    open(p, "w").write(s); print("excfix", c, sup)
