.class Lio/flutter/plugins/camerax/MeteringPointProxyApi;
.super Lio/flutter/plugins/camerax/PigeonApiMeteringPoint;
.source "MeteringPointProxyApi.java"


# direct methods
.method constructor <init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V
    .locals 0
    .param p1, "pigeonRegistrar"    # Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    .line 17
    invoke-direct {p0, p1}, Lio/flutter/plugins/camerax/PigeonApiMeteringPoint;-><init>(Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;)V

    .line 18
    return-void
.end method


# virtual methods
.method public getSize(Landroidx/camera/core/MeteringPoint;)D
    .locals 2
    .param p1, "pigeonInstance"    # Landroidx/camera/core/MeteringPoint;

    .line 22
    invoke-virtual {p1}, Landroidx/camera/core/MeteringPoint;->getSize()F

    move-result v0

    float-to-double v0, v0

    return-wide v0
.end method
