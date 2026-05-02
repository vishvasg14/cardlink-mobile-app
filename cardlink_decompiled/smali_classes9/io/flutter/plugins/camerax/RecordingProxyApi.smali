.class Lio/flutter/plugins/camerax/RecordingProxyApi;
.super Lio/flutter/plugins/camerax/PigeonApiRecording;
.source "RecordingProxyApi.java"


# direct methods
.method constructor <init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V
    .locals 0
    .param p1, "pigeonRegistrar"    # Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    .line 17
    invoke-direct {p0, p1}, Lio/flutter/plugins/camerax/PigeonApiRecording;-><init>(Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;)V

    .line 18
    return-void
.end method


# virtual methods
.method public close(Landroidx/camera/video/Recording;)V
    .locals 0
    .param p1, "pigeonInstance"    # Landroidx/camera/video/Recording;

    .line 22
    invoke-virtual {p1}, Landroidx/camera/video/Recording;->close()V

    .line 23
    return-void
.end method

.method public pause(Landroidx/camera/video/Recording;)V
    .locals 0
    .param p1, "pigeonInstance"    # Landroidx/camera/video/Recording;

    .line 27
    invoke-virtual {p1}, Landroidx/camera/video/Recording;->pause()V

    .line 28
    return-void
.end method

.method public resume(Landroidx/camera/video/Recording;)V
    .locals 0
    .param p1, "pigeonInstance"    # Landroidx/camera/video/Recording;

    .line 32
    invoke-virtual {p1}, Landroidx/camera/video/Recording;->resume()V

    .line 33
    return-void
.end method

.method public stop(Landroidx/camera/video/Recording;)V
    .locals 0
    .param p1, "pigeonInstance"    # Landroidx/camera/video/Recording;

    .line 37
    invoke-virtual {p1}, Landroidx/camera/video/Recording;->stop()V

    .line 38
    return-void
.end method
