.class Lio/flutter/plugins/camerax/FallbackStrategyProxyApi;
.super Lio/flutter/plugins/camerax/PigeonApiFallbackStrategy;
.source "FallbackStrategyProxyApi.java"


# direct methods
.method constructor <init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V
    .locals 0
    .param p1, "pigeonRegistrar"    # Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    .line 18
    invoke-direct {p0, p1}, Lio/flutter/plugins/camerax/PigeonApiFallbackStrategy;-><init>(Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;)V

    .line 19
    return-void
.end method


# virtual methods
.method getNativeQuality(Lio/flutter/plugins/camerax/VideoQuality;)Landroidx/camera/video/Quality;
    .locals 3
    .param p1, "quality"    # Lio/flutter/plugins/camerax/VideoQuality;

    .line 46
    sget-object v0, Lio/flutter/plugins/camerax/FallbackStrategyProxyApi$1;->$SwitchMap$io$flutter$plugins$camerax$VideoQuality:[I

    invoke-virtual {p1}, Lio/flutter/plugins/camerax/VideoQuality;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    .line 61
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "VideoQuality "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " is unhandled by FallbackStrategyProxyApi."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 58
    :pswitch_0
    sget-object v0, Landroidx/camera/video/Quality;->HIGHEST:Landroidx/camera/video/Quality;

    return-object v0

    .line 56
    :pswitch_1
    sget-object v0, Landroidx/camera/video/Quality;->LOWEST:Landroidx/camera/video/Quality;

    return-object v0

    .line 54
    :pswitch_2
    sget-object v0, Landroidx/camera/video/Quality;->UHD:Landroidx/camera/video/Quality;

    return-object v0

    .line 52
    :pswitch_3
    sget-object v0, Landroidx/camera/video/Quality;->FHD:Landroidx/camera/video/Quality;

    return-object v0

    .line 50
    :pswitch_4
    sget-object v0, Landroidx/camera/video/Quality;->HD:Landroidx/camera/video/Quality;

    return-object v0

    .line 48
    :pswitch_5
    sget-object v0, Landroidx/camera/video/Quality;->SD:Landroidx/camera/video/Quality;

    return-object v0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public higherQualityOrLowerThan(Lio/flutter/plugins/camerax/VideoQuality;)Landroidx/camera/video/FallbackStrategy;
    .locals 1
    .param p1, "quality"    # Lio/flutter/plugins/camerax/VideoQuality;

    .line 24
    invoke-virtual {p0, p1}, Lio/flutter/plugins/camerax/FallbackStrategyProxyApi;->getNativeQuality(Lio/flutter/plugins/camerax/VideoQuality;)Landroidx/camera/video/Quality;

    move-result-object v0

    invoke-static {v0}, Landroidx/camera/video/FallbackStrategy;->higherQualityOrLowerThan(Landroidx/camera/video/Quality;)Landroidx/camera/video/FallbackStrategy;

    move-result-object v0

    return-object v0
.end method

.method public higherQualityThan(Lio/flutter/plugins/camerax/VideoQuality;)Landroidx/camera/video/FallbackStrategy;
    .locals 1
    .param p1, "quality"    # Lio/flutter/plugins/camerax/VideoQuality;

    .line 30
    invoke-virtual {p0, p1}, Lio/flutter/plugins/camerax/FallbackStrategyProxyApi;->getNativeQuality(Lio/flutter/plugins/camerax/VideoQuality;)Landroidx/camera/video/Quality;

    move-result-object v0

    invoke-static {v0}, Landroidx/camera/video/FallbackStrategy;->higherQualityThan(Landroidx/camera/video/Quality;)Landroidx/camera/video/FallbackStrategy;

    move-result-object v0

    return-object v0
.end method

.method public lowerQualityOrHigherThan(Lio/flutter/plugins/camerax/VideoQuality;)Landroidx/camera/video/FallbackStrategy;
    .locals 1
    .param p1, "quality"    # Lio/flutter/plugins/camerax/VideoQuality;

    .line 36
    invoke-virtual {p0, p1}, Lio/flutter/plugins/camerax/FallbackStrategyProxyApi;->getNativeQuality(Lio/flutter/plugins/camerax/VideoQuality;)Landroidx/camera/video/Quality;

    move-result-object v0

    invoke-static {v0}, Landroidx/camera/video/FallbackStrategy;->lowerQualityOrHigherThan(Landroidx/camera/video/Quality;)Landroidx/camera/video/FallbackStrategy;

    move-result-object v0

    return-object v0
.end method

.method public lowerQualityThan(Lio/flutter/plugins/camerax/VideoQuality;)Landroidx/camera/video/FallbackStrategy;
    .locals 1
    .param p1, "quality"    # Lio/flutter/plugins/camerax/VideoQuality;

    .line 42
    invoke-virtual {p0, p1}, Lio/flutter/plugins/camerax/FallbackStrategyProxyApi;->getNativeQuality(Lio/flutter/plugins/camerax/VideoQuality;)Landroidx/camera/video/Quality;

    move-result-object v0

    invoke-static {v0}, Landroidx/camera/video/FallbackStrategy;->lowerQualityThan(Landroidx/camera/video/Quality;)Landroidx/camera/video/FallbackStrategy;

    move-result-object v0

    return-object v0
.end method
