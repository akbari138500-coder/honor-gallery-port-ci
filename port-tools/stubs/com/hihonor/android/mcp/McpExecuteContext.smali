.class public Lcom/hihonor/android/mcp/McpExecuteContext;
.super Ljava/lang/Object;

.method public getCallingPackage()Ljava/lang/String;
.locals 2
const-string v0, ""
return-object v0
.end method

.method public getCallingUserId()I
.locals 2
const/4 v0, 0x0
return v0
.end method

.method public getRequest()Lcom/hihonor/android/mcp/ExecuteMcpRequest;
.locals 2
new-instance v0, Lcom/hihonor/android/mcp/ExecuteMcpRequest;
invoke-direct {v0}, Lcom/hihonor/android/mcp/ExecuteMcpRequest;-><init>()V
return-object v0
.end method

.method public getRequestTime()J
.locals 2
const-wide/16 v0, 0x0
return-wide v0
.end method

.method public getSessionId()Ljava/lang/String;
.locals 2
const-string v0, ""
return-object v0
.end method

.method public onError(ILjava/lang/String;)V
.locals 2
return-void
.end method

.method public onError(Lcom/hihonor/android/mcp/McpException;)V
.locals 2
return-void
.end method

.method public onError(Ljava/lang/String;)V
.locals 2
return-void
.end method

.method public onSuccess(Lcom/hihonor/android/mcp/ExecuteMcpData;)V
.locals 2
return-void
.end method

.method public constructor <init>()V
.locals 2
invoke-direct {p0}, Ljava/lang/Object;-><init>()V
return-void
.end method

