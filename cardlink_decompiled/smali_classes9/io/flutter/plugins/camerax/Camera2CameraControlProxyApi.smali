.class Lio/flutter/plugins/camerax/Camera2CameraControlProxyApi;
.super Lio/flutter/plugins/camerax/PigeonApiCamera2CameraControl;
.source "Camera2CameraControlProxyApi.java"


# direct methods
.method constructor <init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V
    .locals 0
    .param p1, "pigeonRegistrar"    # Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    .line 29
    invoke-direct {p0, p1}, Lio/flutter/plugins/camerax/PigeonApiCamera2CameraControl;-><init>(Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;)V

    .line 30
    return-void
.end method


# virtual methods
.method public addCaptureRequestOptions(Landroidx/camera/camera2/interop/Camera2CameraControl;Landroidx/camera/camera2/interop/CaptureRequestOptions;Lkotlin/jvm/functions/Function1;)V
    .locals 3
    .param p1, "pigeonInstance"    # Landroidx/camera/camera2/interop/Camera2CameraControl;
    .param p2, "bundle"    # Landroidx/camera/camera2/interop/CaptureRequestOptions;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/camera/camera2/interop/Camera2CameraControl;",
            "Landroidx/camera/camera2/interop/CaptureRequestOptions;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lkotlin/Result<",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    .line 49
    .local p3, "callback":Lkotlin/jvm/functions/Function1;, "Lkotlin/jvm/functions/Function1<-Lkotlin/Result<Lkotlin/Unit;>;Lkotlin/Unit;>;"
    nop

    .line 50
    invoke-virtual {p1, p2}, Landroidx/camera/camera2/interop/Camera2CameraControl;->addCaptureRequestOptions(Landroidx/camera/camera2/interop/CaptureRequestOptions;)Lcom/google/common/util/concurrent/ListenableFuture;

    move-result-object v0

    .line 52
    .local v0, "addCaptureRequestOptionsFuture":Lcom/google/common/util/concurrent/ListenableFuture;, "Lcom/google/common/util/concurrent/ListenableFuture<Ljava/lang/Void;>;"
    new-instance v1, Lio/flutter/plugins/camerax/Camera2CameraControlProxyApi$1;

    invoke-direct {v1, p0, p3}, Lio/flutter/plugins/camerax/Camera2CameraControlProxyApi$1;-><init>(Lio/flutter/plugins/camerax/Camera2CameraControlProxyApi;Lkotlin/jvm/functions/Function1;)V

    .line 65
    invoke-virtual {p0}, Lio/flutter/plugins/camerax/Camera2CameraControlProxyApi;->getPigeonRegistrar()Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    move-result-object v2

    invoke-virtual {v2}, Lio/flutter/plugins/camerax/ProxyApiRegistrar;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Landroidx/core/content/ContextCompat;->getMainExecutor(Landroid/content/Context;)Ljava/util/concurrent/Executor;

    move-result-object v2

    .line 52
    invoke-static {v0, v1, v2}, Lcom/google/common/util/concurrent/Futures;->addCallback(Lcom/google/common/util/concurrent/ListenableFuture;Lcom/google/common/util/concurrent/FutureCallback;Ljava/util/concurrent/Executor;)V

    .line 66
    return-void
.end method

.method public from(Landroidx/camera/core/CameraControl;)Landroidx/camera/camera2/interop/Camera2CameraControl;
    .locals 1
    .param p1, "cameraControl"    # Landroidx/camera/core/CameraControl;

    .line 41
    invoke-static {p1}, Landroidx/camera/camera2/interop/Camera2CameraControl;->from(Landroidx/camera/core/CameraControl;)Landroidx/camera/camera2/interop/Camera2CameraControl;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getPigeonRegistrar()Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;
    .locals 1

    .line 26
    invoke-virtual {p0}, Lio/flutter/plugins/camerax/Camera2CameraControlProxyApi;->getPigeonRegistrar()Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    move-result-object v0

    return-object v0
.end method

.method public getPigeonRegistrar()Lio/flutter/plugins/camerax/ProxyApiRegistrar;
    .locals 1

    .line 35
    invoke-super {p0}, Lio/flutter/plugins/camerax/PigeonApiCamera2CameraControl;->getPigeonRegistrar()Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;

    move-result-object v0

    check-cast v0, Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    return-object v0
.end method
