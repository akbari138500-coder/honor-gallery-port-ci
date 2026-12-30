.class public Lcom/hihonor/mcs/media/avfoundation/extractor/AVFoundationExtractor;
.super Ljava/lang/Object;

.method public constructor <init>()V
.locals 2
invoke-direct {p0}, Ljava/lang/Object;-><init>()V
return-void
.end method

.method public getDuration()J
.locals 2
const-wide/16 v0, 0x0
return-wide v0
.end method

.method public getFrameRateTimeBase()D
.locals 2
const-wide/16 v0, 0x0
return-wide v0
.end method

.method public getHeight(I)I
.locals 2
return p1
.end method

.method public getIntraCodedFrameNumber()I
.locals 2
const/4 v0, 0x0
return v0
.end method

.method public getIntraCodedFrameSize()[I
.locals 2
const/4 v0, 0x0
new-array v0, v0, [I
return-object v0
.end method

.method public getLanguage(I)Ljava/lang/String;
.locals 2
const-string v0, ""
return-object v0
.end method

.method public getRotation()F
.locals 2
const/4 v0, 0x0
return v0
.end method

.method public getThumbnail(II)Landroid/graphics/Bitmap;
.locals 2
const/4 v0, 0x0
return-object v0
.end method

.method public getTrackCount()I
.locals 2
const/4 v0, 0x0
return v0
.end method

.method public getTrackMime(I)Ljava/lang/String;
.locals 2
const-string v0, ""
return-object v0
.end method

.method public getTrackType(I)I
.locals 2
return p1
.end method

.method public getVideoDictionaryMetadata(Ljava/lang/String;)Ljava/lang/String;
.locals 2
return-object p1
.end method

.method public getWidth(I)I
.locals 2
return p1
.end method

.method public release()V
.locals 2
return-void
.end method

.method public setDataSource(IJ)V
.locals 2
return-void
.end method

.method public setDataSource(Ljava/lang/String;)V
.locals 2
return-void
.end method

.method public setVideoDictionaryMetadata(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
.locals 2
const/4 v0, 0x0
return v0
.end method

