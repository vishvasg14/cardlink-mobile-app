.class Lio/flutter/plugins/camerax/ProcessCameraProviderProxyApi;
.super Lio/flutter/plugins/camerax/PigeonApiProcessCameraProvider;
.source "ProcessCameraProviderProxyApi.java"


# direct methods
.method constructor <init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V
    .locals 0
    .param p1, "pigeonRegistrar"    # Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    .line 29
    invoke-direct {p0, p1}, Lio/flutter/plugins/camerax/PigeonApiProcessCameraProvider;-><init>(Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;)V

    .line 30
    return-void
.end method

.method static synthetic lambda$getInstance$0(Lcom/google/common/util/concurrent/ListenableFuture;Lkotlin/jvm/functions/Function1;)V
    .locals 1
    .param p0, "processCameraProviderFuture"    # Lcom/google/common/util/concurrent/ListenableFuture;
    .param p1, "callback"    # Lkotlin/jvm/functions/Function1;

    .line 48
    :try_start_0
    invoke-interface {p0}, Lcom/google/common/util/concurrent/ListenableFuture;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/camera/lifecycle/ProcessCameraProvider;

    invoke-static {v0, p1}, Lio/flutter/plugins/camerax/ResultCompat;->success(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_0 .. :try_end_0} :catch_0

    .line 51
    goto :goto_1

    .line 49
    :catch_0
    move-exception v0

    goto :goto_0

    :catch_1
    move-exception v0

    .line 50
    .local v0, "e":Ljava/lang/Exception;
    :goto_0
    invoke-static {v0, p1}, Lio/flutter/plugins/camerax/ResultCompat;->failure(Ljava/lang/Throwable;Ljava/lang/Object;)V

    .line 52
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_1
    return-void
.end method


# virtual methods
.method public bindToLifecycle(Landroidx/camera/lifecycle/ProcessCameraProvider;Landroidx/camera/core/CameraSelector;Ljava/util/List;)Landroidx/camera/core/Camera;
    .locals 3
    .param p1, "pigeonInstance"    # Landroidx/camera/lifecycle/ProcessCameraProvider;
    .param p2, "cameraSelector"    # Landroidx/camera/core/CameraSelector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/camera/lifecycle/ProcessCameraProvider;",
            "Landroidx/camera/core/CameraSelector;",
            "Ljava/util/List<",
            "+",
            "Landroidx/camera/core/UseCase;",
            ">;)",
            "Landroidx/camera/core/Camera;"
        }
    .end annotation

    .line 68
    .local p3, "useCases":Ljava/util/List;, "Ljava/util/List<+Landroidx/camera/core/UseCase;>;"
    invoke-virtual {p0}, Lio/flutter/plugins/camerax/ProcessCameraProviderProxyApi;->getPigeonRegistrar()Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    move-result-object v0

    invoke-virtual {v0}, Lio/flutter/plugins/camerax/ProxyApiRegistrar;->getLifecycleOwner()Landroidx/lifecycle/LifecycleOwner;

    move-result-object v0

    .line 69
    .local v0, "lifecycleOwner":Landroidx/lifecycle/LifecycleOwner;
    if-eqz v0, :cond_0

    .line 70
    const/4 v1, 0x0

    new-array v1, v1, [Landroidx/camera/core/UseCase;

    .line 71
    invoke-interface {p3, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Landroidx/camera/core/UseCase;

    .line 70
    invoke-virtual {p1, v0, p2, v1}, Landroidx/camera/lifecycle/ProcessCameraProvider;->bindToLifecycle(Landroidx/lifecycle/LifecycleOwner;Landroidx/camera/core/CameraSelector;[Landroidx/camera/core/UseCase;)Landroidx/camera/core/Camera;

    move-result-object v1

    return-object v1

    .line 74
    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "LifecycleOwner must be set to get ProcessCameraProvider instance."

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public getAvailableCameraInfos(Landroidx/camera/lifecycle/ProcessCameraProvider;)Ljava/util/List;
    .locals 1
    .param p1, "pigeonInstance"    # Landroidx/camera/lifecycle/ProcessCameraProvider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/camera/lifecycle/ProcessCameraProvider;",
            ")",
            "Ljava/util/List<",
            "Landroidx/camera/core/CameraInfo;",
            ">;"
        }
    .end annotation

    .line 59
    invoke-virtual {p1}, Landroidx/camera/lifecycle/ProcessCameraProvider;->getAvailableCameraInfos()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getInstance(Lkotlin/jvm/functions/Function1;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lkotlin/Result<",
            "Landroidx/camera/lifecycle/ProcessCameraProvider;",
            ">;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    .line 41
    .local p1, "callback":Lkotlin/jvm/functions/Function1;, "Lkotlin/jvm/functions/Function1<-Lkotlin/Result<Landroidx/camera/lifecycle/ProcessCameraProvider;>;Lkotlin/Unit;>;"
    nop

    .line 42
    invoke-virtual {p0}, Lio/flutter/plugins/camerax/ProcessCameraProviderProxyApi;->getPigeonRegistrar()Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    move-result-object v0

    invoke-virtual {v0}, Lio/flutter/plugins/camerax/ProxyApiRegistrar;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroidx/camera/lifecycle/ProcessCameraProvider;->getInstance(Landroid/content/Context;)Lcom/google/common/util/concurrent/ListenableFuture;

    move-result-object v0

    .line 44
    .local v0, "processCameraProviderFuture":Lcom/google/common/util/concurrent/ListenableFuture;, "Lcom/google/common/util/concurrent/ListenableFuture<Landroidx/camera/lifecycle/ProcessCameraProvider;>;"
    new-instance v1, Lio/flutter/plugins/camerax/ProcessCameraProviderProxyApi$$ExternalSyntheticLambda0;

    invoke-direct {v1, v0, p1}, Lio/flutter/plugins/camerax/ProcessCameraProviderProxyApi$$ExternalSyntheticLambda0;-><init>(Lcom/google/common/util/concurrent/ListenableFuture;Lkotlin/jvm/functions/Function1;)V

    .line 53
    invoke-virtual {p0}, Lio/flutter/plugins/camerax/ProcessCameraProviderProxyApi;->getPigeonRegistrar()Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    move-result-object v2

    invoke-virtual {v2}, Lio/flutter/plugins/camerax/ProxyApiRegistrar;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Landroidx/core/content/ContextCompat;->getMainExecutor(Landroid/content/Context;)Ljava/util/concurrent/Executor;

    move-result-object v2

    .line 44
    invoke-interface {v0, v1, v2}, Lcom/google/common/util/concurrent/ListenableFuture;->addListener(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    .line 54
    return-void
.end method

.method public bridge synthetic getPigeonRegistrar()Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;
    .locals 1

    .line 27
    invoke-virtual {p0}, Lio/flutter/plugins/camerax/ProcessCameraProviderProxyApi;->getPigeonRegistrar()Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    move-result-object v0

    return-object v0
.end method

.method public getPigeonRegistrar()Lio/flutter/plugins/camerax/ProxyApiRegistrar;
    .locals 1

    .line 35
    invoke-super {p0}, Lio/flutter/plugins/camerax/PigeonApiProcessCameraProvider;->getPigeonRegistrar()Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;

    move-result-object v0

    check-cast v0, Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    return-object v0
.end method

.method public isBound(Landroidx/camera/lifecycle/ProcessCameraProvider;Landroidx/camera/core/UseCase;)Z
    .locals 1
    .param p1, "pigeonInstance"    # Landroidx/camera/lifecycle/ProcessCameraProvider;
    .param p2, "useCase"    # Landroidx/camera/core/UseCase;

    .line 80
    invoke-virtual {p1, p2}, Landroidx/camera/lifecycle/ProcessCameraProvider;->isBound(Landroidx/camera/core/UseCase;)Z

    move-result v0

    return v0
.end method

.method public unbind(Landroidx/camera/lifecycle/ProcessCameraProvider;Ljava/util/List;)V
    .locals 1
    .param p1, "pigeonInstance"    # Landroidx/camera/lifecycle/ProcessCameraProvider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/camera/lifecycle/ProcessCameraProvider;",
            "Ljava/util/List<",
            "+",
            "Landroidx/camera/core/UseCase;",
            ">;)V"
        }
    .end annotation

    .line 86
    .local p2, "useCases":Ljava/util/List;, "Ljava/util/List<+Landroidx/camera/core/UseCase;>;"
    const/4 v0, 0x0

    new-array v0, v0, [Landroidx/camera/core/UseCase;

    invoke-interface {p2, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroidx/camera/core/UseCase;

    invoke-virtual {p1, v0}, Landroidx/camera/lifecycle/ProcessCameraProvider;->unbind([Landroidx/camera/core/UseCase;)V

    .line 87
    return-void
.end method

.method public unbindAll(Landroidx/camera/lifecycle/ProcessCameraProvider;)V
    .locals 0
    .param p1, "pigeonInstance"    # Landroidx/camera/lifecycle/ProcessCameraProvider;

    .line 91
    invoke-virtual {p1}, Landroidx/camera/lifecycle/ProcessCameraProvider;->unbindAll()V

    .line 92
    return-void
.end method
