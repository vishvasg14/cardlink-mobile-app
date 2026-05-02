.class Lio/flutter/plugins/camerax/CameraInfoProxyApi;
.super Lio/flutter/plugins/camerax/PigeonApiCameraInfo;
.source "CameraInfoProxyApi.java"


# direct methods
.method constructor <init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V
    .locals 0
    .param p1, "pigeonRegistrar"    # Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    .line 21
    invoke-direct {p0, p1}, Lio/flutter/plugins/camerax/PigeonApiCameraInfo;-><init>(Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;)V

    .line 22
    return-void
.end method


# virtual methods
.method public exposureState(Landroidx/camera/core/CameraInfo;)Landroidx/camera/core/ExposureState;
    .locals 1
    .param p1, "pigeonInstance"    # Landroidx/camera/core/CameraInfo;

    .line 48
    invoke-interface {p1}, Landroidx/camera/core/CameraInfo;->getExposureState()Landroidx/camera/core/ExposureState;

    move-result-object v0

    return-object v0
.end method

.method public getCameraState(Landroidx/camera/core/CameraInfo;)Lio/flutter/plugins/camerax/LiveDataProxyApi$LiveDataWrapper;
    .locals 3
    .param p1, "pigeonInstance"    # Landroidx/camera/core/CameraInfo;

    .line 54
    new-instance v0, Lio/flutter/plugins/camerax/LiveDataProxyApi$LiveDataWrapper;

    .line 55
    invoke-interface {p1}, Landroidx/camera/core/CameraInfo;->getCameraState()Landroidx/lifecycle/LiveData;

    move-result-object v1

    sget-object v2, Lio/flutter/plugins/camerax/LiveDataSupportedType;->CAMERA_STATE:Lio/flutter/plugins/camerax/LiveDataSupportedType;

    invoke-direct {v0, v1, v2}, Lio/flutter/plugins/camerax/LiveDataProxyApi$LiveDataWrapper;-><init>(Landroidx/lifecycle/LiveData;Lio/flutter/plugins/camerax/LiveDataSupportedType;)V

    .line 54
    return-object v0
.end method

.method public getZoomState(Landroidx/camera/core/CameraInfo;)Lio/flutter/plugins/camerax/LiveDataProxyApi$LiveDataWrapper;
    .locals 3
    .param p1, "pigeonInstance"    # Landroidx/camera/core/CameraInfo;

    .line 61
    new-instance v0, Lio/flutter/plugins/camerax/LiveDataProxyApi$LiveDataWrapper;

    .line 62
    invoke-interface {p1}, Landroidx/camera/core/CameraInfo;->getZoomState()Landroidx/lifecycle/LiveData;

    move-result-object v1

    sget-object v2, Lio/flutter/plugins/camerax/LiveDataSupportedType;->ZOOM_STATE:Lio/flutter/plugins/camerax/LiveDataSupportedType;

    invoke-direct {v0, v1, v2}, Lio/flutter/plugins/camerax/LiveDataProxyApi$LiveDataWrapper;-><init>(Landroidx/lifecycle/LiveData;Lio/flutter/plugins/camerax/LiveDataSupportedType;)V

    .line 61
    return-object v0
.end method

.method public lensFacing(Landroidx/camera/core/CameraInfo;)Lio/flutter/plugins/camerax/LensFacing;
    .locals 2
    .param p1, "pigeonInstance"    # Landroidx/camera/core/CameraInfo;

    .line 32
    invoke-interface {p1}, Landroidx/camera/core/CameraInfo;->getLensFacing()I

    move-result v0

    .line 33
    .local v0, "lensFacing":I
    packed-switch v0, :pswitch_data_0

    .line 41
    sget-object v1, Lio/flutter/plugins/camerax/LensFacing;->UNKNOWN:Lio/flutter/plugins/camerax/LensFacing;

    return-object v1

    .line 39
    :pswitch_0
    sget-object v1, Lio/flutter/plugins/camerax/LensFacing;->EXTERNAL:Lio/flutter/plugins/camerax/LensFacing;

    return-object v1

    .line 37
    :pswitch_1
    sget-object v1, Lio/flutter/plugins/camerax/LensFacing;->BACK:Lio/flutter/plugins/camerax/LensFacing;

    return-object v1

    .line 35
    :pswitch_2
    sget-object v1, Lio/flutter/plugins/camerax/LensFacing;->FRONT:Lio/flutter/plugins/camerax/LensFacing;

    return-object v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public sensorRotationDegrees(Landroidx/camera/core/CameraInfo;)J
    .locals 2
    .param p1, "pigeonInstance"    # Landroidx/camera/core/CameraInfo;

    .line 26
    invoke-interface {p1}, Landroidx/camera/core/CameraInfo;->getSensorRotationDegrees()I

    move-result v0

    int-to-long v0, v0

    return-wide v0
.end method
