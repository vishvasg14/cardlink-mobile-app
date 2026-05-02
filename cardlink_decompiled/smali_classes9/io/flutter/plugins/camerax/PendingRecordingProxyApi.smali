.class Lio/flutter/plugins/camerax/PendingRecordingProxyApi;
.super Lio/flutter/plugins/camerax/PigeonApiPendingRecording;
.source "PendingRecordingProxyApi.java"


# direct methods
.method constructor <init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V
    .locals 0
    .param p1, "pigeonRegistrar"    # Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    .line 22
    invoke-direct {p0, p1}, Lio/flutter/plugins/camerax/PigeonApiPendingRecording;-><init>(Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;)V

    .line 23
    return-void
.end method


# virtual methods
.method public asPersistentRecording(Landroidx/camera/video/PendingRecording;)Landroidx/camera/video/PendingRecording;
    .locals 1
    .param p1, "pigeonInstance"    # Landroidx/camera/video/PendingRecording;

    .line 35
    invoke-virtual {p1}, Landroidx/camera/video/PendingRecording;->asPersistentRecording()Landroidx/camera/video/PendingRecording;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getPigeonRegistrar()Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;
    .locals 1

    .line 20
    invoke-virtual {p0}, Lio/flutter/plugins/camerax/PendingRecordingProxyApi;->getPigeonRegistrar()Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    move-result-object v0

    return-object v0
.end method

.method public getPigeonRegistrar()Lio/flutter/plugins/camerax/ProxyApiRegistrar;
    .locals 1

    .line 28
    invoke-super {p0}, Lio/flutter/plugins/camerax/PigeonApiPendingRecording;->getPigeonRegistrar()Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;

    move-result-object v0

    check-cast v0, Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    return-object v0
.end method

.method public start(Landroidx/camera/video/PendingRecording;Lio/flutter/plugins/camerax/VideoRecordEventListener;)Landroidx/camera/video/Recording;
    .locals 2
    .param p1, "pigeonInstance"    # Landroidx/camera/video/PendingRecording;
    .param p2, "listener"    # Lio/flutter/plugins/camerax/VideoRecordEventListener;

    .line 58
    nop

    .line 59
    invoke-virtual {p0}, Lio/flutter/plugins/camerax/PendingRecordingProxyApi;->getPigeonRegistrar()Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    move-result-object v0

    invoke-virtual {v0}, Lio/flutter/plugins/camerax/ProxyApiRegistrar;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroidx/core/content/ContextCompat;->getMainExecutor(Landroid/content/Context;)Ljava/util/concurrent/Executor;

    move-result-object v0

    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lio/flutter/plugins/camerax/PendingRecordingProxyApi$$ExternalSyntheticLambda0;

    invoke-direct {v1, p2}, Lio/flutter/plugins/camerax/PendingRecordingProxyApi$$ExternalSyntheticLambda0;-><init>(Lio/flutter/plugins/camerax/VideoRecordEventListener;)V

    .line 58
    invoke-virtual {p1, v0, v1}, Landroidx/camera/video/PendingRecording;->start(Ljava/util/concurrent/Executor;Landroidx/core/util/Consumer;)Landroidx/camera/video/Recording;

    move-result-object v0

    return-object v0
.end method

.method public withAudioEnabled(Landroidx/camera/video/PendingRecording;Z)Landroidx/camera/video/PendingRecording;
    .locals 2
    .param p1, "pigeonInstance"    # Landroidx/camera/video/PendingRecording;
    .param p2, "initialMuted"    # Z

    .line 41
    nop

    .line 43
    invoke-virtual {p0}, Lio/flutter/plugins/camerax/PendingRecordingProxyApi;->getPigeonRegistrar()Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    move-result-object v0

    invoke-virtual {v0}, Lio/flutter/plugins/camerax/ProxyApiRegistrar;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 42
    const-string v1, "android.permission.RECORD_AUDIO"

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 46
    .local v0, "hasPermission":Z
    :goto_0
    if-eqz v0, :cond_1

    .line 47
    invoke-virtual {p1, p2}, Landroidx/camera/video/PendingRecording;->withAudioEnabled(Z)Landroidx/camera/video/PendingRecording;

    move-result-object v1

    return-object v1

    .line 51
    :cond_1
    return-object p1
.end method
