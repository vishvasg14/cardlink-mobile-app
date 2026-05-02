.class Lio/flutter/plugins/camerax/ResolutionStrategyProxyApi;
.super Lio/flutter/plugins/camerax/PigeonApiResolutionStrategy;
.source "ResolutionStrategyProxyApi.java"


# direct methods
.method constructor <init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V
    .locals 0
    .param p1, "pigeonRegistrar"    # Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    .line 19
    invoke-direct {p0, p1}, Lio/flutter/plugins/camerax/PigeonApiResolutionStrategy;-><init>(Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;)V

    .line 20
    return-void
.end method


# virtual methods
.method public getBoundSize(Landroidx/camera/core/resolutionselector/ResolutionStrategy;)Landroid/util/Size;
    .locals 1
    .param p1, "pigeonInstance"    # Landroidx/camera/core/resolutionselector/ResolutionStrategy;

    .line 59
    invoke-virtual {p1}, Landroidx/camera/core/resolutionselector/ResolutionStrategy;->getBoundSize()Landroid/util/Size;

    move-result-object v0

    return-object v0
.end method

.method public getFallbackRule(Landroidx/camera/core/resolutionselector/ResolutionStrategy;)Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;
    .locals 1
    .param p1, "pigeonInstance"    # Landroidx/camera/core/resolutionselector/ResolutionStrategy;

    .line 66
    invoke-virtual {p1}, Landroidx/camera/core/resolutionselector/ResolutionStrategy;->getFallbackRule()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    .line 78
    sget-object v0, Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;->UNKNOWN:Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;

    return-object v0

    .line 72
    :pswitch_0
    sget-object v0, Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;->CLOSEST_LOWER:Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;

    return-object v0

    .line 74
    :pswitch_1
    sget-object v0, Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;->CLOSEST_LOWER_THEN_HIGHER:Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;

    return-object v0

    .line 68
    :pswitch_2
    sget-object v0, Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;->CLOSEST_HIGHER:Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;

    return-object v0

    .line 70
    :pswitch_3
    sget-object v0, Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;->CLOSEST_HIGHER_THEN_LOWER:Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;

    return-object v0

    .line 76
    :pswitch_4
    sget-object v0, Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;->NONE:Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public highestAvailableStrategy()Landroidx/camera/core/resolutionselector/ResolutionStrategy;
    .locals 1

    .line 53
    sget-object v0, Landroidx/camera/core/resolutionselector/ResolutionStrategy;->HIGHEST_AVAILABLE_STRATEGY:Landroidx/camera/core/resolutionselector/ResolutionStrategy;

    return-object v0
.end method

.method public pigeon_defaultConstructor(Landroid/util/Size;Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;)Landroidx/camera/core/resolutionselector/ResolutionStrategy;
    .locals 3
    .param p1, "boundSize"    # Landroid/util/Size;
    .param p2, "fallbackRule"    # Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;

    .line 26
    const/4 v0, -0x1

    .line 27
    .local v0, "nativeFallbackRule":I
    sget-object v1, Lio/flutter/plugins/camerax/ResolutionStrategyProxyApi$1;->$SwitchMap$io$flutter$plugins$camerax$ResolutionStrategyFallbackRule:[I

    invoke-virtual {p2}, Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;->ordinal()I

    move-result v2

    aget v1, v1, v2

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    .line 41
    :pswitch_0
    const/4 v0, 0x0

    .line 42
    goto :goto_0

    .line 38
    :pswitch_1
    const/4 v0, 0x3

    .line 39
    goto :goto_0

    .line 35
    :pswitch_2
    const/4 v0, 0x4

    .line 36
    goto :goto_0

    .line 32
    :pswitch_3
    const/4 v0, 0x1

    .line 33
    goto :goto_0

    .line 29
    :pswitch_4
    const/4 v0, 0x2

    .line 30
    nop

    .line 47
    :goto_0
    new-instance v1, Landroidx/camera/core/resolutionselector/ResolutionStrategy;

    invoke-direct {v1, p1, v0}, Landroidx/camera/core/resolutionselector/ResolutionStrategy;-><init>(Landroid/util/Size;I)V

    return-object v1

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
