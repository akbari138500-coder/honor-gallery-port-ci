.class public Lcom/hihonor/android/hwcolorpicker/HwColorPicker;
.super Ljava/lang/Object;

.method public static isColorPickerEnable()Z
.locals 2
const/4 v0, 0x0
return v0
.end method

.method public static processBitmap(Landroid/graphics/Bitmap;Lcom/hihonor/android/hwcolorpicker/HwColorPicker$ClientType;)Lcom/hihonor/android/hwcolorpicker/HwColorPicker$PickedColor;
.locals 2
new-instance v0, Lcom/hihonor/android/hwcolorpicker/HwColorPicker$PickedColor;
invoke-direct {v0}, Lcom/hihonor/android/hwcolorpicker/HwColorPicker$PickedColor;-><init>()V
return-object v0
.end method

.method public static processBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;)Lcom/hihonor/android/hwcolorpicker/HwColorPicker$PickedColor;
.locals 2
new-instance v0, Lcom/hihonor/android/hwcolorpicker/HwColorPicker$PickedColor;
invoke-direct {v0}, Lcom/hihonor/android/hwcolorpicker/HwColorPicker$PickedColor;-><init>()V
return-object v0
.end method

.method public static processBitmap(Landroid/graphics/Bitmap;)Lcom/hihonor/android/hwcolorpicker/HwColorPicker$PickedColor;
.locals 2
new-instance v0, Lcom/hihonor/android/hwcolorpicker/HwColorPicker$PickedColor;
invoke-direct {v0}, Lcom/hihonor/android/hwcolorpicker/HwColorPicker$PickedColor;-><init>()V
return-object v0
.end method

.method public static isEnable()Z
.locals 2
const/4 v0, 0x0
return v0
.end method

.method public static isDeviceSupport()Z
.locals 2
const/4 v0, 0x0
return v0
.end method

.method public static getColorPercents(Landroid/graphics/Bitmap;)Ljava/util/List;
.locals 2
new-instance v0, Ljava/util/ArrayList;
invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
return-object v0
.end method

.method public static processBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Lcom/hihonor/android/hwcolorpicker/HwColorPicker$ClientType;)Lcom/hihonor/android/hwcolorpicker/HwColorPicker$PickedColor;
.locals 2
new-instance v0, Lcom/hihonor/android/hwcolorpicker/HwColorPicker$PickedColor;
invoke-direct {v0}, Lcom/hihonor/android/hwcolorpicker/HwColorPicker$PickedColor;-><init>()V
return-object v0
.end method

.method public constructor <init>()V
.locals 2
invoke-direct {p0}, Ljava/lang/Object;-><init>()V
return-void
.end method

