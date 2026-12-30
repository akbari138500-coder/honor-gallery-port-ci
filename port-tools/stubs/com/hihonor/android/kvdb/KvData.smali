.class public Lcom/hihonor/android/kvdb/KvData;
.super Ljava/lang/Object;

.method public static fromBytes([B)Lcom/hihonor/android/kvdb/KvData;
.locals 2
new-instance v0, Lcom/hihonor/android/kvdb/KvData;
invoke-direct {v0}, Lcom/hihonor/android/kvdb/KvData;-><init>()V
return-object v0
.end method

.method public toBytes()[B
.locals 2
const/4 v0, 0x0
new-array v0, v0, [B
return-object v0
.end method

.method public constructor <init>()V
.locals 2
invoke-direct {p0}, Ljava/lang/Object;-><init>()V
return-void
.end method

