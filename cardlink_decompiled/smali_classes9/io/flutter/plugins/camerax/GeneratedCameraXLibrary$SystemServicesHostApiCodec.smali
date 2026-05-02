.class Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$SystemServicesHostApiCodec;
.super Lio/flutter/plugin/common/StandardMessageCodec;
.source "GeneratedCameraXLibrary.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/flutter/plugins/camerax/GeneratedCameraXLibrary;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "SystemServicesHostApiCodec"
.end annotation


# static fields
.field public static final INSTANCE:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$SystemServicesHostApiCodec;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1410
    new-instance v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$SystemServicesHostApiCodec;

    invoke-direct {v0}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$SystemServicesHostApiCodec;-><init>()V

    sput-object v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$SystemServicesHostApiCodec;->INSTANCE:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$SystemServicesHostApiCodec;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 1412
    invoke-direct {p0}, Lio/flutter/plugin/common/StandardMessageCodec;-><init>()V

    return-void
.end method


# virtual methods
.method protected readValueOfType(BLjava/nio/ByteBuffer;)Ljava/lang/Object;
    .locals 1
    .param p1, "type"    # B
    .param p2, "buffer"    # Ljava/nio/ByteBuffer;

    .line 1416
    packed-switch p1, :pswitch_data_0

    .line 1420
    invoke-super {p0, p1, p2}, Lio/flutter/plugin/common/StandardMessageCodec;->readValueOfType(BLjava/nio/ByteBuffer;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 1418
    :pswitch_0
    invoke-virtual {p0, p2}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$SystemServicesHostApiCodec;->readValue(Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-static {v0}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraPermissionsErrorData;->fromList(Ljava/util/ArrayList;)Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraPermissionsErrorData;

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

    .line 1426
    instance-of v0, p2, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraPermissionsErrorData;

    if-eqz v0, :cond_0

    .line 1427
    const/16 v0, 0x80

    invoke-virtual {p1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 1428
    move-object v0, p2

    check-cast v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraPermissionsErrorData;

    invoke-virtual {v0}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraPermissionsErrorData;->toList()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$SystemServicesHostApiCodec;->writeValue(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V

    goto :goto_0

    .line 1430
    :cond_0
    invoke-super {p0, p1, p2}, Lio/flutter/plugin/common/StandardMessageCodec;->writeValue(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V

    .line 1432
    :goto_0
    return-void
.end method
