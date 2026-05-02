.class Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$QualitySelectorHostApiCodec;
.super Lio/flutter/plugin/common/StandardMessageCodec;
.source "GeneratedCameraXLibrary.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/flutter/plugins/camerax/GeneratedCameraXLibrary;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "QualitySelectorHostApiCodec"
.end annotation


# static fields
.field public static final INSTANCE:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$QualitySelectorHostApiCodec;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 3536
    new-instance v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$QualitySelectorHostApiCodec;

    invoke-direct {v0}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$QualitySelectorHostApiCodec;-><init>()V

    sput-object v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$QualitySelectorHostApiCodec;->INSTANCE:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$QualitySelectorHostApiCodec;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 3538
    invoke-direct {p0}, Lio/flutter/plugin/common/StandardMessageCodec;-><init>()V

    return-void
.end method


# virtual methods
.method protected readValueOfType(BLjava/nio/ByteBuffer;)Ljava/lang/Object;
    .locals 1
    .param p1, "type"    # B
    .param p2, "buffer"    # Ljava/nio/ByteBuffer;

    .line 3542
    packed-switch p1, :pswitch_data_0

    .line 3548
    invoke-super {p0, p1, p2}, Lio/flutter/plugin/common/StandardMessageCodec;->readValueOfType(BLjava/nio/ByteBuffer;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 3546
    :pswitch_0
    invoke-virtual {p0, p2}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$QualitySelectorHostApiCodec;->readValue(Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-static {v0}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQualityData;->fromList(Ljava/util/ArrayList;)Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQualityData;

    move-result-object v0

    return-object v0

    .line 3544
    :pswitch_1
    invoke-virtual {p0, p2}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$QualitySelectorHostApiCodec;->readValue(Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-static {v0}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ResolutionInfo;->fromList(Ljava/util/ArrayList;)Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ResolutionInfo;

    move-result-object v0

    return-object v0

    :pswitch_data_0
    .packed-switch -0x80
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected writeValue(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V
    .locals 1
    .param p1, "stream"    # Ljava/io/ByteArrayOutputStream;
    .param p2, "value"    # Ljava/lang/Object;

    .line 3554
    instance-of v0, p2, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ResolutionInfo;

    if-eqz v0, :cond_0

    .line 3555
    const/16 v0, 0x80

    invoke-virtual {p1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 3556
    move-object v0, p2

    check-cast v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ResolutionInfo;

    invoke-virtual {v0}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ResolutionInfo;->toList()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$QualitySelectorHostApiCodec;->writeValue(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V

    goto :goto_0

    .line 3557
    :cond_0
    instance-of v0, p2, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQualityData;

    if-eqz v0, :cond_1

    .line 3558
    const/16 v0, 0x81

    invoke-virtual {p1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 3559
    move-object v0, p2

    check-cast v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQualityData;

    invoke-virtual {v0}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQualityData;->toList()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$QualitySelectorHostApiCodec;->writeValue(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V

    goto :goto_0

    .line 3561
    :cond_1
    invoke-super {p0, p1, p2}, Lio/flutter/plugin/common/StandardMessageCodec;->writeValue(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V

    .line 3563
    :goto_0
    return-void
.end method
