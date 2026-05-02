.class Lio/flutter/plugins/camerax/RecorderProxyApi;
.super Lio/flutter/plugins/camerax/PigeonApiRecorder;
.source "RecorderProxyApi.java"


# direct methods
.method constructor <init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V
    .locals 0
    .param p1, "pigeonRegistrar"    # Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    .line 22
    invoke-direct {p0, p1}, Lio/flutter/plugins/camerax/PigeonApiRecorder;-><init>(Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;)V

    .line 23
    return-void
.end method


# virtual methods
.method public getAspectRatio(Landroidx/camera/video/Recorder;)J
    .locals 2
    .param p1, "pigeonInstance"    # Landroidx/camera/video/Recorder;

    .line 52
    invoke-virtual {p1}, Landroidx/camera/video/Recorder;->getAspectRatio()I

    move-result v0

    int-to-long v0, v0

    return-wide v0
.end method

.method public bridge synthetic getPigeonRegistrar()Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;
    .locals 1

    .line 20
    invoke-virtual {p0}, Lio/flutter/plugins/camerax/RecorderProxyApi;->getPigeonRegistrar()Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    move-result-object v0

    return-object v0
.end method

.method public getPigeonRegistrar()Lio/flutter/plugins/camerax/ProxyApiRegistrar;
    .locals 1

    .line 28
    invoke-super {p0}, Lio/flutter/plugins/camerax/PigeonApiRecorder;->getPigeonRegistrar()Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;

    move-result-object v0

    check-cast v0, Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    return-object v0
.end method

.method public getQualitySelector(Landroidx/camera/video/Recorder;)Landroidx/camera/video/QualitySelector;
    .locals 1
    .param p1, "pigeonInstance"    # Landroidx/camera/video/Recorder;

    .line 85
    invoke-virtual {p1}, Landroidx/camera/video/Recorder;->getQualitySelector()Landroidx/camera/video/QualitySelector;

    move-result-object v0

    return-object v0
.end method

.method public getTargetVideoEncodingBitRate(Landroidx/camera/video/Recorder;)J
    .locals 2
    .param p1, "pigeonInstance"    # Landroidx/camera/video/Recorder;

    .line 57
    invoke-virtual {p1}, Landroidx/camera/video/Recorder;->getTargetVideoEncodingBitRate()I

    move-result v0

    int-to-long v0, v0

    return-wide v0
.end method

.method openTempFile(Ljava/lang/String;)Ljava/io/File;
    .locals 2
    .param p1, "path"    # Ljava/lang/String;

    .line 76
    :try_start_0
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 77
    :catch_0
    move-exception v0

    goto :goto_0

    :catch_1
    move-exception v0

    .line 78
    .local v0, "e":Ljava/lang/RuntimeException;
    :goto_0
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public pigeon_defaultConstructor(Ljava/lang/Long;Ljava/lang/Long;Landroidx/camera/video/QualitySelector;)Landroidx/camera/video/Recorder;
    .locals 2
    .param p1, "aspectRatio"    # Ljava/lang/Long;
    .param p2, "targetVideoEncodingBitRate"    # Ljava/lang/Long;
    .param p3, "qualitySelector"    # Landroidx/camera/video/QualitySelector;

    .line 37
    new-instance v0, Landroidx/camera/video/Recorder$Builder;

    invoke-direct {v0}, Landroidx/camera/video/Recorder$Builder;-><init>()V

    .line 38
    .local v0, "builder":Landroidx/camera/video/Recorder$Builder;
    if-eqz p1, :cond_0

    .line 39
    invoke-virtual {p1}, Ljava/lang/Long;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Landroidx/camera/video/Recorder$Builder;->setAspectRatio(I)Landroidx/camera/video/Recorder$Builder;

    .line 41
    :cond_0
    if-eqz p2, :cond_1

    .line 42
    invoke-virtual {p2}, Ljava/lang/Long;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Landroidx/camera/video/Recorder$Builder;->setTargetVideoEncodingBitRate(I)Landroidx/camera/video/Recorder$Builder;

    .line 44
    :cond_1
    if-eqz p3, :cond_2

    .line 45
    invoke-virtual {v0, p3}, Landroidx/camera/video/Recorder$Builder;->setQualitySelector(Landroidx/camera/video/QualitySelector;)Landroidx/camera/video/Recorder$Builder;

    .line 47
    :cond_2
    invoke-virtual {v0}, Landroidx/camera/video/Recorder$Builder;->build()Landroidx/camera/video/Recorder;

    move-result-object v1

    return-object v1
.end method

.method public prepareRecording(Landroidx/camera/video/Recorder;Ljava/lang/String;)Landroidx/camera/video/PendingRecording;
    .locals 3
    .param p1, "pigeonInstance"    # Landroidx/camera/video/Recorder;
    .param p2, "path"    # Ljava/lang/String;

    .line 63
    invoke-virtual {p0, p2}, Lio/flutter/plugins/camerax/RecorderProxyApi;->openTempFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 64
    .local v0, "temporaryCaptureFile":Ljava/io/File;
    new-instance v1, Landroidx/camera/video/FileOutputOptions$Builder;

    invoke-direct {v1, v0}, Landroidx/camera/video/FileOutputOptions$Builder;-><init>(Ljava/io/File;)V

    .line 65
    invoke-virtual {v1}, Landroidx/camera/video/FileOutputOptions$Builder;->build()Landroidx/camera/video/FileOutputOptions;

    move-result-object v1

    .line 67
    .local v1, "fileOutputOptions":Landroidx/camera/video/FileOutputOptions;
    nop

    .line 68
    invoke-virtual {p0}, Lio/flutter/plugins/camerax/RecorderProxyApi;->getPigeonRegistrar()Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    move-result-object v2

    invoke-virtual {v2}, Lio/flutter/plugins/camerax/ProxyApiRegistrar;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {p1, v2, v1}, Landroidx/camera/video/Recorder;->prepareRecording(Landroid/content/Context;Landroidx/camera/video/FileOutputOptions;)Landroidx/camera/video/PendingRecording;

    move-result-object v2

    .line 70
    .local v2, "pendingRecording":Landroidx/camera/video/PendingRecording;
    return-object v2
.end method
