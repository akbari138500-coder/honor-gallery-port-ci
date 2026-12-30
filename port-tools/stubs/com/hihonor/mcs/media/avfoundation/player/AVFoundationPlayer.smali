.class public Lcom/hihonor/mcs/media/avfoundation/player/AVFoundationPlayer;
.super Ljava/lang/Object;

.method public addExternalSource(Ljava/lang/String;)V
.locals 2
return-void
.end method

.method public clearAndroidSurface(Landroid/view/Surface;)V
.locals 2
return-void
.end method

.method public clearExternalSource()V
.locals 2
return-void
.end method

.method public disableAudio(Z)I
.locals 2
const/4 v0, 0x0
return v0
.end method

.method public disableVideo(Z)I
.locals 2
const/4 v0, 0x0
return v0
.end method

.method public disableVideoScheduler(Z)I
.locals 2
const/4 v0, 0x0
return v0
.end method

.method public enableFrameMode(Z)V
.locals 2
return-void
.end method

.method public enableReversePlay(Z)V
.locals 2
return-void
.end method

.method public getAudioMime(I)Ljava/lang/String;
.locals 2
const-string v0, ""
return-object v0
.end method

.method public getAudioSessionId()I
.locals 2
const/4 v0, 0x0
return v0
.end method

.method public getAudioTrackCount()I
.locals 2
const/4 v0, 0x0
return v0
.end method

.method public getAudioTrackIndex()I
.locals 2
const/4 v0, 0x0
return v0
.end method

.method public getCurrentPicture()Landroid/graphics/Bitmap;
.locals 2
const/4 v0, 0x0
return-object v0
.end method

.method public getCurrentPosition()J
.locals 2
const-wide/16 v0, 0x0
return-wide v0
.end method

.method public getDolbyVisionProfile()I
.locals 2
const/4 v0, 0x0
return v0
.end method

.method public getDownloadProgress()F
.locals 2
const/4 v0, 0x0
return v0
.end method

.method public getDuration()J
.locals 2
const-wide/16 v0, 0x0
return-wide v0
.end method

.method public getFrameRate()I
.locals 2
const/4 v0, 0x0
return v0
.end method

.method public getFrameRatePrecise()F
.locals 2
const/4 v0, 0x0
return v0
.end method

.method public getHDRVivid()I
.locals 2
const/4 v0, 0x0
return v0
.end method

.method public getLanguage(I)Ljava/lang/String;
.locals 2
const-string v0, ""
return-object v0
.end method

.method public getPlaybackSpeed()F
.locals 2
const/4 v0, 0x0
return v0
.end method

.method public getPlayerId()I
.locals 2
const/4 v0, 0x0
return v0
.end method

.method public getRotation()F
.locals 2
const/4 v0, 0x0
return v0
.end method

.method public getSelectTrack(I)I
.locals 2
return p1
.end method

.method public getSelectTrackType(I)I
.locals 2
return p1
.end method

.method public getState()I
.locals 2
const/4 v0, 0x0
return v0
.end method

.method public getThumbnailCount()I
.locals 2
const/4 v0, 0x0
return v0
.end method

.method public getTrackCount()I
.locals 2
const/4 v0, 0x0
return v0
.end method

.method public getTrackId(I)I
.locals 2
return p1
.end method

.method public getVideoHeight()I
.locals 2
const/4 v0, 0x0
return v0
.end method

.method public getVideoMime(I)Ljava/lang/String;
.locals 2
const-string v0, ""
return-object v0
.end method

.method public getVideoWidth()I
.locals 2
const/4 v0, 0x0
return v0
.end method

.method public getVolume()F
.locals 2
const/4 v0, 0x0
return v0
.end method

.method public hasFeature(I)Z
.locals 2
const/4 v0, 0x0
return v0
.end method

.method public initAudioEnhanceAlgo(Ljava/util/Map;)I
.locals 2
const/4 v0, 0x0
return v0
.end method

.method public initAudioEnhanceProcessor(ILjava/util/Map;)I
.locals 2
const/4 v0, 0x0
return v0
.end method

.method public isAudioMuted()Z
.locals 2
const/4 v0, 0x0
return v0
.end method

.method public isBuffering()Z
.locals 2
const/4 v0, 0x0
return v0
.end method

.method public isCurrentMediaItemLive()Z
.locals 2
const/4 v0, 0x0
return v0
.end method

.method public isHdrVideo()Z
.locals 2
const/4 v0, 0x0
return v0
.end method

.method public isLooping()Z
.locals 2
const/4 v0, 0x0
return v0
.end method

.method public isPlaying()Z
.locals 2
const/4 v0, 0x0
return v0
.end method

.method public muteAudio(Z)I
.locals 2
const/4 v0, 0x0
return v0
.end method

.method public pause()V
.locals 2
return-void
.end method

.method public pauseDownload()I
.locals 2
const/4 v0, 0x0
return v0
.end method

.method public prepare()V
.locals 2
return-void
.end method

.method public release()V
.locals 2
return-void
.end method

.method public releaseAsync()V
.locals 2
return-void
.end method

.method public releaseAudioEnhanceAlgo()I
.locals 2
const/4 v0, 0x0
return v0
.end method

.method public releaseAudioEnhanceProcessor()I
.locals 2
const/4 v0, 0x0
return v0
.end method

.method public releaseCodec()V
.locals 2
return-void
.end method

.method public renderNextFrame()J
.locals 2
const-wide/16 v0, 0x0
return-wide v0
.end method

.method public seekTo(JI)V
.locals 2
return-void
.end method

.method public seekWithTransition(JIIJFFIJFFJI)V
.locals 2
return-void
.end method

.method public selectTrack(I)I
.locals 2
return p1
.end method

.method public setAndroidSurface(Landroid/view/Surface;)V
.locals 2
return-void
.end method

.method public setAndroidSurfaceViewWithRet(Landroid/view/SurfaceView;)I
.locals 2
const/4 v0, 0x0
return v0
.end method

.method public setAndroidSurfaceWithRet(Landroid/view/Surface;)I
.locals 2
const/4 v0, 0x0
return v0
.end method

.method public setDataSource(ILjava/lang/Long;)V
.locals 2
return-void
.end method

.method public setDataSource(Landroid/net/Uri;Landroid/content/Context;)V
.locals 2
return-void
.end method

.method public setDataSource(Ljava/lang/String;)V
.locals 2
return-void
.end method

.method public setDataSourceDynamicPhoto(ILjava/lang/Long;Ljava/lang/Long;Ljava/lang/String;)V
.locals 2
return-void
.end method

.method public setDataSourceDynamicPhoto(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/Long;Ljava/lang/Long;)V
.locals 2
return-void
.end method

.method public setDataSourceStream(Ljava/lang/String;Ljava/lang/String;F)V
.locals 2
return-void
.end method

.method public setDataSourceStreamAndHeaders(Ljava/lang/String;Ljava/lang/String;FLjava/util/Map;)V
.locals 2
return-void
.end method

.method public setDecodeMode(I)V
.locals 2
return-void
.end method

.method public setDumpFd(IILjava/lang/String;)V
.locals 2
return-void
.end method

.method public setEndTimestamp(J)Z
.locals 2
const/4 v0, 0x0
return v0
.end method

.method public setFrameRenderMode(I)V
.locals 2
return-void
.end method

.method public setListener(Lcom/hihonor/mcs/media/avfoundation/player/AVFoundationPlayer$AVFoundationPlayerListener;)V
.locals 2
return-void
.end method

.method public setLooping(Z)V
.locals 2
return-void
.end method

.method public setMaskEffect(Ljava/util/Map;)V
.locals 2
return-void
.end method

.method public setMiddleLayerBitmap(Landroid/graphics/Bitmap;IIIII)I
.locals 2
return p6
.end method

.method public setMultiSurface(Ljava/util/List;Landroid/view/Surface;)I
.locals 2
const/4 v0, 0x0
return v0
.end method

.method public setOnThumbnailListener(Lcom/hihonor/mcs/media/avfoundation/player/AVFoundationPlayer$OnRetrieverThumbnailListener;)V
.locals 2
return-void
.end method

.method public setPlayDirection(Z)I
.locals 2
const/4 v0, 0x0
return v0
.end method

.method public setPlaybackSpeed(F)V
.locals 2
return-void
.end method

.method public setPreCacheCapacity(F)V
.locals 2
return-void
.end method

.method public setRenderMode(I)I
.locals 2
return p1
.end method

.method public setTemplateSourceFromJson(Ljava/lang/String;Z)V
.locals 2
return-void
.end method

.method public setThumbnailParameter(IIII)I
.locals 2
return p4
.end method

.method public setTimeRange(JJ)Z
.locals 2
const/4 v0, 0x0
return v0
.end method

.method public setViewPosition(FFIJ[FJ)V
.locals 2
return-void
.end method

.method public setVolume(F)V
.locals 2
return-void
.end method

.method public start()V
.locals 2
return-void
.end method

.method public startDownload(F)I
.locals 2
const/4 v0, 0x0
return v0
.end method

.method public startRetrieve(III)I
.locals 2
return p3
.end method

.method public stop()V
.locals 2
return-void
.end method

.method public stopRetrieve()I
.locals 2
const/4 v0, 0x0
return v0
.end method

.method public constructor <init>()V
.locals 2
invoke-direct {p0}, Ljava/lang/Object;-><init>()V
return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
.locals 2
invoke-direct {p0}, Ljava/lang/Object;-><init>()V
return-void
.end method

.method public static getDefaultThumbnailCount(J)I
.locals 2
const/4 v0, 0x0
return v0
.end method

.method public static hasNetworkCache(Ljava/lang/String;Ljava/lang/String;)Z
.locals 2
const/4 v0, 0x0
return v0
.end method

.method public static initFileCache(Ljava/lang/String;J)Z
.locals 2
const/4 v0, 0x0
return v0
.end method

.method public static isSupportFeature(I)Z
.locals 2
const/4 v0, 0x0
return v0
.end method

