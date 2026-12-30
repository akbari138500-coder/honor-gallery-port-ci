.class public Lcom/hihonor/android/kvdb/KvDatabase;
.super Ljava/lang/Object;

.method public constructor <init>(Ljava/lang/String;Ljava/lang/Class;)V
.locals 2
invoke-direct {p0}, Ljava/lang/Object;-><init>()V
return-void
.end method

.method public close()V
.locals 2
return-void
.end method

.method public getKeyNum()I
.locals 2
const/4 v0, 0x0
return v0
.end method

.method public getKeys()Ljava/util/Set;
.locals 2
new-instance v0, Ljava/util/HashSet;
invoke-direct {v0}, Ljava/util/HashSet;-><init>()V
return-object v0
.end method

.method public put(Ljava/lang/Object;Lcom/hihonor/android/kvdb/KvData;)V
.locals 2
return-void
.end method

.method public remove(Ljava/lang/Object;)V
.locals 2
return-void
.end method

.method public open()V
.locals 2
return-void
.end method

.method public get(Ljava/lang/Object;)Lcom/hihonor/android/kvdb/KvData;
.locals 2
new-instance v0, Lcom/hihonor/android/kvdb/KvData;
invoke-direct {v0}, Lcom/hihonor/android/kvdb/KvData;-><init>()V
return-object v0
.end method

.method public hasKey(Ljava/lang/Object;)Z
.locals 2
const/4 v0, 0x0
return v0
.end method

.method public constructor <init>()V
.locals 2
invoke-direct {p0}, Ljava/lang/Object;-><init>()V
return-void
.end method

