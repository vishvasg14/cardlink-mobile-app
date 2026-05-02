.class Lio/flutter/plugins/camerax/MeteringPointFactoryProxyApi;
.super Lio/flutter/plugins/camerax/PigeonApiMeteringPointFactory;
.source "MeteringPointFactoryProxyApi.java"


# direct methods
.method constructor <init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V
    .locals 0
    .param p1, "pigeonRegistrar"    # Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    .line 18
    invoke-direct {p0, p1}, Lio/flutter/plugins/camerax/PigeonApiMeteringPointFactory;-><init>(Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;)V

    .line 19
    return-void
.end method


# virtual methods
.method public createPoint(Landroidx/camera/core/MeteringPointFactory;DD)Landroidx/camera/core/MeteringPoint;
    .locals 2
    .param p1, "pigeonInstance"    # Landroidx/camera/core/MeteringPointFactory;
    .param p2, "x"    # D
    .param p4, "y"    # D

    .line 24
    double-to-float v0, p2

    double-to-float v1, p4

    invoke-virtual {p1, v0, v1}, Landroidx/camera/core/MeteringPointFactory;->createPoint(FF)Landroidx/camera/core/MeteringPoint;

    move-result-object v0

    return-object v0
.end method

.method public createPointWithSize(Landroidx/camera/core/MeteringPointFactory;DDD)Landroidx/camera/core/MeteringPoint;
    .locals 3
    .param p1, "pigeonInstance"    # Landroidx/camera/core/MeteringPointFactory;
    .param p2, "x"    # D
    .param p4, "y"    # D
    .param p6, "size"    # D

    .line 31
    double-to-float v0, p2

    double-to-float v1, p4

    double-to-float v2, p6

    invoke-virtual {p1, v0, v1, v2}, Landroidx/camera/core/MeteringPointFactory;->createPoint(FFF)Landroidx/camera/core/MeteringPoint;

    move-result-object v0

    return-object v0
.end method
