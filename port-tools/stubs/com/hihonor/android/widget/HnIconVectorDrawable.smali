.class public Lcom/hihonor/android/widget/HnIconVectorDrawable;
.super Landroid/graphics/drawable/VectorDrawable;
.source "HnIconVectorDrawable.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 8
    invoke-direct {p0}, Landroid/graphics/drawable/VectorDrawable;-><init>()V

    return-void
.end method


# virtual methods
.method public inflate(Landroid/content/res/Resources;Lorg/xmlpull/v1/XmlPullParser;Landroid/util/AttributeSet;Landroid/content/res/Resources$Theme;)V
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 11
    nop

    .line 12
    const/4 v0, 0x0

    const/4 v1, 0x0

    move v2, v0

    move v3, v2

    move v5, v3

    move v6, v5

    move-object v4, v1

    :goto_8
    invoke-interface {p3}, Landroid/util/AttributeSet;->getAttributeCount()I

    move-result v7

    const/4 v8, 0x1

    if-ge v2, v7, :cond_48

    .line 13
    invoke-interface {p3, v2}, Landroid/util/AttributeSet;->getAttributeName(I)Ljava/lang/String;

    move-result-object v7

    .line 14
    const-string v9, "iconSrc"

    invoke-virtual {v9, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_20

    invoke-interface {p3, v2, v0}, Landroid/util/AttributeSet;->getAttributeResourceValue(II)I

    move-result v3

    goto :goto_45

    .line 15
    :cond_20
    const-string v9, "tint"

    invoke-virtual {v9, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_39

    invoke-interface {p3, v2}, Landroid/util/AttributeSet;->getAttributeNameResource(I)I

    move-result v9

    ushr-int/lit8 v9, v9, 0x18

    if-eq v9, v8, :cond_39

    invoke-interface {p3, v2}, Landroid/util/AttributeSet;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {p3, v2, v0}, Landroid/util/AttributeSet;->getAttributeResourceValue(II)I

    move-result v5

    goto :goto_45

    .line 16
    :cond_39
    const-string v8, "autoMirrored"

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_45

    invoke-interface {p3, v2, v0}, Landroid/util/AttributeSet;->getAttributeBooleanValue(IZ)Z

    move-result v6

    .line 12
    :cond_45
    :goto_45
    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    .line 18
    :cond_48
    if-nez v3, :cond_4e

    invoke-super {p0, p1, p2, p3, p4}, Landroid/graphics/drawable/VectorDrawable;->inflate(Landroid/content/res/Resources;Lorg/xmlpull/v1/XmlPullParser;Landroid/util/AttributeSet;Landroid/content/res/Resources$Theme;)V

    return-void

    .line 19
    :cond_4e
    invoke-virtual {p1, v3}, Landroid/content/res/Resources;->getXml(I)Landroid/content/res/XmlResourceParser;

    move-result-object p2

    .line 21
    :goto_52
    :try_start_52
    invoke-interface {p2}, Landroid/content/res/XmlResourceParser;->next()I

    move-result p3

    const/4 v0, 0x2

    if-eq p3, v0, :cond_5c

    if-eq p3, v8, :cond_5c

    goto :goto_52

    .line 22
    :cond_5c
    invoke-static {p2}, Landroid/util/Xml;->asAttributeSet(Lorg/xmlpull/v1/XmlPullParser;)Landroid/util/AttributeSet;

    move-result-object p3

    invoke-super {p0, p1, p2, p3, p4}, Landroid/graphics/drawable/VectorDrawable;->inflate(Landroid/content/res/Resources;Lorg/xmlpull/v1/XmlPullParser;Landroid/util/AttributeSet;Landroid/content/res/Resources$Theme;)V
    :try_end_63
    .catchall {:try_start_52 .. :try_end_63} :catchall_c8

    .line 23
    invoke-interface {p2}, Landroid/content/res/XmlResourceParser;->close()V

    .line 25
    nop

    .line 26
    if-eqz v4, :cond_a3

    :try_start_69
    const-string p2, "?"

    invoke-virtual {v4, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_a3

    if-eqz p4, :cond_a3

    .line 27
    new-instance p2, Landroid/util/TypedValue;

    invoke-direct {p2}, Landroid/util/TypedValue;-><init>()V

    .line 28
    invoke-virtual {v4, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p3

    invoke-static {p3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p3

    invoke-virtual {p4, p3, p2, v8}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result p3

    if-eqz p3, :cond_a9

    .line 29
    iget p3, p2, Landroid/util/TypedValue;->type:I

    const/16 v0, 0x1c

    if-lt p3, v0, :cond_99

    iget p3, p2, Landroid/util/TypedValue;->type:I

    const/16 v0, 0x1f

    if-gt p3, v0, :cond_99

    iget p1, p2, Landroid/util/TypedValue;->data:I

    invoke-static {p1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p1

    goto :goto_9f

    .line 30
    :cond_99
    iget p2, p2, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {p1, p2, p4}, Landroid/content/res/Resources;->getColorStateList(ILandroid/content/res/Resources$Theme;)Landroid/content/res/ColorStateList;

    move-result-object p1

    :goto_9f
    move-object v1, p1

    goto :goto_a9

    .line 34
    :catch_a1
    move-exception p1

    goto :goto_c1

    .line 31
    :cond_a3
    if-eqz v5, :cond_aa

    invoke-virtual {p1, v5, p4}, Landroid/content/res/Resources;->getColorStateList(ILandroid/content/res/Resources$Theme;)Landroid/content/res/ColorStateList;

    move-result-object v1

    :cond_a9
    :goto_a9
    goto :goto_bc

    .line 32
    :cond_aa
    if-eqz v4, :cond_bc

    const-string p1, "#"

    invoke-virtual {v4, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_bc

    invoke-static {v4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    invoke-static {p1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v1

    .line 33
    :cond_bc
    :goto_bc
    if-eqz v1, :cond_c1

    invoke-virtual {p0, v1}, Lcom/hihonor/android/widget/HnIconVectorDrawable;->setTintList(Landroid/content/res/ColorStateList;)V
    :try_end_c1
    .catch Ljava/lang/RuntimeException; {:try_start_69 .. :try_end_c1} :catch_a1

    .line 34
    :cond_c1
    :goto_c1
    nop

    .line 35
    if-eqz v6, :cond_c7

    invoke-virtual {p0, v8}, Lcom/hihonor/android/widget/HnIconVectorDrawable;->setAutoMirrored(Z)V

    .line 36
    :cond_c7
    return-void

    .line 23
    :catchall_c8
    move-exception p1

    invoke-interface {p2}, Landroid/content/res/XmlResourceParser;->close()V

    throw p1
.end method
