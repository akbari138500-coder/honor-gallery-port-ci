.class public Lcom/hihonor/android/cameramedium/CameraMediumManager;
.super Ljava/lang/Object;

.method public static getInstance()Lcom/hihonor/android/cameramedium/CameraMediumManager;
.locals 2
new-instance v0, Lcom/hihonor/android/cameramedium/CameraMediumManager;
invoke-direct {v0}, Lcom/hihonor/android/cameramedium/CameraMediumManager;-><init>()V
return-object v0
.end method

.method public getImageTaskMaxTimeout()I
.locals 2
const/4 v0, 0x0
return v0
.end method

.method public scheduleImageTasks(Ljava/util/List;Lcom/hihonor/android/cameramedium/enums/ImageTaskType;)V
.locals 2
return-void
.end method

.method public cancelImageTasks(Ljava/util/List;)Lcom/hihonor/android/cameramedium/CameraMediumManager$CancelResult;
.locals 2
new-instance v0, Lcom/hihonor/android/cameramedium/CameraMediumManager$CancelResult;
invoke-direct {v0}, Lcom/hihonor/android/cameramedium/CameraMediumManager$CancelResult;-><init>()V
return-object v0
.end method

.method public constructor <init>()V
.locals 2
invoke-direct {p0}, Ljava/lang/Object;-><init>()V
return-void
.end method

