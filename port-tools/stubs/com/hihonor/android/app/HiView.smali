.class public Lcom/hihonor/android/app/HiView;
.super Ljava/lang/Object;

.method public static byJson(ILjava/lang/String;)Lcom/hihonor/android/app/HiEvent;
.locals 2
new-instance v0, Lcom/hihonor/android/app/HiEvent;
invoke-direct {v0}, Lcom/hihonor/android/app/HiEvent;-><init>()V
return-object v0
.end method

.method public static report(Lcom/hihonor/android/app/HiEvent;)V
.locals 2
return-void
.end method

.method public static byContent(ILandroid/content/Context;Ljava/lang/String;)Lcom/hihonor/android/app/HiEvent;
.locals 2
new-instance v0, Lcom/hihonor/android/app/HiEvent;
invoke-direct {v0}, Lcom/hihonor/android/app/HiEvent;-><init>()V
return-object v0
.end method

.method public static byJson(ILorg/json/JSONObject;)Lcom/hihonor/android/app/HiEvent;
.locals 2
new-instance v0, Lcom/hihonor/android/app/HiEvent;
invoke-direct {v0}, Lcom/hihonor/android/app/HiEvent;-><init>()V
return-object v0
.end method

.method public constructor <init>()V
.locals 2
invoke-direct {p0}, Ljava/lang/Object;-><init>()V
return-void
.end method

