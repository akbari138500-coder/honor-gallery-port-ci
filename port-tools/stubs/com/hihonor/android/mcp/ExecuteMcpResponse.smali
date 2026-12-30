.class public Lcom/hihonor/android/mcp/ExecuteMcpResponse;
.super Ljava/lang/Object;

.method public getData()Lcom/hihonor/android/mcp/ExecuteMcpData;
.locals 2
new-instance v0, Lcom/hihonor/android/mcp/ExecuteMcpData;
invoke-direct {v0}, Lcom/hihonor/android/mcp/ExecuteMcpData;-><init>()V
return-object v0
.end method

.method public getSessionId()Ljava/lang/String;
.locals 2
const-string v0, ""
return-object v0
.end method

.method public getExtras()Landroid/os/Bundle;
.locals 2
new-instance v0, Landroid/os/Bundle;
invoke-direct {v0}, Landroid/os/Bundle;-><init>()V
return-object v0
.end method

.method public constructor <init>()V
.locals 2
invoke-direct {p0}, Ljava/lang/Object;-><init>()V
return-void
.end method

