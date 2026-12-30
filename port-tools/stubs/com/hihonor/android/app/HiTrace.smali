.class public Lcom/hihonor/android/app/HiTrace;
.super Ljava/lang/Object;

.method public static setId(Lcom/hihonor/android/app/HiTraceId;)V
.locals 2
return-void
.end method

.method public static begin(Ljava/lang/String;I)Lcom/hihonor/android/app/HiTraceId;
.locals 2
new-instance v0, Lcom/hihonor/android/app/HiTraceId;
invoke-direct {v0}, Lcom/hihonor/android/app/HiTraceId;-><init>()V
return-object v0
.end method

.method public static end(Lcom/hihonor/android/app/HiTraceId;)V
.locals 2
return-void
.end method

.method public constructor <init>()V
.locals 2
invoke-direct {p0}, Ljava/lang/Object;-><init>()V
return-void
.end method

