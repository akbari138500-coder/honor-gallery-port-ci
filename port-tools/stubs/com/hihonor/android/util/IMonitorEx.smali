.class public Lcom/hihonor/android/util/IMonitorEx;
.super Ljava/lang/Object;

.method public static closeEventStream(Lcom/hihonor/android/util/IMonitorEx$EventStreamEx;)V
.locals 2
return-void
.end method

.method public static openEventStream(I)Lcom/hihonor/android/util/IMonitorEx$EventStreamEx;
.locals 2
new-instance v0, Lcom/hihonor/android/util/IMonitorEx$EventStreamEx;
invoke-direct {v0}, Lcom/hihonor/android/util/IMonitorEx$EventStreamEx;-><init>()V
return-object v0
.end method

.method public static sendEvent(Lcom/hihonor/android/util/IMonitorEx$EventStreamEx;)Z
.locals 2
const/4 v0, 0x0
return v0
.end method

.method public constructor <init>()V
.locals 2
invoke-direct {p0}, Ljava/lang/Object;-><init>()V
return-void
.end method

