.class Lio/flutter/plugins/camerax/CameraControlProxyApi;
.super Lio/flutter/plugins/camerax/PigeonApiCameraControl;
.source "CameraControlProxyApi.java"


# direct methods
.method constructor <init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V
    .locals 0
    .param p1, "pigeonRegistrar"    # Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    .line 26
    invoke-direct {p0, p1}, Lio/flutter/plugins/camerax/PigeonApiCameraControl;-><init>(Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;)V

    .line 27
    return-void
.end method


# virtual methods
.method public cancelFocusAndMetering(Landroidx/camera/core/CameraControl;Lkotlin/jvm/functions/Function1;)V
    .locals 3
    .param p1, "pigeonInstance"    # Landroidx/camera/core/CameraControl;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/camera/core/CameraControl;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lkotlin/Result<",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    .line 123
    .local p2, "callback":Lkotlin/jvm/functions/Function1;, "Lkotlin/jvm/functions/Function1<-Lkotlin/Result<Lkotlin/Unit;>;Lkotlin/Unit;>;"
    nop

    .line 124
    invoke-interface {p1}, Landroidx/camera/core/CameraControl;->cancelFocusAndMetering()Lcom/google/common/util/concurrent/ListenableFuture;

    move-result-object v0

    .line 126
    .local v0, "cancelFocusAndMeteringFuture":Lcom/google/common/util/concurrent/ListenableFuture;, "Lcom/google/common/util/concurrent/ListenableFuture<Ljava/lang/Void;>;"
    new-instance v1, Lio/flutter/plugins/camerax/CameraControlProxyApi$4;

    invoke-direct {v1, p0, p2}, Lio/flutter/plugins/camerax/CameraControlProxyApi$4;-><init>(Lio/flutter/plugins/camerax/CameraControlProxyApi;Lkotlin/jvm/functions/Function1;)V

    .line 139
    invoke-virtual {p0}, Lio/flutter/plugins/camerax/CameraControlProxyApi;->getPigeonRegistrar()Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    move-result-object v2

    invoke-virtual {v2}, Lio/flutter/plugins/camerax/ProxyApiRegistrar;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Landroidx/core/content/ContextCompat;->getMainExecutor(Landroid/content/Context;)Ljava/util/concurrent/Executor;

    move-result-object v2

    .line 126
    invoke-static {v0, v1, v2}, Lcom/google/common/util/concurrent/Futures;->addCallback(Lcom/google/common/util/concurrent/ListenableFuture;Lcom/google/common/util/concurrent/FutureCallback;Ljava/util/concurrent/Executor;)V

    .line 140
    return-void
.end method

.method public enableTorch(Landroidx/camera/core/CameraControl;ZLkotlin/jvm/functions/Function1;)V
    .locals 3
    .param p1, "pigeonInstance"    # Landroidx/camera/core/CameraControl;
    .param p2, "torch"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/camera/core/CameraControl;",
            "Z",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lkotlin/Result<",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    .line 40
    .local p3, "callback":Lkotlin/jvm/functions/Function1;, "Lkotlin/jvm/functions/Function1<-Lkotlin/Result<Lkotlin/Unit;>;Lkotlin/Unit;>;"
    invoke-interface {p1, p2}, Landroidx/camera/core/CameraControl;->enableTorch(Z)Lcom/google/common/util/concurrent/ListenableFuture;

    move-result-object v0

    .line 42
    .local v0, "enableTorchFuture":Lcom/google/common/util/concurrent/ListenableFuture;, "Lcom/google/common/util/concurrent/ListenableFuture<Ljava/lang/Void;>;"
    new-instance v1, Lio/flutter/plugins/camerax/CameraControlProxyApi$1;

    invoke-direct {v1, p0, p3}, Lio/flutter/plugins/camerax/CameraControlProxyApi$1;-><init>(Lio/flutter/plugins/camerax/CameraControlProxyApi;Lkotlin/jvm/functions/Function1;)V

    .line 55
    invoke-virtual {p0}, Lio/flutter/plugins/camerax/CameraControlProxyApi;->getPigeonRegistrar()Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    move-result-object v2

    invoke-virtual {v2}, Lio/flutter/plugins/camerax/ProxyApiRegistrar;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Landroidx/core/content/ContextCompat;->getMainExecutor(Landroid/content/Context;)Ljava/util/concurrent/Executor;

    move-result-object v2

    .line 42
    invoke-static {v0, v1, v2}, Lcom/google/common/util/concurrent/Futures;->addCallback(Lcom/google/common/util/concurrent/ListenableFuture;Lcom/google/common/util/concurrent/FutureCallback;Ljava/util/concurrent/Executor;)V

    .line 56
    return-void
.end method

.method public bridge synthetic getPigeonRegistrar()Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;
    .locals 1

    .line 24
    invoke-virtual {p0}, Lio/flutter/plugins/camerax/CameraControlProxyApi;->getPigeonRegistrar()Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    move-result-object v0

    return-object v0
.end method

.method public getPigeonRegistrar()Lio/flutter/plugins/camerax/ProxyApiRegistrar;
    .locals 1

    .line 32
    invoke-super {p0}, Lio/flutter/plugins/camerax/PigeonApiCameraControl;->getPigeonRegistrar()Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;

    move-result-object v0

    check-cast v0, Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    return-object v0
.end method

.method public setExposureCompensationIndex(Landroidx/camera/core/CameraControl;JLkotlin/jvm/functions/Function1;)V
    .locals 3
    .param p1, "pigeonInstance"    # Landroidx/camera/core/CameraControl;
    .param p2, "index"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/camera/core/CameraControl;",
            "J",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lkotlin/Result<",
            "Ljava/lang/Long;",
            ">;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    .line 147
    .local p4, "callback":Lkotlin/jvm/functions/Function1;, "Lkotlin/jvm/functions/Function1<-Lkotlin/Result<Ljava/lang/Long;>;Lkotlin/Unit;>;"
    long-to-int v0, p2

    .line 148
    invoke-interface {p1, v0}, Landroidx/camera/core/CameraControl;->setExposureCompensationIndex(I)Lcom/google/common/util/concurrent/ListenableFuture;

    move-result-object v0

    .line 150
    .local v0, "setExposureCompensationIndexFuture":Lcom/google/common/util/concurrent/ListenableFuture;, "Lcom/google/common/util/concurrent/ListenableFuture<Ljava/lang/Integer;>;"
    new-instance v1, Lio/flutter/plugins/camerax/CameraControlProxyApi$5;

    invoke-direct {v1, p0, p4}, Lio/flutter/plugins/camerax/CameraControlProxyApi$5;-><init>(Lio/flutter/plugins/camerax/CameraControlProxyApi;Lkotlin/jvm/functions/Function1;)V

    .line 169
    invoke-virtual {p0}, Lio/flutter/plugins/camerax/CameraControlProxyApi;->getPigeonRegistrar()Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    move-result-object v2

    invoke-virtual {v2}, Lio/flutter/plugins/camerax/ProxyApiRegistrar;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Landroidx/core/content/ContextCompat;->getMainExecutor(Landroid/content/Context;)Ljava/util/concurrent/Executor;

    move-result-object v2

    .line 150
    invoke-static {v0, v1, v2}, Lcom/google/common/util/concurrent/Futures;->addCallback(Lcom/google/common/util/concurrent/ListenableFuture;Lcom/google/common/util/concurrent/FutureCallback;Ljava/util/concurrent/Executor;)V

    .line 170
    return-void
.end method

.method public setZoomRatio(Landroidx/camera/core/CameraControl;DLkotlin/jvm/functions/Function1;)V
    .locals 4
    .param p1, "pigeonInstance"    # Landroidx/camera/core/CameraControl;
    .param p2, "ratio"    # D
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/camera/core/CameraControl;",
            "D",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lkotlin/Result<",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    .line 63
    .local p4, "callback":Lkotlin/jvm/functions/Function1;, "Lkotlin/jvm/functions/Function1<-Lkotlin/Result<Lkotlin/Unit;>;Lkotlin/Unit;>;"
    double-to-float v0, p2

    .line 64
    .local v0, "ratioAsFloat":F
    invoke-interface {p1, v0}, Landroidx/camera/core/CameraControl;->setZoomRatio(F)Lcom/google/common/util/concurrent/ListenableFuture;

    move-result-object v1

    .line 66
    .local v1, "setZoomRatioFuture":Lcom/google/common/util/concurrent/ListenableFuture;, "Lcom/google/common/util/concurrent/ListenableFuture<Ljava/lang/Void;>;"
    new-instance v2, Lio/flutter/plugins/camerax/CameraControlProxyApi$2;

    invoke-direct {v2, p0, p4}, Lio/flutter/plugins/camerax/CameraControlProxyApi$2;-><init>(Lio/flutter/plugins/camerax/CameraControlProxyApi;Lkotlin/jvm/functions/Function1;)V

    .line 86
    invoke-virtual {p0}, Lio/flutter/plugins/camerax/CameraControlProxyApi;->getPigeonRegistrar()Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    move-result-object v3

    invoke-virtual {v3}, Lio/flutter/plugins/camerax/ProxyApiRegistrar;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Landroidx/core/content/ContextCompat;->getMainExecutor(Landroid/content/Context;)Ljava/util/concurrent/Executor;

    move-result-object v3

    .line 66
    invoke-static {v1, v2, v3}, Lcom/google/common/util/concurrent/Futures;->addCallback(Lcom/google/common/util/concurrent/ListenableFuture;Lcom/google/common/util/concurrent/FutureCallback;Ljava/util/concurrent/Executor;)V

    .line 87
    return-void
.end method

.method public startFocusAndMetering(Landroidx/camera/core/CameraControl;Landroidx/camera/core/FocusMeteringAction;Lkotlin/jvm/functions/Function1;)V
    .locals 3
    .param p1, "pigeonInstance"    # Landroidx/camera/core/CameraControl;
    .param p2, "action"    # Landroidx/camera/core/FocusMeteringAction;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/camera/core/CameraControl;",
            "Landroidx/camera/core/FocusMeteringAction;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lkotlin/Result<",
            "Landroidx/camera/core/FocusMeteringResult;",
            ">;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    .line 94
    .local p3, "callback":Lkotlin/jvm/functions/Function1;, "Lkotlin/jvm/functions/Function1<-Lkotlin/Result<Landroidx/camera/core/FocusMeteringResult;>;Lkotlin/Unit;>;"
    nop

    .line 95
    invoke-interface {p1, p2}, Landroidx/camera/core/CameraControl;->startFocusAndMetering(Landroidx/camera/core/FocusMeteringAction;)Lcom/google/common/util/concurrent/ListenableFuture;

    move-result-object v0

    .line 97
    .local v0, "focusMeteringResultFuture":Lcom/google/common/util/concurrent/ListenableFuture;, "Lcom/google/common/util/concurrent/ListenableFuture<Landroidx/camera/core/FocusMeteringResult;>;"
    new-instance v1, Lio/flutter/plugins/camerax/CameraControlProxyApi$3;

    invoke-direct {v1, p0, p3}, Lio/flutter/plugins/camerax/CameraControlProxyApi$3;-><init>(Lio/flutter/plugins/camerax/CameraControlProxyApi;Lkotlin/jvm/functions/Function1;)V

    .line 116
    invoke-virtual {p0}, Lio/flutter/plugins/camerax/CameraControlProxyApi;->getPigeonRegistrar()Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    move-result-object v2

    invoke-virtual {v2}, Lio/flutter/plugins/camerax/ProxyApiRegistrar;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Landroidx/core/content/ContextCompat;->getMainExecutor(Landroid/content/Context;)Ljava/util/concurrent/Executor;

    move-result-object v2

    .line 97
    invoke-static {v0, v1, v2}, Lcom/google/common/util/concurrent/Futures;->addCallback(Lcom/google/common/util/concurrent/ListenableFuture;Lcom/google/common/util/concurrent/FutureCallback;Ljava/util/concurrent/Executor;)V

    .line 117
    return-void
.end method
