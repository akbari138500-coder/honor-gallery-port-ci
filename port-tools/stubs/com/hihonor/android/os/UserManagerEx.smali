.class public Lcom/hihonor/android/os/UserManagerEx;
.super Ljava/lang/Object;

.method public static getProfiles(Landroid/os/UserManager;I)Ljava/util/List;
.locals 2
new-instance v0, Ljava/util/ArrayList;
invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
return-object v0
.end method

.method public static getUserInfoEx(Landroid/os/UserManager;I)Lcom/hihonor/android/content/pm/UserInfoEx;
.locals 2
new-instance v0, Lcom/hihonor/android/content/pm/UserInfoEx;
invoke-direct {v0}, Lcom/hihonor/android/content/pm/UserInfoEx;-><init>()V
return-object v0
.end method

.method public static isAdminUser(Landroid/os/UserManager;)Z
.locals 2
const/4 v0, 0x0
return v0
.end method

.method public constructor <init>()V
.locals 2
invoke-direct {p0}, Ljava/lang/Object;-><init>()V
return-void
.end method

