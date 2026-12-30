.class public final Lcom/hihonor/port/Api35Compat;
.super Ljava/lang/Object;
.source "Api35Compat.java"


# static fields
.field private static final V:Z


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 6
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    sput-boolean v0, Lcom/hihonor/port/Api35Compat;->V:Z

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static ceilDiv(II)I
    .registers 4

    .line 10
    div-int v0, p0, p1

    xor-int v1, p0, p1

    if-ltz v1, :cond_b

    mul-int/2addr p1, v0

    if-eq p1, p0, :cond_b

    add-int/lit8 v0, v0, 0x1

    :cond_b
    return v0
.end method

.method public static clamp(FFF)F
    .registers 4

    .line 9
    cmpl-float v0, p1, p2

    if-gtz v0, :cond_d

    invoke-static {p0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p0

    invoke-static {p2, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    return p0

    :cond_d
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " > "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static clamp(JII)I
    .registers 6

    .line 8
    if-gt p2, p3, :cond_e

    int-to-long v0, p3

    int-to-long p2, p2

    invoke-static {p0, p1, p2, p3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p0

    long-to-int p0, p0

    return p0

    :cond_e
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " > "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static getFontMetricsForLocale(Landroid/graphics/Paint;Landroid/graphics/Paint$FontMetrics;)V
    .registers 3

    .line 13
    sget-boolean v0, Lcom/hihonor/port/Api35Compat;->V:Z

    if-eqz v0, :cond_8

    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->getFontMetricsForLocale(Landroid/graphics/Paint$FontMetrics;)V

    goto :goto_b

    :cond_8
    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->getFontMetrics(Landroid/graphics/Paint$FontMetrics;)F

    .line 14
    :goto_b
    return-void
.end method

.method public static getLastInsertRowId(Landroid/database/sqlite/SQLiteDatabase;)J
    .registers 3

    .line 28
    sget-boolean v0, Lcom/hihonor/port/Api35Compat;->V:Z

    if-eqz v0, :cond_9

    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteDatabase;->getLastInsertRowId()J

    move-result-wide v0

    return-wide v0

    .line 29
    :cond_9
    const-string v0, "SELECT last_insert_rowid()"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0

    :try_start_10
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_1c

    const/4 v0, 0x0

    invoke-interface {p0, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0
    :try_end_1b
    .catchall {:try_start_10 .. :try_end_1b} :catchall_24

    goto :goto_1e

    :cond_1c
    const-wide/16 v0, -0x1

    :goto_1e
    if-eqz p0, :cond_23

    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    :cond_23
    return-wide v0

    :catchall_24
    move-exception v0

    if-eqz p0, :cond_2f

    :try_start_27
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_2a
    .catchall {:try_start_27 .. :try_end_2a} :catchall_2b

    goto :goto_2f

    :catchall_2b
    move-exception p0

    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2f
    :goto_2f
    throw v0
.end method

.method public static isEmpty(Ljava/lang/CharSequence;)Z
    .registers 1

    .line 11
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result p0

    if-nez p0, :cond_8

    const/4 p0, 0x1

    goto :goto_9

    :cond_8
    const/4 p0, 0x0

    :goto_9
    return p0
.end method

.method public static newGainmap(Landroid/graphics/Gainmap;Landroid/graphics/Bitmap;)Landroid/graphics/Gainmap;
    .registers 8

    .line 16
    sget-boolean v0, Lcom/hihonor/port/Api35Compat;->V:Z

    if-eqz v0, :cond_a

    new-instance v0, Landroid/graphics/Gainmap;

    invoke-direct {v0, p0, p1}, Landroid/graphics/Gainmap;-><init>(Landroid/graphics/Gainmap;Landroid/graphics/Bitmap;)V

    return-object v0

    .line 17
    :cond_a
    new-instance v0, Landroid/graphics/Gainmap;

    invoke-direct {v0, p1}, Landroid/graphics/Gainmap;-><init>(Landroid/graphics/Bitmap;)V

    .line 18
    invoke-virtual {p0}, Landroid/graphics/Gainmap;->getRatioMin()[F

    move-result-object p1

    const/4 v1, 0x0

    aget v2, p1, v1

    const/4 v3, 0x1

    aget v4, p1, v3

    const/4 v5, 0x2

    aget p1, p1, v5

    invoke-virtual {v0, v2, v4, p1}, Landroid/graphics/Gainmap;->setRatioMin(FFF)V

    .line 19
    invoke-virtual {p0}, Landroid/graphics/Gainmap;->getRatioMax()[F

    move-result-object p1

    aget v2, p1, v1

    aget v4, p1, v3

    aget p1, p1, v5

    invoke-virtual {v0, v2, v4, p1}, Landroid/graphics/Gainmap;->setRatioMax(FFF)V

    .line 20
    invoke-virtual {p0}, Landroid/graphics/Gainmap;->getGamma()[F

    move-result-object p1

    aget v2, p1, v1

    aget v4, p1, v3

    aget p1, p1, v5

    invoke-virtual {v0, v2, v4, p1}, Landroid/graphics/Gainmap;->setGamma(FFF)V

    .line 21
    invoke-virtual {p0}, Landroid/graphics/Gainmap;->getEpsilonSdr()[F

    move-result-object p1

    aget v2, p1, v1

    aget v4, p1, v3

    aget p1, p1, v5

    invoke-virtual {v0, v2, v4, p1}, Landroid/graphics/Gainmap;->setEpsilonSdr(FFF)V

    .line 22
    invoke-virtual {p0}, Landroid/graphics/Gainmap;->getEpsilonHdr()[F

    move-result-object p1

    aget v1, p1, v1

    aget v2, p1, v3

    aget p1, p1, v5

    invoke-virtual {v0, v1, v2, p1}, Landroid/graphics/Gainmap;->setEpsilonHdr(FFF)V

    .line 23
    invoke-virtual {p0}, Landroid/graphics/Gainmap;->getDisplayRatioForFullHdr()F

    move-result p1

    invoke-virtual {v0, p1}, Landroid/graphics/Gainmap;->setDisplayRatioForFullHdr(F)V

    .line 24
    invoke-virtual {p0}, Landroid/graphics/Gainmap;->getMinDisplayRatioForHdrTransition()F

    move-result p0

    invoke-virtual {v0, p0}, Landroid/graphics/Gainmap;->setMinDisplayRatioForHdrTransition(F)V

    .line 25
    return-object v0
.end method

.method public static newHashMap(I)Ljava/util/HashMap;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<K:",
            "Ljava/lang/Object;",
            "V2:",
            "Ljava/lang/Object;",
            ">(I)",
            "Ljava/util/HashMap<",
            "TK;TV2;>;"
        }
    .end annotation

    .line 7
    new-instance v0, Ljava/util/HashMap;

    int-to-double v1, p0

    const-wide/high16 v3, 0x3fe8000000000000L    # 0.75

    div-double/2addr v1, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v1

    double-to-int p0, v1

    invoke-direct {v0, p0}, Ljava/util/HashMap;-><init>(I)V

    return-object v0
.end method
