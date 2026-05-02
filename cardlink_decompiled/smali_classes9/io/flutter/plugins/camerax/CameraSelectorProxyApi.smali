.class Lio/flutter/plugins/camerax/CameraSelectorProxyApi;
.super Lio/flutter/plugins/camerax/PigeonApiCameraSelector;
.source "CameraSelectorProxyApi.java"


# direct methods
.method constructor <init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V
    .locals 0
    .param p1, "pigeonRegistrar"    # Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    .line 22
    invoke-direct {p0, p1}, Lio/flutter/plugins/camerax/PigeonApiCameraSelector;-><init>(Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;)V

    .line 23
    return-void
.end method

.method static synthetic lambda$pigeon_defaultConstructor$0(Landroidx/camera/core/CameraInfo;Ljava/util/List;)Ljava/util/List;
    .locals 1
    .param p0, "cameraInfoForFilter"    # Landroidx/camera/core/CameraInfo;
    .param p1, "cameraInfos"    # Ljava/util/List;

    .line 48
    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public defaultBackCamera()Landroidx/camera/core/CameraSelector;
    .locals 1

    .line 56
    sget-object v0, Landroidx/camera/core/CameraSelector;->DEFAULT_BACK_CAMERA:Landroidx/camera/core/CameraSelector;

    return-object v0
.end method

.method public defaultFrontCamera()Landroidx/camera/core/CameraSelector;
    .locals 1

    .line 62
    sget-object v0, Landroidx/camera/core/CameraSelector;->DEFAULT_FRONT_CAMERA:Landroidx/camera/core/CameraSelector;

    return-object v0
.end method

.method public filter(Landroidx/camera/core/CameraSelector;Ljava/util/List;)Ljava/util/List;
    .locals 1
    .param p1, "pigeonInstance"    # Landroidx/camera/core/CameraSelector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/camera/core/CameraSelector;",
            "Ljava/util/List<",
            "+",
            "Landroidx/camera/core/CameraInfo;",
            ">;)",
            "Ljava/util/List<",
            "Landroidx/camera/core/CameraInfo;",
            ">;"
        }
    .end annotation

    .line 71
    .local p2, "cameraInfos":Ljava/util/List;, "Ljava/util/List<+Landroidx/camera/core/CameraInfo;>;"
    invoke-virtual {p1, p2}, Landroidx/camera/core/CameraSelector;->filter(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public pigeon_defaultConstructor(Lio/flutter/plugins/camerax/LensFacing;Landroidx/camera/core/CameraInfo;)Landroidx/camera/core/CameraSelector;
    .locals 3
    .param p1, "requireLensFacing"    # Lio/flutter/plugins/camerax/LensFacing;
    .param p2, "cameraInfoForFilter"    # Landroidx/camera/core/CameraInfo;

    .line 30
    new-instance v0, Landroidx/camera/core/CameraSelector$Builder;

    invoke-direct {v0}, Landroidx/camera/core/CameraSelector$Builder;-><init>()V

    .line 31
    .local v0, "builder":Landroidx/camera/core/CameraSelector$Builder;
    if-eqz p1, :cond_0

    .line 32
    sget-object v1, Lio/flutter/plugins/camerax/CameraSelectorProxyApi$1;->$SwitchMap$io$flutter$plugins$camerax$LensFacing:[I

    invoke-virtual {p1}, Lio/flutter/plugins/camerax/LensFacing;->ordinal()I

    move-result v2

    aget v1, v1, v2

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    .line 43
    :pswitch_0
    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroidx/camera/core/CameraSelector$Builder;->requireLensFacing(I)Landroidx/camera/core/CameraSelector$Builder;

    goto :goto_0

    .line 40
    :pswitch_1
    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroidx/camera/core/CameraSelector$Builder;->requireLensFacing(I)Landroidx/camera/core/CameraSelector$Builder;

    .line 41
    goto :goto_0

    .line 37
    :pswitch_2
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroidx/camera/core/CameraSelector$Builder;->requireLensFacing(I)Landroidx/camera/core/CameraSelector$Builder;

    .line 38
    goto :goto_0

    .line 34
    :pswitch_3
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroidx/camera/core/CameraSelector$Builder;->requireLensFacing(I)Landroidx/camera/core/CameraSelector$Builder;

    .line 35
    nop

    .line 47
    :cond_0
    :goto_0
    if-eqz p2, :cond_1

    .line 48
    new-instance v1, Lio/flutter/plugins/camerax/CameraSelectorProxyApi$$ExternalSyntheticLambda0;

    invoke-direct {v1, p2}, Lio/flutter/plugins/camerax/CameraSelectorProxyApi$$ExternalSyntheticLambda0;-><init>(Landroidx/camera/core/CameraInfo;)V

    invoke-virtual {v0, v1}, Landroidx/camera/core/CameraSelector$Builder;->addCameraFilter(Landroidx/camera/core/CameraFilter;)Landroidx/camera/core/CameraSelector$Builder;

    .line 50
    :cond_1
    invoke-virtual {v0}, Landroidx/camera/core/CameraSelector$Builder;->build()Landroidx/camera/core/CameraSelector;

    move-result-object v1

    return-object v1

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
