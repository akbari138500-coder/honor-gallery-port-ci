.class public Lcom/hihonor/android/libcore/io/ExternalStorageFile;
.super Ljava/io/File;

.field public static separator:Ljava/lang/String;
.field public static separatorChar:C
.method public constructor <init>(Ljava/io/File;Ljava/lang/String;)V
.locals 2
invoke-direct {p0, p1, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
.locals 2
invoke-direct {p0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V
return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
.locals 2
invoke-direct {p0, p1, p2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V
return-void
.end method

.method public getInternalFile()Ljava/io/File;
.locals 2
const/4 v0, 0x0
return-object v0
.end method


.method static constructor <clinit>()V
.locals 1
const-string v0, "/"
sput-object v0, Lcom/hihonor/android/libcore/io/ExternalStorageFile;->separator:Ljava/lang/String;
const/16 v0, 0x2f
sput-char v0, Lcom/hihonor/android/libcore/io/ExternalStorageFile;->separatorChar:C
return-void
.end method
