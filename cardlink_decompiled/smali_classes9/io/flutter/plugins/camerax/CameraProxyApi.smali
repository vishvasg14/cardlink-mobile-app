.class Lio/flutter/plugins/camerax/CameraProxyApi;
.super Lio/flutter/plugins/camerax/PigeonApiCamera;
.source "CameraProxyApi.java"


# direct methods
.method constructor <init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V
    .locals 0
    .param p1, "pigeonRegistrar"    # Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    .line 19
    invoke-direct {p0, p1}, Lio/flutter/plugins/camerax/PigeonApiCamera;-><init>(Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;)V

    .line 20
    return-void
.end method


# virtual methods
.method public cameraControl(Landroidx/camera/core/Camera;)Landroidx/camera/core/CameraControl;
    .locals 1
    .param p1, "pigeonInstance"    # Landroidx/camera/core/Camera;

    .line 25
    invoke-interface {p1}, Landroidx/camera/core/Camera;->getCameraControl()Landroidx/camera/core/CameraControl;

    move-result-object v0

    return-object v0
.end method

.method public getCameraInfo(Landroidx/camera/core/Camera;)Landroidx/camera/core/CameraInfo;
    .locals 1
    .param p1, "pigeonInstance"    # Landroidx/camera/core/Camera;

    .line 31
    invoke-interface {p1}, Landroidx/camera/core/Camera;->getCameraInfo()Landroidx/camera/core/CameraInfo;

    move-result-object v0

    return-object v0
.end method
