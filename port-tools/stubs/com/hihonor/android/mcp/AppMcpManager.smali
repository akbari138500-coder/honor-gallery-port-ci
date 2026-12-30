.class public Lcom/hihonor/android/mcp/AppMcpManager;
.super Ljava/lang/Object;

.method public static executeMcpTool(Landroid/content/Context;Lcom/hihonor/android/mcp/ExecuteMcpRequest;Lcom/hihonor/android/mcp/ExecuteMcpCallback;Landroid/os/Handler;)V
.locals 2
return-void
.end method

.method public static executeMcpTool(Landroid/content/Context;Lcom/hihonor/android/mcp/ExecuteMcpRequest;Ljava/util/concurrent/Executor;Lcom/hihonor/android/mcp/ExecuteMcpCallback;)V
.locals 2
return-void
.end method

.method public static getMcpVersion()I
.locals 2
const/4 v0, 0x0
return v0
.end method

.method public static queryAllMcpTools()Ljava/util/List;
.locals 2
new-instance v0, Ljava/util/ArrayList;
invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
return-object v0
.end method

.method public static queryEnabledMcpTools()Ljava/util/List;
.locals 2
new-instance v0, Ljava/util/ArrayList;
invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
return-object v0
.end method

.method public static queryMcpTool(Ljava/lang/String;Ljava/lang/String;)Lcom/hihonor/android/mcp/McpToolInfo;
.locals 2
new-instance v0, Lcom/hihonor/android/mcp/McpToolInfo;
invoke-direct {v0}, Lcom/hihonor/android/mcp/McpToolInfo;-><init>()V
return-object v0
.end method

.method public static queryMcpToolStatus(Ljava/lang/String;Ljava/lang/String;)I
.locals 2
const/4 v0, 0x0
return v0
.end method

.method public static queryMcpToolStatusAsUser(Ljava/lang/String;Ljava/lang/String;I)I
.locals 2
return p2
.end method

.method public static queryMcpTools(Lcom/hihonor/android/mcp/McpIntent;)Ljava/util/List;
.locals 2
new-instance v0, Ljava/util/ArrayList;
invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
return-object v0
.end method

.method public static queryMcpTools(Ljava/lang/String;)Ljava/util/List;
.locals 2
new-instance v0, Ljava/util/ArrayList;
invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
return-object v0
.end method

.method public static setMcpToolStatus(Lcom/hihonor/android/mcp/McpIntent;I)Z
.locals 2
const/4 v0, 0x0
return v0
.end method

.method public static setMcpToolStatus(Ljava/lang/String;I)Z
.locals 2
const/4 v0, 0x0
return v0
.end method

.method public static setMcpToolStatus(Ljava/lang/String;Ljava/lang/String;I)Z
.locals 2
const/4 v0, 0x0
return v0
.end method

.method public static getMagicSdkVersion()I
.locals 2
const/4 v0, 0x0
return v0
.end method

.method public constructor <init>()V
.locals 2
invoke-direct {p0}, Ljava/lang/Object;-><init>()V
return-void
.end method

