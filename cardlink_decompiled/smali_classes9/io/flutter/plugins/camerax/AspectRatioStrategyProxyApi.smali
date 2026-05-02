.class Lio/flutter/plugins/camerax/AspectRatioStrategyProxyApi;
.super Lio/flutter/plugins/camerax/PigeonApiAspectRatioStrategy;
.source "AspectRatioStrategyProxyApi.java"


# direct methods
.method constructor <init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V
    .locals 0
    .param p1, "pigeonRegistrar"    # Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    .line 17
    invoke-direct {p0, p1}, Lio/flutter/plugins/camerax/PigeonApiAspectRatioStrategy;-><init>(Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;)V

    .line 18
    return-void
.end method


# virtual methods
.method public getFallbackRule(Landroidx/camera/core/resolutionselector/AspectRatioStrategy;)Lio/flutter/plugins/camerax/AspectRatioStrategyFallbackRule;
    .locals 1
    .param p1, "pigeonInstance"    # Landroidx/camera/core/resolutionselector/AspectRatioStrategy;

    .line 73
    invoke-virtual {p1}, Landroidx/camera/core/resolutionselector/AspectRatioStrategy;->getFallbackRule()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    .line 79
    sget-object v0, Lio/flutter/plugins/camerax/AspectRatioStrategyFallbackRule;->UNKNOWN:Lio/flutter/plugins/camerax/AspectRatioStrategyFallbackRule;

    return-object v0

    .line 75
    :pswitch_0
    sget-object v0, Lio/flutter/plugins/camerax/AspectRatioStrategyFallbackRule;->AUTO:Lio/flutter/plugins/camerax/AspectRatioStrategyFallbackRule;

    return-object v0

    .line 77
    :pswitch_1
    sget-object v0, Lio/flutter/plugins/camerax/AspectRatioStrategyFallbackRule;->NONE:Lio/flutter/plugins/camerax/AspectRatioStrategyFallbackRule;

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public getPreferredAspectRatio(Landroidx/camera/core/resolutionselector/AspectRatioStrategy;)Lio/flutter/plugins/camerax/AspectRatio;
    .locals 1
    .param p1, "pigeonInstance"    # Landroidx/camera/core/resolutionselector/AspectRatioStrategy;

    .line 86
    invoke-virtual {p1}, Landroidx/camera/core/resolutionselector/AspectRatioStrategy;->getPreferredAspectRatio()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    .line 94
    sget-object v0, Lio/flutter/plugins/camerax/AspectRatio;->UNKNOWN:Lio/flutter/plugins/camerax/AspectRatio;

    return-object v0

    .line 88
    :pswitch_0
    sget-object v0, Lio/flutter/plugins/camerax/AspectRatio;->RATIO16TO9:Lio/flutter/plugins/camerax/AspectRatio;

    return-object v0

    .line 90
    :pswitch_1
    sget-object v0, Lio/flutter/plugins/camerax/AspectRatio;->RATIO4TO3:Lio/flutter/plugins/camerax/AspectRatio;

    return-object v0

    .line 92
    :pswitch_2
    sget-object v0, Lio/flutter/plugins/camerax/AspectRatio;->RATIO_DEFAULT:Lio/flutter/plugins/camerax/AspectRatio;

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch -0x1
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public pigeon_defaultConstructor(Lio/flutter/plugins/camerax/AspectRatio;Lio/flutter/plugins/camerax/AspectRatioStrategyFallbackRule;)Landroidx/camera/core/resolutionselector/AspectRatioStrategy;
    .locals 4
    .param p1, "preferredAspectRatio"    # Lio/flutter/plugins/camerax/AspectRatio;
    .param p2, "fallbackRule"    # Lio/flutter/plugins/camerax/AspectRatioStrategyFallbackRule;

    .line 25
    const/4 v0, -0x2

    .line 26
    .local v0, "nativeAspectRatio":I
    sget-object v1, Lio/flutter/plugins/camerax/AspectRatioStrategyProxyApi$1;->$SwitchMap$io$flutter$plugins$camerax$AspectRatio:[I

    invoke-virtual {p1}, Lio/flutter/plugins/camerax/AspectRatio;->ordinal()I

    move-result v2

    aget v1, v1, v2

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    .line 34
    :pswitch_0
    const/4 v0, -0x1

    .line 35
    goto :goto_0

    .line 31
    :pswitch_1
    const/4 v0, 0x0

    .line 32
    goto :goto_0

    .line 28
    :pswitch_2
    const/4 v0, 0x1

    .line 29
    nop

    .line 41
    :goto_0
    const/4 v1, -0x1

    .line 42
    .local v1, "nativeFallbackRule":I
    sget-object v2, Lio/flutter/plugins/camerax/AspectRatioStrategyProxyApi$1;->$SwitchMap$io$flutter$plugins$camerax$AspectRatioStrategyFallbackRule:[I

    invoke-virtual {p2}, Lio/flutter/plugins/camerax/AspectRatioStrategyFallbackRule;->ordinal()I

    move-result v3

    aget v2, v2, v3

    packed-switch v2, :pswitch_data_1

    goto :goto_1

    .line 47
    :pswitch_3
    const/4 v1, 0x0

    .line 48
    goto :goto_1

    .line 44
    :pswitch_4
    const/4 v1, 0x1

    .line 45
    nop

    .line 54
    :goto_1
    new-instance v2, Landroidx/camera/core/resolutionselector/AspectRatioStrategy;

    invoke-direct {v2, v0, v1}, Landroidx/camera/core/resolutionselector/AspectRatioStrategy;-><init>(II)V

    return-object v2

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x1
        :pswitch_4
        :pswitch_3
    .end packed-switch
.end method

.method public ratio_16_9FallbackAutoStrategy()Landroidx/camera/core/resolutionselector/AspectRatioStrategy;
    .locals 1

    .line 60
    sget-object v0, Landroidx/camera/core/resolutionselector/AspectRatioStrategy;->RATIO_16_9_FALLBACK_AUTO_STRATEGY:Landroidx/camera/core/resolutionselector/AspectRatioStrategy;

    return-object v0
.end method

.method public ratio_4_3FallbackAutoStrategy()Landroidx/camera/core/resolutionselector/AspectRatioStrategy;
    .locals 1

    .line 66
    sget-object v0, Landroidx/camera/core/resolutionselector/AspectRatioStrategy;->RATIO_4_3_FALLBACK_AUTO_STRATEGY:Landroidx/camera/core/resolutionselector/AspectRatioStrategy;

    return-object v0
.end method
