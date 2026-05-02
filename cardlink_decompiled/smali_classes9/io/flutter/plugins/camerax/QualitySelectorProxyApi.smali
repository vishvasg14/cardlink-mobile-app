.class Lio/flutter/plugins/camerax/QualitySelectorProxyApi;
.super Lio/flutter/plugins/camerax/PigeonApiQualitySelector;
.source "QualitySelectorProxyApi.java"


# direct methods
.method constructor <init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V
    .locals 0
    .param p1, "pigeonRegistrar"    # Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    .line 24
    invoke-direct {p0, p1}, Lio/flutter/plugins/camerax/PigeonApiQualitySelector;-><init>(Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;)V

    .line 25
    return-void
.end method


# virtual methods
.method public from(Lio/flutter/plugins/camerax/VideoQuality;Landroidx/camera/video/FallbackStrategy;)Landroidx/camera/video/QualitySelector;
    .locals 1
    .param p1, "quality"    # Lio/flutter/plugins/camerax/VideoQuality;
    .param p2, "fallbackStrategy"    # Landroidx/camera/video/FallbackStrategy;

    .line 31
    if-nez p2, :cond_0

    .line 32
    invoke-virtual {p0, p1}, Lio/flutter/plugins/camerax/QualitySelectorProxyApi;->getNativeQuality(Lio/flutter/plugins/camerax/VideoQuality;)Landroidx/camera/video/Quality;

    move-result-object v0

    invoke-static {v0}, Landroidx/camera/video/QualitySelector;->from(Landroidx/camera/video/Quality;)Landroidx/camera/video/QualitySelector;

    move-result-object v0

    return-object v0

    .line 35
    :cond_0
    invoke-virtual {p0, p1}, Lio/flutter/plugins/camerax/QualitySelectorProxyApi;->getNativeQuality(Lio/flutter/plugins/camerax/VideoQuality;)Landroidx/camera/video/Quality;

    move-result-object v0

    invoke-static {v0, p2}, Landroidx/camera/video/QualitySelector;->from(Landroidx/camera/video/Quality;Landroidx/camera/video/FallbackStrategy;)Landroidx/camera/video/QualitySelector;

    move-result-object v0

    return-object v0
.end method

.method public fromOrderedList(Ljava/util/List;Landroidx/camera/video/FallbackStrategy;)Landroidx/camera/video/QualitySelector;
    .locals 4
    .param p2, "fallbackStrategy"    # Landroidx/camera/video/FallbackStrategy;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Lio/flutter/plugins/camerax/VideoQuality;",
            ">;",
            "Landroidx/camera/video/FallbackStrategy;",
            ")",
            "Landroidx/camera/video/QualitySelector;"
        }
    .end annotation

    .line 43
    .local p1, "qualities":Ljava/util/List;, "Ljava/util/List<+Lio/flutter/plugins/camerax/VideoQuality;>;"
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 44
    .local v0, "nativeQualities":Ljava/util/List;, "Ljava/util/List<Landroidx/camera/video/Quality;>;"
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/flutter/plugins/camerax/VideoQuality;

    .line 45
    .local v2, "quality":Lio/flutter/plugins/camerax/VideoQuality;
    invoke-virtual {p0, v2}, Lio/flutter/plugins/camerax/QualitySelectorProxyApi;->getNativeQuality(Lio/flutter/plugins/camerax/VideoQuality;)Landroidx/camera/video/Quality;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 46
    .end local v2    # "quality":Lio/flutter/plugins/camerax/VideoQuality;
    goto :goto_0

    .line 48
    :cond_0
    if-nez p2, :cond_1

    .line 49
    invoke-static {v0}, Landroidx/camera/video/QualitySelector;->fromOrderedList(Ljava/util/List;)Landroidx/camera/video/QualitySelector;

    move-result-object v1

    return-object v1

    .line 52
    :cond_1
    invoke-static {v0, p2}, Landroidx/camera/video/QualitySelector;->fromOrderedList(Ljava/util/List;Landroidx/camera/video/FallbackStrategy;)Landroidx/camera/video/QualitySelector;

    move-result-object v1

    return-object v1
.end method

.method getNativeQuality(Lio/flutter/plugins/camerax/VideoQuality;)Landroidx/camera/video/Quality;
    .locals 3
    .param p1, "quality"    # Lio/flutter/plugins/camerax/VideoQuality;

    .line 62
    sget-object v0, Lio/flutter/plugins/camerax/QualitySelectorProxyApi$1;->$SwitchMap$io$flutter$plugins$camerax$VideoQuality:[I

    invoke-virtual {p1}, Lio/flutter/plugins/camerax/VideoQuality;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    .line 77
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "VideoQuality "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " is unhandled by QualitySelectorProxyApi."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 74
    :pswitch_0
    sget-object v0, Landroidx/camera/video/Quality;->HIGHEST:Landroidx/camera/video/Quality;

    return-object v0

    .line 72
    :pswitch_1
    sget-object v0, Landroidx/camera/video/Quality;->LOWEST:Landroidx/camera/video/Quality;

    return-object v0

    .line 70
    :pswitch_2
    sget-object v0, Landroidx/camera/video/Quality;->UHD:Landroidx/camera/video/Quality;

    return-object v0

    .line 68
    :pswitch_3
    sget-object v0, Landroidx/camera/video/Quality;->FHD:Landroidx/camera/video/Quality;

    return-object v0

    .line 66
    :pswitch_4
    sget-object v0, Landroidx/camera/video/Quality;->HD:Landroidx/camera/video/Quality;

    return-object v0

    .line 64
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

.method public getResolution(Landroidx/camera/core/CameraInfo;Lio/flutter/plugins/camerax/VideoQuality;)Landroid/util/Size;
    .locals 1
    .param p1, "cameraInfo"    # Landroidx/camera/core/CameraInfo;
    .param p2, "quality"    # Lio/flutter/plugins/camerax/VideoQuality;

    .line 58
    invoke-virtual {p0, p2}, Lio/flutter/plugins/camerax/QualitySelectorProxyApi;->getNativeQuality(Lio/flutter/plugins/camerax/VideoQuality;)Landroidx/camera/video/Quality;

    move-result-object v0

    invoke-static {p1, v0}, Landroidx/camera/video/QualitySelector;->getResolution(Landroidx/camera/core/CameraInfo;Landroidx/camera/video/Quality;)Landroid/util/Size;

    move-result-object v0

    return-object v0
.end method
