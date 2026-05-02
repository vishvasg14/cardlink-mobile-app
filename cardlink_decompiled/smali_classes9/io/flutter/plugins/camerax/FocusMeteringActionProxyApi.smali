.class Lio/flutter/plugins/camerax/FocusMeteringActionProxyApi;
.super Lio/flutter/plugins/camerax/PigeonApiFocusMeteringAction;
.source "FocusMeteringActionProxyApi.java"


# direct methods
.method constructor <init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V
    .locals 0
    .param p1, "pigeonRegistrar"    # Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    .line 19
    invoke-direct {p0, p1}, Lio/flutter/plugins/camerax/PigeonApiFocusMeteringAction;-><init>(Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;)V

    .line 20
    return-void
.end method


# virtual methods
.method public isAutoCancelEnabled(Landroidx/camera/core/FocusMeteringAction;)Z
    .locals 1
    .param p1, "pigeonInstance"    # Landroidx/camera/core/FocusMeteringAction;

    .line 42
    invoke-virtual {p1}, Landroidx/camera/core/FocusMeteringAction;->isAutoCancelEnabled()Z

    move-result v0

    return v0
.end method

.method public meteringPointsAe(Landroidx/camera/core/FocusMeteringAction;)Ljava/util/List;
    .locals 1
    .param p1, "pigeonInstance"    # Landroidx/camera/core/FocusMeteringAction;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/camera/core/FocusMeteringAction;",
            ")",
            "Ljava/util/List<",
            "Landroidx/camera/core/MeteringPoint;",
            ">;"
        }
    .end annotation

    .line 25
    invoke-virtual {p1}, Landroidx/camera/core/FocusMeteringAction;->getMeteringPointsAe()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public meteringPointsAf(Landroidx/camera/core/FocusMeteringAction;)Ljava/util/List;
    .locals 1
    .param p1, "pigeonInstance"    # Landroidx/camera/core/FocusMeteringAction;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/camera/core/FocusMeteringAction;",
            ")",
            "Ljava/util/List<",
            "Landroidx/camera/core/MeteringPoint;",
            ">;"
        }
    .end annotation

    .line 31
    invoke-virtual {p1}, Landroidx/camera/core/FocusMeteringAction;->getMeteringPointsAf()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public meteringPointsAwb(Landroidx/camera/core/FocusMeteringAction;)Ljava/util/List;
    .locals 1
    .param p1, "pigeonInstance"    # Landroidx/camera/core/FocusMeteringAction;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/camera/core/FocusMeteringAction;",
            ")",
            "Ljava/util/List<",
            "Landroidx/camera/core/MeteringPoint;",
            ">;"
        }
    .end annotation

    .line 37
    invoke-virtual {p1}, Landroidx/camera/core/FocusMeteringAction;->getMeteringPointsAwb()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method
