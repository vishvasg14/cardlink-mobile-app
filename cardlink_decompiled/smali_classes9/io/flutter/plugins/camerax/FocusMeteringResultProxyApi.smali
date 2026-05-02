.class Lio/flutter/plugins/camerax/FocusMeteringResultProxyApi;
.super Lio/flutter/plugins/camerax/PigeonApiFocusMeteringResult;
.source "FocusMeteringResultProxyApi.java"


# direct methods
.method constructor <init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V
    .locals 0
    .param p1, "pigeonRegistrar"    # Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    .line 17
    invoke-direct {p0, p1}, Lio/flutter/plugins/camerax/PigeonApiFocusMeteringResult;-><init>(Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;)V

    .line 18
    return-void
.end method


# virtual methods
.method public isFocusSuccessful(Landroidx/camera/core/FocusMeteringResult;)Z
    .locals 1
    .param p1, "pigeonInstance"    # Landroidx/camera/core/FocusMeteringResult;

    .line 22
    invoke-virtual {p1}, Landroidx/camera/core/FocusMeteringResult;->isFocusSuccessful()Z

    move-result v0

    return v0
.end method
