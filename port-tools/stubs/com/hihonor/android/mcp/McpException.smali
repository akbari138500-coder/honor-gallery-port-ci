.class public Lcom/hihonor/android/mcp/McpException;
.super Ljava/lang/Exception;

.method public getErrorCode()I
.locals 2
const/4 v0, 0x0
return v0
.end method

.method public getErrorMessage()Ljava/lang/String;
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

.method public getSessionId()Ljava/lang/String;
.locals 2
const-string v0, ""
return-object v0
.end method

.method public constructor <init>(ILjava/lang/String;Landroid/os/Bundle;)V
.locals 2
invoke-direct {p0}, Ljava/lang/Exception;-><init>()V
return-void
.end method

.method public setSessionId(Ljava/lang/String;)V
.locals 2
return-void
.end method

.method public constructor <init>()V
.locals 2
invoke-direct {p0}, Ljava/lang/Exception;-><init>()V
return-void
.end method

