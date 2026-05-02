.class Lio/flutter/plugins/camerax/ResolutionSelectorProxyApi;
.super Lio/flutter/plugins/camerax/PigeonApiResolutionSelector;
.source "ResolutionSelectorProxyApi.java"


# direct methods
.method constructor <init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V
    .locals 0
    .param p1, "pigeonRegistrar"    # Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    .line 21
    invoke-direct {p0, p1}, Lio/flutter/plugins/camerax/PigeonApiResolutionSelector;-><init>(Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;)V

    .line 22
    return-void
.end method


# virtual methods
.method public getAspectRatioStrategy(Landroidx/camera/core/resolutionselector/ResolutionSelector;)Landroidx/camera/core/resolutionselector/AspectRatioStrategy;
    .locals 1
    .param p1, "pigeonInstance"    # Landroidx/camera/core/resolutionselector/ResolutionSelector;

    .line 58
    invoke-virtual {p1}, Landroidx/camera/core/resolutionselector/ResolutionSelector;->getAspectRatioStrategy()Landroidx/camera/core/resolutionselector/AspectRatioStrategy;

    move-result-object v0

    return-object v0
.end method

.method public pigeon_defaultConstructor(Landroidx/camera/core/resolutionselector/ResolutionFilter;Landroidx/camera/core/resolutionselector/ResolutionStrategy;Landroidx/camera/core/resolutionselector/AspectRatioStrategy;)Landroidx/camera/core/resolutionselector/ResolutionSelector;
    .locals 2
    .param p1, "resolutionFilter"    # Landroidx/camera/core/resolutionselector/ResolutionFilter;
    .param p2, "resolutionStrategy"    # Landroidx/camera/core/resolutionselector/ResolutionStrategy;
    .param p3, "aspectRatioStrategy"    # Landroidx/camera/core/resolutionselector/AspectRatioStrategy;

    .line 30
    new-instance v0, Landroidx/camera/core/resolutionselector/ResolutionSelector$Builder;

    invoke-direct {v0}, Landroidx/camera/core/resolutionselector/ResolutionSelector$Builder;-><init>()V

    .line 31
    .local v0, "builder":Landroidx/camera/core/resolutionselector/ResolutionSelector$Builder;
    if-eqz p3, :cond_0

    .line 32
    invoke-virtual {v0, p3}, Landroidx/camera/core/resolutionselector/ResolutionSelector$Builder;->setAspectRatioStrategy(Landroidx/camera/core/resolutionselector/AspectRatioStrategy;)Landroidx/camera/core/resolutionselector/ResolutionSelector$Builder;

    .line 34
    :cond_0
    if-eqz p2, :cond_1

    .line 35
    invoke-virtual {v0, p2}, Landroidx/camera/core/resolutionselector/ResolutionSelector$Builder;->setResolutionStrategy(Landroidx/camera/core/resolutionselector/ResolutionStrategy;)Landroidx/camera/core/resolutionselector/ResolutionSelector$Builder;

    .line 37
    :cond_1
    if-eqz p1, :cond_2

    .line 38
    invoke-virtual {v0, p1}, Landroidx/camera/core/resolutionselector/ResolutionSelector$Builder;->setResolutionFilter(Landroidx/camera/core/resolutionselector/ResolutionFilter;)Landroidx/camera/core/resolutionselector/ResolutionSelector$Builder;

    .line 40
    :cond_2
    invoke-virtual {v0}, Landroidx/camera/core/resolutionselector/ResolutionSelector$Builder;->build()Landroidx/camera/core/resolutionselector/ResolutionSelector;

    move-result-object v1

    return-object v1
.end method

.method public resolutionFilter(Landroidx/camera/core/resolutionselector/ResolutionSelector;)Landroidx/camera/core/resolutionselector/ResolutionFilter;
    .locals 1
    .param p1, "pigeonInstance"    # Landroidx/camera/core/resolutionselector/ResolutionSelector;

    .line 46
    invoke-virtual {p1}, Landroidx/camera/core/resolutionselector/ResolutionSelector;->getResolutionFilter()Landroidx/camera/core/resolutionselector/ResolutionFilter;

    move-result-object v0

    return-object v0
.end method

.method public resolutionStrategy(Landroidx/camera/core/resolutionselector/ResolutionSelector;)Landroidx/camera/core/resolutionselector/ResolutionStrategy;
    .locals 1
    .param p1, "pigeonInstance"    # Landroidx/camera/core/resolutionselector/ResolutionSelector;

    .line 52
    invoke-virtual {p1}, Landroidx/camera/core/resolutionselector/ResolutionSelector;->getResolutionStrategy()Landroidx/camera/core/resolutionselector/ResolutionStrategy;

    move-result-object v0

    return-object v0
.end method
