.class public Lcom/hihonor/android/app/ActivityManagerEx;
.super Ljava/lang/Object;

.method public static setLaunchWindowingMode(Landroid/app/ActivityOptions;ILandroid/content/Context;)V
.locals 2
return-void
.end method

.method public static getCurrentUser()I
.locals 2
const/4 v0, 0x0
return v0
.end method

.method public static registerSystemStatusObserver(Lcom/hihonor/android/app/HnSystemStatusObserver;)Z
.locals 2
const/4 v0, 0x0
return v0
.end method

.method public static unregisterSystemStatusObserver(Lcom/hihonor/android/app/HnSystemStatusObserver;)Z
.locals 2
const/4 v0, 0x0
return v0
.end method

.method public static registerHwActivityNotifier(Lcom/hihonor/android/app/IHwActivityNotifierEx;Ljava/lang/String;)V
.locals 2
return-void
.end method

.method public static unregisterHwActivityNotifier(Lcom/hihonor/android/app/IHwActivityNotifierEx;)V
.locals 2
return-void
.end method

.method public static checkComponentPermission(Ljava/lang/String;IIZ)I
.locals 2
const/4 v0, 0x0
return v0
.end method

.method public static getSplitScreenInfo()Landroid/os/Bundle;
.locals 2
new-instance v0, Landroid/os/Bundle;
invoke-direct {v0}, Landroid/os/Bundle;-><init>()V
return-object v0
.end method

.method public static isFreeFormVisible()Z
.locals 2
const/4 v0, 0x0
return v0
.end method

.method public static getActivityWindowMode(Landroid/app/Activity;)I
.locals 2
const/4 v0, 0x0
return v0
.end method

.method public static getSplitScreenPosition(I)I
.locals 2
return p0
.end method

.method public constructor <init>()V
.locals 2
invoke-direct {p0}, Ljava/lang/Object;-><init>()V
return-void
.end method

