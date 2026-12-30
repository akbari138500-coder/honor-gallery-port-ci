.class public Lcom/hihonor/android/widget/card/HnCardDrawable;
.super Landroid/graphics/drawable/InsetDrawable;
.source "HnCardDrawable.java"


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 5
    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Landroid/graphics/drawable/InsetDrawable;-><init>(Landroid/graphics/drawable/Drawable;I)V

    return-void
.end method


# virtual methods
.method public inflate(Landroid/content/res/Resources;Lorg/xmlpull/v1/XmlPullParser;Landroid/util/AttributeSet;Landroid/content/res/Resources$Theme;)V
    .registers 8

    .line 7
    const/4 p2, 0x0

    move v0, p2

    :goto_2
    invoke-interface {p3}, Landroid/util/AttributeSet;->getAttributeCount()I

    move-result v1

    if-ge v0, v1, :cond_26

    .line 8
    const-string v1, "hnBackground"

    invoke-interface {p3, v0}, Landroid/util/AttributeSet;->getAttributeName(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_23

    .line 9
    invoke-interface {p3, v0, p2}, Landroid/util/AttributeSet;->getAttributeResourceValue(II)I

    move-result v1

    .line 10
    if-eqz v1, :cond_23

    :try_start_1a
    invoke-virtual {p1, v1, p4}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/hihonor/android/widget/card/HnCardDrawable;->setDrawable(Landroid/graphics/drawable/Drawable;)V
    :try_end_21
    .catch Ljava/lang/RuntimeException; {:try_start_1a .. :try_end_21} :catch_22

    goto :goto_23

    :catch_22
    move-exception v1

    .line 7
    :cond_23
    :goto_23
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 12
    :cond_26
    invoke-virtual {p0}, Lcom/hihonor/android/widget/card/HnCardDrawable;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    if-nez p1, :cond_34

    new-instance p1, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {p1, p2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p0, p1}, Lcom/hihonor/android/widget/card/HnCardDrawable;->setDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 13
    :cond_34
    return-void
.end method
