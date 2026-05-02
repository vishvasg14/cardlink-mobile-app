.class Lio/flutter/plugins/camerax/Camera2CameraInfoProxyApi;
.super Lio/flutter/plugins/camerax/PigeonApiCamera2CameraInfo;
.source "Camera2CameraInfoProxyApi.java"


# direct methods
.method constructor <init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V
    .locals 0
    .param p1, "pigeonRegistrar"    # Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    .line 24
    invoke-direct {p0, p1}, Lio/flutter/plugins/camerax/PigeonApiCamera2CameraInfo;-><init>(Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;)V

    .line 25
    return-void
.end method


# virtual methods
.method public from(Landroidx/camera/core/CameraInfo;)Landroidx/camera/camera2/interop/Camera2CameraInfo;
    .locals 1
    .param p1, "cameraInfo"    # Landroidx/camera/core/CameraInfo;

    .line 30
    invoke-static {p1}, Landroidx/camera/camera2/interop/Camera2CameraInfo;->from(Landroidx/camera/core/CameraInfo;)Landroidx/camera/camera2/interop/Camera2CameraInfo;

    move-result-object v0

    return-object v0
.end method

.method public getCameraCharacteristic(Landroidx/camera/camera2/interop/Camera2CameraInfo;Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;
    .locals 2
    .param p1, "pigeonInstance"    # Landroidx/camera/camera2/interop/Camera2CameraInfo;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/camera/camera2/interop/Camera2CameraInfo;",
            "Landroid/hardware/camera2/CameraCharacteristics$Key<",
            "*>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 43
    .local p2, "key":Landroid/hardware/camera2/CameraCharacteristics$Key;, "Landroid/hardware/camera2/CameraCharacteristics$Key<*>;"
    invoke-virtual {p1, p2}, Landroidx/camera/camera2/interop/Camera2CameraInfo;->getCameraCharacteristic(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v0

    .line 44
    .local v0, "result":Ljava/lang/Object;
    if-nez v0, :cond_0

    .line 45
    const/4 v1, 0x0

    return-object v1

    .line 48
    :cond_0
    sget-object v1, Landroid/hardware/camera2/CameraCharacteristics;->INFO_SUPPORTED_HARDWARE_LEVEL:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v1, p2}, Landroid/hardware/camera2/CameraCharacteristics$Key;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 49
    move-object v1, v0

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    .line 53
    :pswitch_0
    sget-object v1, Lio/flutter/plugins/camerax/InfoSupportedHardwareLevel;->EXTERNAL:Lio/flutter/plugins/camerax/InfoSupportedHardwareLevel;

    return-object v1

    .line 51
    :pswitch_1
    sget-object v1, Lio/flutter/plugins/camerax/InfoSupportedHardwareLevel;->LEVEL3:Lio/flutter/plugins/camerax/InfoSupportedHardwareLevel;

    return-object v1

    .line 57
    :pswitch_2
    sget-object v1, Lio/flutter/plugins/camerax/InfoSupportedHardwareLevel;->LEGACY:Lio/flutter/plugins/camerax/InfoSupportedHardwareLevel;

    return-object v1

    .line 55
    :pswitch_3
    sget-object v1, Lio/flutter/plugins/camerax/InfoSupportedHardwareLevel;->FULL:Lio/flutter/plugins/camerax/InfoSupportedHardwareLevel;

    return-object v1

    .line 59
    :pswitch_4
    sget-object v1, Lio/flutter/plugins/camerax/InfoSupportedHardwareLevel;->LIMITED:Lio/flutter/plugins/camerax/InfoSupportedHardwareLevel;

    return-object v1

    .line 65
    :cond_1
    :goto_0
    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public getCameraId(Landroidx/camera/camera2/interop/Camera2CameraInfo;)Ljava/lang/String;
    .locals 1
    .param p1, "pigeonInstance"    # Landroidx/camera/camera2/interop/Camera2CameraInfo;

    .line 36
    invoke-virtual {p1}, Landroidx/camera/camera2/interop/Camera2CameraInfo;->getCameraId()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
