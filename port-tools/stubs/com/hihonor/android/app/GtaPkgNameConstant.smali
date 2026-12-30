.class public Lcom/hihonor/android/app/GtaPkgNameConstant;
.super Ljava/lang/Object;

.field public static GTA_PRODUCT_VENDOR_LOWER:Ljava/lang/String;
.field public static GTA_PACKAGE_NAME_SCANNER:Ljava/lang/String;
.field public static GTA_PACKAGE_NAME_MOVIE:Ljava/lang/String;
.field public static GTA_PACKAGE_NAME_MUSIC:Ljava/lang/String;
.method public constructor <init>()V
.locals 2
invoke-direct {p0}, Ljava/lang/Object;-><init>()V
return-void
.end method


.method static constructor <clinit>()V
.locals 1
const-string v0, "hihonor"
sput-object v0, Lcom/hihonor/android/app/GtaPkgNameConstant;->GTA_PRODUCT_VENDOR_LOWER:Ljava/lang/String;
const-string v0, "com.hihonor.scanner"
sput-object v0, Lcom/hihonor/android/app/GtaPkgNameConstant;->GTA_PACKAGE_NAME_SCANNER:Ljava/lang/String;
const-string v0, "com.hihonor.himovie"
sput-object v0, Lcom/hihonor/android/app/GtaPkgNameConstant;->GTA_PACKAGE_NAME_MOVIE:Ljava/lang/String;
const-string v0, "com.hihonor.music"
sput-object v0, Lcom/hihonor/android/app/GtaPkgNameConstant;->GTA_PACKAGE_NAME_MUSIC:Ljava/lang/String;
return-void
.end method
