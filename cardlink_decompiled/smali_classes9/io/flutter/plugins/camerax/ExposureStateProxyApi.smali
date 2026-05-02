.class Lio/flutter/plugins/camerax/ExposureStateProxyApi;
.super Lio/flutter/plugins/camerax/PigeonApiExposureState;
.source "ExposureStateProxyApi.java"


# direct methods
.method constructor <init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V
    .locals 0
    .param p1, "pigeonRegistrar"    # Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    .line 18
    invoke-direct {p0, p1}, Lio/flutter/plugins/camerax/PigeonApiExposureState;-><init>(Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;)V

    .line 19
    return-void
.end method


# virtual methods
.method public exposureCompensationRange(Landroidx/camera/core/ExposureState;)Landroid/util/Range;
    .locals 1
    .param p1, "pigeonInstance"    # Landroidx/camera/core/ExposureState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/camera/core/ExposureState;",
            ")",
            "Landroid/util/Range<",
            "*>;"
        }
    .end annotation

    .line 24
    invoke-interface {p1}, Landroidx/camera/core/ExposureState;->getExposureCompensationRange()Landroid/util/Range;

    move-result-object v0

    return-object v0
.end method

.method public exposureCompensationStep(Landroidx/camera/core/ExposureState;)D
    .locals 2
    .param p1, "pigeonInstance"    # Landroidx/camera/core/ExposureState;

    .line 29
    invoke-interface {p1}, Landroidx/camera/core/ExposureState;->getExposureCompensationStep()Landroid/util/Rational;

    move-result-object v0

    invoke-virtual {v0}, Landroid/util/Rational;->doubleValue()D

    move-result-wide v0

    return-wide v0
.end method
