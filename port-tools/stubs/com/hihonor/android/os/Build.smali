.class public Lcom/hihonor/android/os/Build;
.super Ljava/lang/Object;

.field public static MAGIC_VERSION:Ljava/lang/String;
.field public static DISPLAY:Ljava/lang/String;
.method public static getUDID()Ljava/lang/String;
.locals 2
const-string v0, ""
return-object v0
.end method

.method public constructor <init>()V
.locals 2
invoke-direct {p0}, Ljava/lang/Object;-><init>()V
return-void
.end method


.method static constructor <clinit>()V
.locals 1
const-string v0, ""
sput-object v0, Lcom/hihonor/android/os/Build;->MAGIC_VERSION:Ljava/lang/String;
sget-object v0, Landroid/os/Build;->DISPLAY:Ljava/lang/String;
sput-object v0, Lcom/hihonor/android/os/Build;->DISPLAY:Ljava/lang/String;
return-void
.end method
