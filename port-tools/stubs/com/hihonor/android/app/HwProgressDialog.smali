.class public Lcom/hihonor/android/app/HwProgressDialog;
.super Landroid/app/ProgressDialog;
# Real Dialog subclass: app calls Dialog methods on it (VerifyError when it extended Object).

.method public constructor <init>(Landroid/content/Context;)V
.locals 0
invoke-direct {p0, p1}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V
return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
.locals 0
invoke-direct {p0, p1, p2}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;I)V
return-void
.end method

.method public static show(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZZ)Lcom/hihonor/android/app/HwProgressDialog;
.locals 1
new-instance v0, Lcom/hihonor/android/app/HwProgressDialog;
invoke-direct {v0, p0}, Lcom/hihonor/android/app/HwProgressDialog;-><init>(Landroid/content/Context;)V
invoke-virtual {v0, p1}, Landroid/app/ProgressDialog;->setTitle(Ljava/lang/CharSequence;)V
invoke-virtual {v0, p2}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V
invoke-virtual {v0, p3}, Landroid/app/ProgressDialog;->setIndeterminate(Z)V
invoke-virtual {v0, p4}, Landroid/app/ProgressDialog;->setCancelable(Z)V
invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V
return-object v0
.end method
