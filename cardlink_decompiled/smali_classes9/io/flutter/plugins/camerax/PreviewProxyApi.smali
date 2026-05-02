.class Lio/flutter/plugins/camerax/PreviewProxyApi;
.super Lio/flutter/plugins/camerax/PigeonApiPreview;
.source "PreviewProxyApi.java"


# instance fields
.field private final surfaceProducers:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroidx/camera/core/Preview;",
            "Lio/flutter/view/TextureRegistry$SurfaceProducer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$LNhFazEG3lEb8C_i9AeF9_9ysWQ(Lio/flutter/plugins/camerax/PreviewProxyApi;Landroid/view/Surface;Lio/flutter/plugins/camerax/SystemServicesManager;Landroidx/camera/core/SurfaceRequest$Result;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lio/flutter/plugins/camerax/PreviewProxyApi;->lambda$createSurfaceProvider$0(Landroid/view/Surface;Lio/flutter/plugins/camerax/SystemServicesManager;Landroidx/camera/core/SurfaceRequest$Result;)V

    return-void
.end method

.method public static synthetic $r8$lambda$v6JH7hlCXeY-6eQ0XFQiaUmaViQ(Lio/flutter/plugins/camerax/PreviewProxyApi;Lio/flutter/view/TextureRegistry$SurfaceProducer;Lio/flutter/plugins/camerax/SystemServicesManager;Landroidx/camera/core/SurfaceRequest;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lio/flutter/plugins/camerax/PreviewProxyApi;->lambda$createSurfaceProvider$1(Lio/flutter/view/TextureRegistry$SurfaceProducer;Lio/flutter/plugins/camerax/SystemServicesManager;Landroidx/camera/core/SurfaceRequest;)V

    return-void
.end method

.method constructor <init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V
    .locals 1
    .param p1, "pigeonRegistrar"    # Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    .line 34
    invoke-direct {p0, p1}, Lio/flutter/plugins/camerax/PigeonApiPreview;-><init>(Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;)V

    .line 31
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lio/flutter/plugins/camerax/PreviewProxyApi;->surfaceProducers:Ljava/util/Map;

    .line 35
    return-void
.end method

.method private synthetic lambda$createSurfaceProvider$0(Landroid/view/Surface;Lio/flutter/plugins/camerax/SystemServicesManager;Landroidx/camera/core/SurfaceRequest$Result;)V
    .locals 2
    .param p1, "flutterSurface"    # Landroid/view/Surface;
    .param p2, "systemServicesManager"    # Lio/flutter/plugins/camerax/SystemServicesManager;
    .param p3, "result"    # Landroidx/camera/core/SurfaceRequest$Result;

    .line 150
    invoke-virtual {p1}, Landroid/view/Surface;->release()V

    .line 151
    invoke-virtual {p3}, Landroidx/camera/core/SurfaceRequest$Result;->getResultCode()I

    move-result v0

    .line 152
    .local v0, "resultCode":I
    packed-switch v0, :pswitch_data_0

    .line 161
    :pswitch_0
    invoke-virtual {p0, v0}, Lio/flutter/plugins/camerax/PreviewProxyApi;->getProvideSurfaceErrorDescription(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Lio/flutter/plugins/camerax/SystemServicesManager;->onCameraError(Ljava/lang/String;)V

    goto :goto_0

    .line 158
    :pswitch_1
    nop

    .line 163
    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_1
        :pswitch_1
    .end packed-switch
.end method

.method private synthetic lambda$createSurfaceProvider$1(Lio/flutter/view/TextureRegistry$SurfaceProducer;Lio/flutter/plugins/camerax/SystemServicesManager;Landroidx/camera/core/SurfaceRequest;)V
    .locals 3
    .param p1, "surfaceProducer"    # Lio/flutter/view/TextureRegistry$SurfaceProducer;
    .param p2, "systemServicesManager"    # Lio/flutter/plugins/camerax/SystemServicesManager;
    .param p3, "request"    # Landroidx/camera/core/SurfaceRequest;

    .line 122
    new-instance v0, Lio/flutter/plugins/camerax/PreviewProxyApi$1;

    invoke-direct {v0, p0, p3}, Lio/flutter/plugins/camerax/PreviewProxyApi$1;-><init>(Lio/flutter/plugins/camerax/PreviewProxyApi;Landroidx/camera/core/SurfaceRequest;)V

    invoke-interface {p1, v0}, Lio/flutter/view/TextureRegistry$SurfaceProducer;->setCallback(Lio/flutter/view/TextureRegistry$SurfaceProducer$Callback;)V

    .line 139
    nop

    .line 140
    invoke-virtual {p3}, Landroidx/camera/core/SurfaceRequest;->getResolution()Landroid/util/Size;

    move-result-object v0

    invoke-virtual {v0}, Landroid/util/Size;->getWidth()I

    move-result v0

    invoke-virtual {p3}, Landroidx/camera/core/SurfaceRequest;->getResolution()Landroid/util/Size;

    move-result-object v1

    invoke-virtual {v1}, Landroid/util/Size;->getHeight()I

    move-result v1

    .line 139
    invoke-interface {p1, v0, v1}, Lio/flutter/view/TextureRegistry$SurfaceProducer;->setSize(II)V

    .line 141
    invoke-interface {p1}, Lio/flutter/view/TextureRegistry$SurfaceProducer;->getForcedNewSurface()Landroid/view/Surface;

    move-result-object v0

    .line 142
    .local v0, "flutterSurface":Landroid/view/Surface;
    nop

    .line 144
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    new-instance v2, Lio/flutter/plugins/camerax/PreviewProxyApi$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v0, p2}, Lio/flutter/plugins/camerax/PreviewProxyApi$$ExternalSyntheticLambda0;-><init>(Lio/flutter/plugins/camerax/PreviewProxyApi;Landroid/view/Surface;Lio/flutter/plugins/camerax/SystemServicesManager;)V

    .line 142
    invoke-virtual {p3, v0, v1, v2}, Landroidx/camera/core/SurfaceRequest;->provideSurface(Landroid/view/Surface;Ljava/util/concurrent/Executor;Landroidx/core/util/Consumer;)V

    .line 164
    return-void
.end method


# virtual methods
.method createSurfaceProvider(Lio/flutter/view/TextureRegistry$SurfaceProducer;Lio/flutter/plugins/camerax/SystemServicesManager;)Landroidx/camera/core/Preview$SurfaceProvider;
    .locals 1
    .param p1, "surfaceProducer"    # Lio/flutter/view/TextureRegistry$SurfaceProducer;
    .param p2, "systemServicesManager"    # Lio/flutter/plugins/camerax/SystemServicesManager;

    .line 119
    new-instance v0, Lio/flutter/plugins/camerax/PreviewProxyApi$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p1, p2}, Lio/flutter/plugins/camerax/PreviewProxyApi$$ExternalSyntheticLambda1;-><init>(Lio/flutter/plugins/camerax/PreviewProxyApi;Lio/flutter/view/TextureRegistry$SurfaceProducer;Lio/flutter/plugins/camerax/SystemServicesManager;)V

    return-object v0
.end method

.method public bridge synthetic getPigeonRegistrar()Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;
    .locals 1

    .line 29
    invoke-virtual {p0}, Lio/flutter/plugins/camerax/PreviewProxyApi;->getPigeonRegistrar()Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    move-result-object v0

    return-object v0
.end method

.method public getPigeonRegistrar()Lio/flutter/plugins/camerax/ProxyApiRegistrar;
    .locals 1

    .line 40
    invoke-super {p0}, Lio/flutter/plugins/camerax/PigeonApiPreview;->getPigeonRegistrar()Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;

    move-result-object v0

    check-cast v0, Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    return-object v0
.end method

.method getProvideSurfaceErrorDescription(I)Ljava/lang/String;
    .locals 2
    .param p1, "resultCode"    # I

    .line 172
    const/4 v0, 0x2

    if-ne p1, v0, :cond_0

    .line 173
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ": Provided surface could not be used by the camera."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 175
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ": Attempt to provide a surface resulted with unrecognizable code."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getResolutionInfo(Landroidx/camera/core/Preview;)Landroidx/camera/core/ResolutionInfo;
    .locals 1
    .param p1, "pigeonInstance"    # Landroidx/camera/core/Preview;

    .line 107
    invoke-virtual {p1}, Landroidx/camera/core/Preview;->getResolutionInfo()Landroidx/camera/core/ResolutionInfo;

    move-result-object v0

    return-object v0
.end method

.method public pigeon_defaultConstructor(Landroidx/camera/core/resolutionselector/ResolutionSelector;Ljava/lang/Long;Landroid/util/Range;)Landroidx/camera/core/Preview;
    .locals 3
    .param p1, "resolutionSelector"    # Landroidx/camera/core/resolutionselector/ResolutionSelector;
    .param p2, "targetRotation"    # Ljava/lang/Long;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/camera/core/resolutionselector/ResolutionSelector;",
            "Ljava/lang/Long;",
            "Landroid/util/Range<",
            "*>;)",
            "Landroidx/camera/core/Preview;"
        }
    .end annotation

    .line 52
    .local p3, "targetFpsRange":Landroid/util/Range;, "Landroid/util/Range<*>;"
    new-instance v0, Landroidx/camera/core/Preview$Builder;

    invoke-direct {v0}, Landroidx/camera/core/Preview$Builder;-><init>()V

    .line 53
    .local v0, "builder":Landroidx/camera/core/Preview$Builder;
    if-eqz p2, :cond_0

    .line 54
    invoke-virtual {p2}, Ljava/lang/Long;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Landroidx/camera/core/Preview$Builder;->setTargetRotation(I)Landroidx/camera/core/Preview$Builder;

    .line 56
    :cond_0
    if-eqz p1, :cond_1

    .line 57
    invoke-virtual {v0, p1}, Landroidx/camera/core/Preview$Builder;->setResolutionSelector(Landroidx/camera/core/resolutionselector/ResolutionSelector;)Landroidx/camera/core/Preview$Builder;

    .line 60
    :cond_1
    if-eqz p3, :cond_2

    .line 61
    new-instance v1, Landroidx/camera/camera2/interop/Camera2Interop$Extender;

    invoke-direct {v1, v0}, Landroidx/camera/camera2/interop/Camera2Interop$Extender;-><init>(Landroidx/camera/core/ExtendableBuilder;)V

    .line 62
    .local v1, "extender":Landroidx/camera/camera2/interop/Camera2Interop$Extender;, "Landroidx/camera/camera2/interop/Camera2Interop$Extender<Landroidx/camera/core/Preview;>;"
    sget-object v2, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_TARGET_FPS_RANGE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {v1, v2, p3}, Landroidx/camera/camera2/interop/Camera2Interop$Extender;->setCaptureRequestOption(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)Landroidx/camera/camera2/interop/Camera2Interop$Extender;

    .line 66
    .end local v1    # "extender":Landroidx/camera/camera2/interop/Camera2Interop$Extender;, "Landroidx/camera/camera2/interop/Camera2Interop$Extender<Landroidx/camera/core/Preview;>;"
    :cond_2
    invoke-virtual {v0}, Landroidx/camera/core/Preview$Builder;->build()Landroidx/camera/core/Preview;

    move-result-object v1

    return-object v1
.end method

.method public releaseSurfaceProvider(Landroidx/camera/core/Preview;)V
    .locals 3
    .param p1, "pigeonInstance"    # Landroidx/camera/core/Preview;

    .line 85
    iget-object v0, p0, Lio/flutter/plugins/camerax/PreviewProxyApi;->surfaceProducers:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/flutter/view/TextureRegistry$SurfaceProducer;

    .line 86
    .local v0, "surfaceProducer":Lio/flutter/view/TextureRegistry$SurfaceProducer;
    if-eqz v0, :cond_0

    .line 87
    invoke-interface {v0}, Lio/flutter/view/TextureRegistry$SurfaceProducer;->release()V

    .line 88
    return-void

    .line 90
    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "releaseFlutterSurfaceTexture() cannot be called if the flutterSurfaceProducer for the camera preview has not yet been initialized."

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public resolutionSelector(Landroidx/camera/core/Preview;)Landroidx/camera/core/resolutionselector/ResolutionSelector;
    .locals 1
    .param p1, "pigeonInstance"    # Landroidx/camera/core/Preview;

    .line 181
    invoke-virtual {p1}, Landroidx/camera/core/Preview;->getResolutionSelector()Landroidx/camera/core/resolutionselector/ResolutionSelector;

    move-result-object v0

    return-object v0
.end method

.method public setSurfaceProvider(Landroidx/camera/core/Preview;Lio/flutter/plugins/camerax/SystemServicesManager;)J
    .locals 4
    .param p1, "pigeonInstance"    # Landroidx/camera/core/Preview;
    .param p2, "systemServicesManager"    # Lio/flutter/plugins/camerax/SystemServicesManager;

    .line 72
    nop

    .line 73
    invoke-virtual {p0}, Lio/flutter/plugins/camerax/PreviewProxyApi;->getPigeonRegistrar()Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    move-result-object v0

    invoke-virtual {v0}, Lio/flutter/plugins/camerax/ProxyApiRegistrar;->getTextureRegistry()Lio/flutter/view/TextureRegistry;

    move-result-object v0

    invoke-interface {v0}, Lio/flutter/view/TextureRegistry;->createSurfaceProducer()Lio/flutter/view/TextureRegistry$SurfaceProducer;

    move-result-object v0

    .line 74
    .local v0, "surfaceProducer":Lio/flutter/view/TextureRegistry$SurfaceProducer;
    nop

    .line 75
    invoke-virtual {p0, v0, p2}, Lio/flutter/plugins/camerax/PreviewProxyApi;->createSurfaceProvider(Lio/flutter/view/TextureRegistry$SurfaceProducer;Lio/flutter/plugins/camerax/SystemServicesManager;)Landroidx/camera/core/Preview$SurfaceProvider;

    move-result-object v1

    .line 77
    .local v1, "surfaceProvider":Landroidx/camera/core/Preview$SurfaceProvider;
    invoke-virtual {p1, v1}, Landroidx/camera/core/Preview;->setSurfaceProvider(Landroidx/camera/core/Preview$SurfaceProvider;)V

    .line 78
    iget-object v2, p0, Lio/flutter/plugins/camerax/PreviewProxyApi;->surfaceProducers:Ljava/util/Map;

    invoke-interface {v2, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 80
    invoke-interface {v0}, Lio/flutter/view/TextureRegistry$SurfaceProducer;->id()J

    move-result-wide v2

    return-wide v2
.end method

.method public setTargetRotation(Landroidx/camera/core/Preview;J)V
    .locals 1
    .param p1, "pigeonInstance"    # Landroidx/camera/core/Preview;
    .param p2, "rotation"    # J

    .line 112
    long-to-int v0, p2

    invoke-virtual {p1, v0}, Landroidx/camera/core/Preview;->setTargetRotation(I)V

    .line 113
    return-void
.end method

.method public surfaceProducerHandlesCropAndRotation(Landroidx/camera/core/Preview;)Z
    .locals 3
    .param p1, "pigeonInstance"    # Landroidx/camera/core/Preview;

    .line 96
    iget-object v0, p0, Lio/flutter/plugins/camerax/PreviewProxyApi;->surfaceProducers:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/flutter/view/TextureRegistry$SurfaceProducer;

    .line 97
    .local v0, "surfaceProducer":Lio/flutter/view/TextureRegistry$SurfaceProducer;
    if-eqz v0, :cond_0

    .line 98
    invoke-interface {v0}, Lio/flutter/view/TextureRegistry$SurfaceProducer;->handlesCropAndRotation()Z

    move-result v1

    return v1

    .line 100
    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "surfaceProducerHandlesCropAndRotation() cannot be called if the flutterSurfaceProducer for the camera preview has not yet been initialized."

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
.end method
