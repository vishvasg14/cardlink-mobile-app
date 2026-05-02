.class Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CaptureRequestOptionsHostApiCodec;
.super Lio/flutter/plugin/common/StandardMessageCodec;
.source "GeneratedCameraXLibrary.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/flutter/plugins/camerax/GeneratedCameraXLibrary;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "CaptureRequestOptionsHostApiCodec"
.end annotation


# static fields
.field public static final INSTANCE:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CaptureRequestOptionsHostApiCodec;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 4165
    new-instance v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CaptureRequestOptionsHostApiCodec;

    invoke-direct {v0}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CaptureRequestOptionsHostApiCodec;-><init>()V

    sput-object v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CaptureRequestOptionsHostApiCodec;->INSTANCE:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CaptureRequestOptionsHostApiCodec;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 4168
    invoke-direct {p0}, Lio/flutter/plugin/common/StandardMessageCodec;-><init>()V

    return-void
.end method


# virtual methods
.method protected readValueOfType(BLjava/nio/ByteBuffer;)Ljava/lang/Object;
    .locals 1
    .param p1, "type"    # B
    .param p2, "buffer"    # Ljava/nio/ByteBuffer;

    .line 4172
    packed-switch p1, :pswitch_data_0

    .line 4190
    invoke-super {p0, p1, p2}, Lio/flutter/plugin/common/StandardMessageCodec;->readValueOfType(BLjava/nio/ByteBuffer;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 4188
    :pswitch_0
    invoke-virtual {p0, p2}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CaptureRequestOptionsHostApiCodec;->readValue(Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-static {v0}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoRecordEventData;->fromList(Ljava/util/ArrayList;)Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoRecordEventData;

    move-result-object v0

    return-object v0

    .line 4186
    :pswitch_1
    invoke-virtual {p0, p2}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CaptureRequestOptionsHostApiCodec;->readValue(Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-static {v0}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQualityData;->fromList(Ljava/util/ArrayList;)Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQualityData;

    move-result-object v0

    return-object v0

    .line 4184
    :pswitch_2
    invoke-virtual {p0, p2}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CaptureRequestOptionsHostApiCodec;->readValue(Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-static {v0}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ResolutionInfo;->fromList(Ljava/util/ArrayList;)Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ResolutionInfo;

    move-result-object v0

    return-object v0

    .line 4182
    :pswitch_3
    invoke-virtual {p0, p2}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CaptureRequestOptionsHostApiCodec;->readValue(Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-static {v0}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$MeteringPointInfo;->fromList(Ljava/util/ArrayList;)Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$MeteringPointInfo;

    move-result-object v0

    return-object v0

    .line 4180
    :pswitch_4
    invoke-virtual {p0, p2}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CaptureRequestOptionsHostApiCodec;->readValue(Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-static {v0}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataSupportedTypeData;->fromList(Ljava/util/ArrayList;)Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataSupportedTypeData;

    move-result-object v0

    return-object v0

    .line 4178
    :pswitch_5
    invoke-virtual {p0, p2}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CaptureRequestOptionsHostApiCodec;->readValue(Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-static {v0}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ExposureCompensationRange;->fromList(Ljava/util/ArrayList;)Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ExposureCompensationRange;

    move-result-object v0

    return-object v0

    .line 4176
    :pswitch_6
    invoke-virtual {p0, p2}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CaptureRequestOptionsHostApiCodec;->readValue(Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-static {v0}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateTypeData;->fromList(Ljava/util/ArrayList;)Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateTypeData;

    move-result-object v0

    return-object v0

    .line 4174
    :pswitch_7
    invoke-virtual {p0, p2}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CaptureRequestOptionsHostApiCodec;->readValue(Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-static {v0}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraPermissionsErrorData;->fromList(Ljava/util/ArrayList;)Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraPermissionsErrorData;

    move-result-object v0

    return-object v0

    :pswitch_data_0
    .packed-switch -0x80
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected writeValue(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V
    .locals 1
    .param p1, "stream"    # Ljava/io/ByteArrayOutputStream;
    .param p2, "value"    # Ljava/lang/Object;

    .line 4196
    instance-of v0, p2, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraPermissionsErrorData;

    if-eqz v0, :cond_0

    .line 4197
    const/16 v0, 0x80

    invoke-virtual {p1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 4198
    move-object v0, p2

    check-cast v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraPermissionsErrorData;

    invoke-virtual {v0}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraPermissionsErrorData;->toList()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CaptureRequestOptionsHostApiCodec;->writeValue(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 4199
    :cond_0
    instance-of v0, p2, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateTypeData;

    if-eqz v0, :cond_1

    .line 4200
    const/16 v0, 0x81

    invoke-virtual {p1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 4201
    move-object v0, p2

    check-cast v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateTypeData;

    invoke-virtual {v0}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateTypeData;->toList()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CaptureRequestOptionsHostApiCodec;->writeValue(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 4202
    :cond_1
    instance-of v0, p2, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ExposureCompensationRange;

    if-eqz v0, :cond_2

    .line 4203
    const/16 v0, 0x82

    invoke-virtual {p1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 4204
    move-object v0, p2

    check-cast v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ExposureCompensationRange;

    invoke-virtual {v0}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ExposureCompensationRange;->toList()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CaptureRequestOptionsHostApiCodec;->writeValue(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V

    goto :goto_0

    .line 4205
    :cond_2
    instance-of v0, p2, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataSupportedTypeData;

    if-eqz v0, :cond_3

    .line 4206
    const/16 v0, 0x83

    invoke-virtual {p1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 4207
    move-object v0, p2

    check-cast v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataSupportedTypeData;

    invoke-virtual {v0}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataSupportedTypeData;->toList()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CaptureRequestOptionsHostApiCodec;->writeValue(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V

    goto :goto_0

    .line 4208
    :cond_3
    instance-of v0, p2, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$MeteringPointInfo;

    if-eqz v0, :cond_4

    .line 4209
    const/16 v0, 0x84

    invoke-virtual {p1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 4210
    move-object v0, p2

    check-cast v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$MeteringPointInfo;

    invoke-virtual {v0}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$MeteringPointInfo;->toList()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CaptureRequestOptionsHostApiCodec;->writeValue(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V

    goto :goto_0

    .line 4211
    :cond_4
    instance-of v0, p2, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ResolutionInfo;

    if-eqz v0, :cond_5

    .line 4212
    const/16 v0, 0x85

    invoke-virtual {p1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 4213
    move-object v0, p2

    check-cast v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ResolutionInfo;

    invoke-virtual {v0}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ResolutionInfo;->toList()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CaptureRequestOptionsHostApiCodec;->writeValue(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V

    goto :goto_0

    .line 4214
    :cond_5
    instance-of v0, p2, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQualityData;

    if-eqz v0, :cond_6

    .line 4215
    const/16 v0, 0x86

    invoke-virtual {p1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 4216
    move-object v0, p2

    check-cast v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQualityData;

    invoke-virtual {v0}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQualityData;->toList()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CaptureRequestOptionsHostApiCodec;->writeValue(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V

    goto :goto_0

    .line 4217
    :cond_6
    instance-of v0, p2, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoRecordEventData;

    if-eqz v0, :cond_7

    .line 4218
    const/16 v0, 0x87

    invoke-virtual {p1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 4219
    move-object v0, p2

    check-cast v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoRecordEventData;

    invoke-virtual {v0}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoRecordEventData;->toList()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CaptureRequestOptionsHostApiCodec;->writeValue(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V

    goto :goto_0

    .line 4221
    :cond_7
    invoke-super {p0, p1, p2}, Lio/flutter/plugin/common/StandardMessageCodec;->writeValue(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V

    .line 4223
    :goto_0
    return-void
.end method
