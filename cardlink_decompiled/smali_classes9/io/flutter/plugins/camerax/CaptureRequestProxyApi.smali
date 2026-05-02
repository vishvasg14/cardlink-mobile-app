.class Lio/flutter/plugins/camerax/CaptureRequestProxyApi;
.super Lio/flutter/plugins/camerax/PigeonApiCaptureRequest;
.source "CaptureRequestProxyApi.java"


# direct methods
.method constructor <init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V
    .locals 0
    .param p1, "pigeonRegistrar"    # Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    .line 17
    invoke-direct {p0, p1}, Lio/flutter/plugins/camerax/PigeonApiCaptureRequest;-><init>(Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;)V

    .line 18
    return-void
.end method


# virtual methods
.method public controlAELock()Landroid/hardware/camera2/CaptureRequest$Key;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/hardware/camera2/CaptureRequest$Key<",
            "*>;"
        }
    .end annotation

    .line 23
    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_LOCK:Landroid/hardware/camera2/CaptureRequest$Key;

    return-object v0
.end method
