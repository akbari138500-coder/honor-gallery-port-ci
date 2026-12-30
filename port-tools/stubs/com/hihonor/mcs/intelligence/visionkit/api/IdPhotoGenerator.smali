.class public Lcom/hihonor/mcs/intelligence/visionkit/api/IdPhotoGenerator;
.super Ljava/lang/Object;

.method public generateIdPhoto(Lcom/hihonor/mcs/intelligence/visionkit/data/idphoto/IdPhotoParam;Ljava/util/Map;)Lcom/hihonor/mcs/intelligence/visionkit/data/VisionResult;
.locals 2
const/4 v0, 0x0
return-object v0
.end method

.method public isCanGenIdphoto(Landroid/graphics/Bitmap;Ljava/util/Map;)Lcom/hihonor/mcs/intelligence/visionkit/data/VisionResult;
.locals 2
const/4 v0, 0x0
return-object v0
.end method

.method public segmentIdPhoto(Lcom/hihonor/mcs/intelligence/visionkit/data/idphoto/IdPhotoParam;Ljava/util/Map;)Lcom/hihonor/mcs/intelligence/visionkit/data/VisionResult;
.locals 2
const/4 v0, 0x0
return-object v0
.end method

.method public static getClient(Landroid/content/Context;Lcom/hihonor/mcs/intelligence/visionkit/data/idphoto/CallerMsg;)Lcom/hihonor/mcs/intelligence/visionkit/api/IdPhotoGenerator;
.locals 2
new-instance v0, Lcom/hihonor/mcs/intelligence/visionkit/api/IdPhotoGenerator;
invoke-direct {v0}, Lcom/hihonor/mcs/intelligence/visionkit/api/IdPhotoGenerator;-><init>()V
return-object v0
.end method

.method public open()I
.locals 2
const/4 v0, 0x0
return v0
.end method

.method public change(Lcom/hihonor/mcs/intelligence/visionkit/data/idphoto/IdPhotoParam;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)Lcom/hihonor/mcs/intelligence/visionkit/data/VisionResult;
.locals 2
const/4 v0, 0x0
return-object v0
.end method

.method public close()V
.locals 2
return-void
.end method

.method public constructor <init>()V
.locals 2
invoke-direct {p0}, Ljava/lang/Object;-><init>()V
return-void
.end method

