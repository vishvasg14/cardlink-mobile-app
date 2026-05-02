.class Lio/flutter/plugins/camerax/ZoomStateProxyApi;
.super Lio/flutter/plugins/camerax/PigeonApiZoomState;
.source "ZoomStateProxyApi.java"


# direct methods
.method constructor <init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V
    .locals 0
    .param p1, "pigeonRegistrar"    # Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    .line 17
    invoke-direct {p0, p1}, Lio/flutter/plugins/camerax/PigeonApiZoomState;-><init>(Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;)V

    .line 18
    return-void
.end method


# virtual methods
.method public maxZoomRatio(Landroidx/camera/core/ZoomState;)D
    .locals 2
    .param p1, "pigeonInstance"    # Landroidx/camera/core/ZoomState;

    .line 27
    invoke-interface {p1}, Landroidx/camera/core/ZoomState;->getMaxZoomRatio()F

    move-result v0

    float-to-double v0, v0

    return-wide v0
.end method

.method public minZoomRatio(Landroidx/camera/core/ZoomState;)D
    .locals 2
    .param p1, "pigeonInstance"    # Landroidx/camera/core/ZoomState;

    .line 22
    invoke-interface {p1}, Landroidx/camera/core/ZoomState;->getMinZoomRatio()F

    move-result v0

    float-to-double v0, v0

    return-wide v0
.end method
