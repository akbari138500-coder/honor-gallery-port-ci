.class public Lcom/hihonor/android/app/HiViewEx;
.super Ljava/lang/Object;

.method public static report(Lcom/hihonor/android/app/HiViewEx$Reportable;)V
.locals 2
return-void
.end method

.method public static report(Lcom/hihonor/android/app/HiEventEx;)V
.locals 2
return-void
.end method

.method public static byJson(ILjava/lang/String;)Lcom/hihonor/android/app/HiEventEx;
.locals 2
new-instance v0, Lcom/hihonor/android/app/HiEventEx;
invoke-direct {v0}, Lcom/hihonor/android/app/HiEventEx;-><init>()V
return-object v0
.end method

.method public constructor <init>()V
.locals 2
invoke-direct {p0}, Ljava/lang/Object;-><init>()V
return-void
.end method

