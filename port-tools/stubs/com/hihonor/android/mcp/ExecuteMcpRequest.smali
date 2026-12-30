.class public Lcom/hihonor/android/mcp/ExecuteMcpRequest;
.super Ljava/lang/Object;

.method public getPackageName()Ljava/lang/String;
.locals 2
const-string v0, ""
return-object v0
.end method

.method public getToolName()Ljava/lang/String;
.locals 2
const-string v0, ""
return-object v0
.end method

.method public getSessionId()Ljava/lang/String;
.locals 2
const-string v0, ""
return-object v0
.end method

.method public getExecuteMaxTime()I
.locals 2
const/4 v0, 0x0
return v0
.end method

.method public getParameters()Landroid/os/Bundle;
.locals 2
new-instance v0, Landroid/os/Bundle;
invoke-direct {v0}, Landroid/os/Bundle;-><init>()V
return-object v0
.end method

.method public getExtras()Landroid/os/Bundle;
.locals 2
new-instance v0, Landroid/os/Bundle;
invoke-direct {v0}, Landroid/os/Bundle;-><init>()V
return-object v0
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
.locals 2
invoke-direct {p0}, Ljava/lang/Object;-><init>()V
return-void
.end method

.method public setSessionId(Ljava/lang/String;)V
.locals 2
return-void
.end method

.method public setExecuteMaxTime(I)V
.locals 2
return-void
.end method

.method public setParameters(Landroid/os/Bundle;)V
.locals 2
return-void
.end method

.method public setExtras(Landroid/os/Bundle;)V
.locals 2
return-void
.end method

.method public constructor <init>()V
.locals 2
invoke-direct {p0}, Ljava/lang/Object;-><init>()V
return-void
.end method

