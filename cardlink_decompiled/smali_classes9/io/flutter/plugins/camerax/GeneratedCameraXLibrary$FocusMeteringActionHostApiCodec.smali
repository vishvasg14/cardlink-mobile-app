.class Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$FocusMeteringActionHostApiCodec;
.super Lio/flutter/plugin/common/StandardMessageCodec;
.source "GeneratedCameraXLibrary.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/flutter/plugins/camerax/GeneratedCameraXLibrary;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "FocusMeteringActionHostApiCodec"
.end annotation


# static fields
.field public static final INSTANCE:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$FocusMeteringActionHostApiCodec;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 3932
    new-instance v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$FocusMeteringActionHostApiCodec;

    invoke-direct {v0}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$FocusMeteringActionHostApiCodec;-><init>()V

    sput-object v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$FocusMeteringActionHostApiCodec;->INSTANCE:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$FocusMeteringActionHostApiCodec;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 3935
    invoke-direct {p0}, Lio/flutter/plugin/common/StandardMessageCodec;-><init>()V

    return-void
.end method


# virtual methods
.method protected readValueOfType(BLjava/nio/ByteBuffer;)Ljava/lang/Object;
    .locals 1
    .param p1, "type"    # B
    .param p2, "buffer"    # Ljava/nio/ByteBuffer;

    .line 3939
    packed-switch p1, :pswitch_data_0

    .line 3943
    invoke-super {p0, p1, p2}, Lio/flutter/plugin/common/StandardMessageCodec;->readValueOfType(BLjava/nio/ByteBuffer;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 3941
    :pswitch_0
    invoke-virtual {p0, p2}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$FocusMeteringActionHostApiCodec;->readValue(Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-static {v0}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$MeteringPointInfo;->fromList(Ljava/util/ArrayList;)Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$MeteringPointInfo;

    move-result-object v0

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch -0x80
        :pswitch_0
    .end packed-switch
.end method

.method protected writeValue(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V
    .locals 1
    .param p1, "stream"    # Ljava/io/ByteArrayOutputStream;
    .param p2, "value"    # Ljava/lang/Object;

    .line 3949
    instance-of v0, p2, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$MeteringPointInfo;

    if-eqz v0, :cond_0

    .line 3950
    const/16 v0, 0x80

    invoke-virtual {p1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 3951
    move-object v0, p2

    check-cast v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$MeteringPointInfo;

    invoke-virtual {v0}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$MeteringPointInfo;->toList()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$FocusMeteringActionHostApiCodec;->writeValue(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V

    goto :goto_0

    .line 3953
    :cond_0
    invoke-super {p0, p1, p2}, Lio/flutter/plugin/common/StandardMessageCodec;->writeValue(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V

    .line 3955
    :goto_0
    return-void
.end method
