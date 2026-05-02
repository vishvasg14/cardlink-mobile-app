.class Lio/flutter/plugins/camerax/DisplayOrientedMeteringPointFactoryProxyApi;
.super Lio/flutter/plugins/camerax/PigeonApiDisplayOrientedMeteringPointFactory;
.source "DisplayOrientedMeteringPointFactoryProxyApi.java"


# direct methods
.method constructor <init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V
    .locals 0
    .param p1, "pigeonRegistrar"    # Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    .line 20
    invoke-direct {p0, p1}, Lio/flutter/plugins/camerax/PigeonApiDisplayOrientedMeteringPointFactory;-><init>(Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;)V

    .line 21
    return-void
.end method


# virtual methods
.method public bridge synthetic getPigeonRegistrar()Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;
    .locals 1

    .line 17
    invoke-virtual {p0}, Lio/flutter/plugins/camerax/DisplayOrientedMeteringPointFactoryProxyApi;->getPigeonRegistrar()Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    move-result-object v0

    return-object v0
.end method

.method public getPigeonRegistrar()Lio/flutter/plugins/camerax/ProxyApiRegistrar;
    .locals 1

    .line 26
    invoke-super {p0}, Lio/flutter/plugins/camerax/PigeonApiDisplayOrientedMeteringPointFactory;->getPigeonRegistrar()Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;

    move-result-object v0

    check-cast v0, Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    return-object v0
.end method

.method public pigeon_defaultConstructor(Landroidx/camera/core/CameraInfo;DD)Landroidx/camera/core/DisplayOrientedMeteringPointFactory;
    .locals 4
    .param p1, "cameraInfo"    # Landroidx/camera/core/CameraInfo;
    .param p2, "width"    # D
    .param p4, "height"    # D

    .line 33
    invoke-virtual {p0}, Lio/flutter/plugins/camerax/DisplayOrientedMeteringPointFactoryProxyApi;->getPigeonRegistrar()Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    move-result-object v0

    invoke-virtual {v0}, Lio/flutter/plugins/camerax/ProxyApiRegistrar;->getDisplay()Landroid/view/Display;

    move-result-object v0

    .line 35
    .local v0, "display":Landroid/view/Display;
    if-eqz v0, :cond_0

    .line 36
    new-instance v1, Landroidx/camera/core/DisplayOrientedMeteringPointFactory;

    double-to-float v2, p2

    double-to-float v3, p4

    invoke-direct {v1, v0, p1, v2, v3}, Landroidx/camera/core/DisplayOrientedMeteringPointFactory;-><init>(Landroid/view/Display;Landroidx/camera/core/CameraInfo;FF)V

    return-object v1

    .line 40
    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "A Display could not be retrieved."

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
.end method
