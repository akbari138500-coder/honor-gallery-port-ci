.class public Lcom/hihonor/android/os/storage/StorageManagerEx;
.super Ljava/lang/Object;

.method public static getFlagRealState()I
.locals 2
const/4 v0, 0x0
return v0
.end method

.method public static getVolumeList(II)[Landroid/os/storage/StorageVolume;
.locals 2
const/4 v0, 0x0
new-array v0, v0, [Landroid/os/storage/StorageVolume;
return-object v0
.end method

.method public static getVolumeList(Landroid/os/storage/StorageManager;)[Landroid/os/storage/StorageVolume;
.locals 2
const/4 v0, 0x0
new-array v0, v0, [Landroid/os/storage/StorageVolume;
return-object v0
.end method

.method public static findVolumeByUuid(Landroid/os/storage/StorageManager;Ljava/lang/String;)Lcom/hihonor/android/os/storage/VolumeInfoEx;
.locals 2
new-instance v0, Lcom/hihonor/android/os/storage/VolumeInfoEx;
invoke-direct {v0}, Lcom/hihonor/android/os/storage/VolumeInfoEx;-><init>()V
return-object v0
.end method

.method public constructor <init>()V
.locals 2
invoke-direct {p0}, Ljava/lang/Object;-><init>()V
return-void
.end method

