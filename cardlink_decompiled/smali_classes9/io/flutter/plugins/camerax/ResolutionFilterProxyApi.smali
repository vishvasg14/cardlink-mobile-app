.class Lio/flutter/plugins/camerax/ResolutionFilterProxyApi;
.super Lio/flutter/plugins/camerax/PigeonApiResolutionFilter;
.source "ResolutionFilterProxyApi.java"


# direct methods
.method constructor <init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V
    .locals 0
    .param p1, "pigeonRegistrar"    # Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    .line 19
    invoke-direct {p0, p1}, Lio/flutter/plugins/camerax/PigeonApiResolutionFilter;-><init>(Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;)V

    .line 20
    return-void
.end method


# virtual methods
.method public createWithOnePreferredSize(Landroid/util/Size;)Landroidx/camera/core/resolutionselector/ResolutionFilter;
    .locals 1
    .param p1, "preferredSize"    # Landroid/util/Size;

    .line 25
    new-instance v0, Lio/flutter/plugins/camerax/ResolutionFilterProxyApi$1;

    invoke-direct {v0, p0, p1}, Lio/flutter/plugins/camerax/ResolutionFilterProxyApi$1;-><init>(Lio/flutter/plugins/camerax/ResolutionFilterProxyApi;Landroid/util/Size;)V

    return-object v0
.end method
