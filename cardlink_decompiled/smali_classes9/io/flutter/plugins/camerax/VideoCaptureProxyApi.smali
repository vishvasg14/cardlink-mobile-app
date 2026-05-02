.class Lio/flutter/plugins/camerax/VideoCaptureProxyApi;
.super Lio/flutter/plugins/camerax/PigeonApiVideoCapture;
.source "VideoCaptureProxyApi.java"


# direct methods
.method constructor <init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V
    .locals 0
    .param p1, "pigeonRegistrar"    # Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    .line 24
    invoke-direct {p0, p1}, Lio/flutter/plugins/camerax/PigeonApiVideoCapture;-><init>(Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;)V

    .line 25
    return-void
.end method


# virtual methods
.method public getOutput(Landroidx/camera/video/VideoCapture;)Landroidx/camera/video/VideoOutput;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/camera/video/VideoCapture<",
            "*>;)",
            "Landroidx/camera/video/VideoOutput;"
        }
    .end annotation

    .line 49
    .local p1, "pigeonInstance":Landroidx/camera/video/VideoCapture;, "Landroidx/camera/video/VideoCapture<*>;"
    invoke-virtual {p1}, Landroidx/camera/video/VideoCapture;->getOutput()Landroidx/camera/video/VideoOutput;

    move-result-object v0

    return-object v0
.end method

.method public setTargetRotation(Landroidx/camera/video/VideoCapture;J)V
    .locals 1
    .param p2, "rotation"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/camera/video/VideoCapture<",
            "*>;J)V"
        }
    .end annotation

    .line 54
    .local p1, "pigeonInstance":Landroidx/camera/video/VideoCapture;, "Landroidx/camera/video/VideoCapture<*>;"
    long-to-int v0, p2

    invoke-virtual {p1, v0}, Landroidx/camera/video/VideoCapture;->setTargetRotation(I)V

    .line 55
    return-void
.end method

.method public withOutput(Landroidx/camera/video/VideoOutput;Landroid/util/Range;)Landroidx/camera/video/VideoCapture;
    .locals 3
    .param p1, "videoOutput"    # Landroidx/camera/video/VideoOutput;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/camera/video/VideoOutput;",
            "Landroid/util/Range<",
            "*>;)",
            "Landroidx/camera/video/VideoCapture<",
            "*>;"
        }
    .end annotation

    .line 34
    .local p2, "targetFpsRange":Landroid/util/Range;, "Landroid/util/Range<*>;"
    new-instance v0, Landroidx/camera/video/VideoCapture$Builder;

    invoke-direct {v0, p1}, Landroidx/camera/video/VideoCapture$Builder;-><init>(Landroidx/camera/video/VideoOutput;)V

    .line 36
    .local v0, "builder":Landroidx/camera/video/VideoCapture$Builder;, "Landroidx/camera/video/VideoCapture$Builder<Landroidx/camera/video/VideoOutput;>;"
    if-eqz p2, :cond_0

    .line 37
    new-instance v1, Landroidx/camera/camera2/interop/Camera2Interop$Extender;

    invoke-direct {v1, v0}, Landroidx/camera/camera2/interop/Camera2Interop$Extender;-><init>(Landroidx/camera/core/ExtendableBuilder;)V

    .line 39
    .local v1, "extender":Landroidx/camera/camera2/interop/Camera2Interop$Extender;, "Landroidx/camera/camera2/interop/Camera2Interop$Extender<Landroidx/camera/video/VideoCapture<Landroidx/camera/video/VideoOutput;>;>;"
    sget-object v2, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_TARGET_FPS_RANGE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {v1, v2, p2}, Landroidx/camera/camera2/interop/Camera2Interop$Extender;->setCaptureRequestOption(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)Landroidx/camera/camera2/interop/Camera2Interop$Extender;

    .line 43
    .end local v1    # "extender":Landroidx/camera/camera2/interop/Camera2Interop$Extender;, "Landroidx/camera/camera2/interop/Camera2Interop$Extender<Landroidx/camera/video/VideoCapture<Landroidx/camera/video/VideoOutput;>;>;"
    :cond_0
    invoke-virtual {v0}, Landroidx/camera/video/VideoCapture$Builder;->build()Landroidx/camera/video/VideoCapture;

    move-result-object v1

    return-object v1
.end method
