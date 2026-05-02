.class Lio/flutter/plugins/camerax/ResolutionInfoProxyApi;
.super Lio/flutter/plugins/camerax/PigeonApiResolutionInfo;
.source "ResolutionInfoProxyApi.java"


# direct methods
.method constructor <init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V
    .locals 0
    .param p1, "pigeonRegistrar"    # Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    .line 19
    invoke-direct {p0, p1}, Lio/flutter/plugins/camerax/PigeonApiResolutionInfo;-><init>(Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;)V

    .line 20
    return-void
.end method


# virtual methods
.method public resolution(Landroidx/camera/core/ResolutionInfo;)Landroid/util/Size;
    .locals 1
    .param p1, "pigeonInstance"    # Landroidx/camera/core/ResolutionInfo;

    .line 25
    invoke-virtual {p1}, Landroidx/camera/core/ResolutionInfo;->getResolution()Landroid/util/Size;

    move-result-object v0

    return-object v0
.end method
