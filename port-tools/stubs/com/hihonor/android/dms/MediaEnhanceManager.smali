.class public Lcom/hihonor/android/dms/MediaEnhanceManager;
.super Ljava/lang/Object;

.method public static getInstance()Lcom/hihonor/android/dms/MediaEnhanceManager;
.locals 2
new-instance v0, Lcom/hihonor/android/dms/MediaEnhanceManager;
invoke-direct {v0}, Lcom/hihonor/android/dms/MediaEnhanceManager;-><init>()V
return-object v0
.end method

.method public getVersion()Ljava/lang/String;
.locals 2
const-string v0, ""
return-object v0
.end method

.method public enhanceMedia(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)I
.locals 2
const/4 v0, 0x0
return v0
.end method

.method public registerListener(Lcom/hihonor/android/dms/MediaEnhanceListener;)Ljava/lang/String;
.locals 2
const-string v0, ""
return-object v0
.end method

.method public unregisterListener(Ljava/lang/String;Lcom/hihonor/android/dms/MediaEnhanceListener;)V
.locals 2
return-void
.end method

.method public constructor <init>()V
.locals 2
invoke-direct {p0}, Ljava/lang/Object;-><init>()V
return-void
.end method

