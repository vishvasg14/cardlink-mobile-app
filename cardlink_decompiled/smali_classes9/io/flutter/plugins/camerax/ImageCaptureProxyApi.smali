.class Lio/flutter/plugins/camerax/ImageCaptureProxyApi;
.super Lio/flutter/plugins/camerax/PigeonApiImageCapture;
.source "ImageCaptureProxyApi.java"


# static fields
.field static final JPG_FILE_TYPE:Ljava/lang/String; = ".jpg"

.field static final TEMPORARY_FILE_NAME:Ljava/lang/String; = "CAP"


# direct methods
.method constructor <init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V
    .locals 0
    .param p1, "pigeonRegistrar"    # Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    .line 29
    invoke-direct {p0, p1}, Lio/flutter/plugins/camerax/PigeonApiImageCapture;-><init>(Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;)V

    .line 30
    return-void
.end method


# virtual methods
.method createImageCaptureOutputFileOptions(Ljava/io/File;)Landroidx/camera/core/ImageCapture$OutputFileOptions;
    .locals 1
    .param p1, "file"    # Ljava/io/File;

    .line 120
    new-instance v0, Landroidx/camera/core/ImageCapture$OutputFileOptions$Builder;

    invoke-direct {v0, p1}, Landroidx/camera/core/ImageCapture$OutputFileOptions$Builder;-><init>(Ljava/io/File;)V

    invoke-virtual {v0}, Landroidx/camera/core/ImageCapture$OutputFileOptions$Builder;->build()Landroidx/camera/core/ImageCapture$OutputFileOptions;

    move-result-object v0

    return-object v0
.end method

.method createOnImageSavedCallback(Ljava/io/File;Lio/flutter/plugins/camerax/SystemServicesManager;Lkotlin/jvm/functions/Function1;)Landroidx/camera/core/ImageCapture$OnImageSavedCallback;
    .locals 1
    .param p1, "file"    # Ljava/io/File;
    .param p2, "systemServicesManager"    # Lio/flutter/plugins/camerax/SystemServicesManager;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Lio/flutter/plugins/camerax/SystemServicesManager;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lkotlin/Result<",
            "Ljava/lang/String;",
            ">;",
            "Lkotlin/Unit;",
            ">;)",
            "Landroidx/camera/core/ImageCapture$OnImageSavedCallback;"
        }
    .end annotation

    .line 128
    .local p3, "callback":Lkotlin/jvm/functions/Function1;, "Lkotlin/jvm/functions/Function1<-Lkotlin/Result<Ljava/lang/String;>;Lkotlin/Unit;>;"
    new-instance v0, Lio/flutter/plugins/camerax/ImageCaptureProxyApi$1;

    invoke-direct {v0, p0, p1, p3, p2}, Lio/flutter/plugins/camerax/ImageCaptureProxyApi$1;-><init>(Lio/flutter/plugins/camerax/ImageCaptureProxyApi;Ljava/io/File;Lkotlin/jvm/functions/Function1;Lio/flutter/plugins/camerax/SystemServicesManager;)V

    return-object v0
.end method

.method getImageCaptureExceptionDescription(I)Ljava/lang/String;
    .locals 1
    .param p1, "imageCaptureErrorCode"    # I

    .line 151
    packed-switch p1, :pswitch_data_0

    .line 161
    const-string v0, "An unknown error has occurred while attempting to take a picture. Check the logs for more details."

    return-object v0

    .line 159
    :pswitch_0
    const-string v0, "The ImageCapture use case was bound to an invalid camera by the Flutter camera plugin. If you see this error, please file an issue if you cannot find one that already exists: https://github.com/flutter/flutter/issues/."

    return-object v0

    .line 157
    :pswitch_1
    const-string v0, "Image capture failed due to the camera being closed."

    return-object v0

    .line 155
    :pswitch_2
    const-string v0, "The camera framework failed to fulfill the image capture request."

    return-object v0

    .line 153
    :pswitch_3
    const-string v0, "An error occurred while attempting to save the captured image to a file."

    return-object v0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public bridge synthetic getPigeonRegistrar()Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;
    .locals 1

    .line 24
    invoke-virtual {p0}, Lio/flutter/plugins/camerax/ImageCaptureProxyApi;->getPigeonRegistrar()Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    move-result-object v0

    return-object v0
.end method

.method public getPigeonRegistrar()Lio/flutter/plugins/camerax/ProxyApiRegistrar;
    .locals 1

    .line 35
    invoke-super {p0}, Lio/flutter/plugins/camerax/PigeonApiImageCapture;->getPigeonRegistrar()Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;

    move-result-object v0

    check-cast v0, Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    return-object v0
.end method

.method public pigeon_defaultConstructor(Landroidx/camera/core/resolutionselector/ResolutionSelector;Ljava/lang/Long;Lio/flutter/plugins/camerax/CameraXFlashMode;)Landroidx/camera/core/ImageCapture;
    .locals 3
    .param p1, "resolutionSelector"    # Landroidx/camera/core/resolutionselector/ResolutionSelector;
    .param p2, "targetRotation"    # Ljava/lang/Long;
    .param p3, "flashMode"    # Lio/flutter/plugins/camerax/CameraXFlashMode;

    .line 44
    new-instance v0, Landroidx/camera/core/ImageCapture$Builder;

    invoke-direct {v0}, Landroidx/camera/core/ImageCapture$Builder;-><init>()V

    .line 45
    .local v0, "builder":Landroidx/camera/core/ImageCapture$Builder;
    if-eqz p2, :cond_0

    .line 46
    invoke-virtual {p2}, Ljava/lang/Long;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Landroidx/camera/core/ImageCapture$Builder;->setTargetRotation(I)Landroidx/camera/core/ImageCapture$Builder;

    .line 48
    :cond_0
    if-eqz p3, :cond_1

    .line 50
    sget-object v1, Lio/flutter/plugins/camerax/ImageCaptureProxyApi$2;->$SwitchMap$io$flutter$plugins$camerax$CameraXFlashMode:[I

    invoke-virtual {p3}, Lio/flutter/plugins/camerax/CameraXFlashMode;->ordinal()I

    move-result v2

    aget v1, v1, v2

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    .line 58
    :pswitch_0
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroidx/camera/core/ImageCapture$Builder;->setFlashMode(I)Landroidx/camera/core/ImageCapture$Builder;

    goto :goto_0

    .line 55
    :pswitch_1
    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroidx/camera/core/ImageCapture$Builder;->setFlashMode(I)Landroidx/camera/core/ImageCapture$Builder;

    .line 56
    goto :goto_0

    .line 52
    :pswitch_2
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroidx/camera/core/ImageCapture$Builder;->setFlashMode(I)Landroidx/camera/core/ImageCapture$Builder;

    .line 53
    nop

    .line 62
    :cond_1
    :goto_0
    if-eqz p1, :cond_2

    .line 63
    invoke-virtual {v0, p1}, Landroidx/camera/core/ImageCapture$Builder;->setResolutionSelector(Landroidx/camera/core/resolutionselector/ResolutionSelector;)Landroidx/camera/core/ImageCapture$Builder;

    .line 65
    :cond_2
    invoke-virtual {v0}, Landroidx/camera/core/ImageCapture$Builder;->build()Landroidx/camera/core/ImageCapture;

    move-result-object v1

    return-object v1

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public resolutionSelector(Landroidx/camera/core/ImageCapture;)Landroidx/camera/core/resolutionselector/ResolutionSelector;
    .locals 1
    .param p1, "pigeonInstance"    # Landroidx/camera/core/ImageCapture;

    .line 116
    invoke-virtual {p1}, Landroidx/camera/core/ImageCapture;->getResolutionSelector()Landroidx/camera/core/resolutionselector/ResolutionSelector;

    move-result-object v0

    return-object v0
.end method

.method public setFlashMode(Landroidx/camera/core/ImageCapture;Lio/flutter/plugins/camerax/CameraXFlashMode;)V
    .locals 3
    .param p1, "pigeonInstance"    # Landroidx/camera/core/ImageCapture;
    .param p2, "flashMode"    # Lio/flutter/plugins/camerax/CameraXFlashMode;

    .line 71
    const/4 v0, -0x1

    .line 72
    .local v0, "nativeFlashMode":I
    sget-object v1, Lio/flutter/plugins/camerax/ImageCaptureProxyApi$2;->$SwitchMap$io$flutter$plugins$camerax$CameraXFlashMode:[I

    invoke-virtual {p2}, Lio/flutter/plugins/camerax/CameraXFlashMode;->ordinal()I

    move-result v2

    aget v1, v1, v2

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    .line 80
    :pswitch_0
    const/4 v0, 0x1

    goto :goto_0

    .line 77
    :pswitch_1
    const/4 v0, 0x2

    .line 78
    goto :goto_0

    .line 74
    :pswitch_2
    const/4 v0, 0x0

    .line 75
    nop

    .line 82
    :goto_0
    invoke-virtual {p1, v0}, Landroidx/camera/core/ImageCapture;->setFlashMode(I)V

    .line 83
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public setTargetRotation(Landroidx/camera/core/ImageCapture;J)V
    .locals 1
    .param p1, "pigeonInstance"    # Landroidx/camera/core/ImageCapture;
    .param p2, "rotation"    # J

    .line 110
    long-to-int v0, p2

    invoke-virtual {p1, v0}, Landroidx/camera/core/ImageCapture;->setTargetRotation(I)V

    .line 111
    return-void
.end method

.method public takePicture(Landroidx/camera/core/ImageCapture;Lio/flutter/plugins/camerax/SystemServicesManager;Lkotlin/jvm/functions/Function1;)V
    .locals 5
    .param p1, "pigeonInstance"    # Landroidx/camera/core/ImageCapture;
    .param p2, "systemServicesManager"    # Lio/flutter/plugins/camerax/SystemServicesManager;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/camera/core/ImageCapture;",
            "Lio/flutter/plugins/camerax/SystemServicesManager;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lkotlin/Result<",
            "Ljava/lang/String;",
            ">;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    .line 90
    .local p3, "callback":Lkotlin/jvm/functions/Function1;, "Lkotlin/jvm/functions/Function1<-Lkotlin/Result<Ljava/lang/String;>;Lkotlin/Unit;>;"
    invoke-virtual {p0}, Lio/flutter/plugins/camerax/ImageCaptureProxyApi;->getPigeonRegistrar()Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    move-result-object v0

    invoke-virtual {v0}, Lio/flutter/plugins/camerax/ProxyApiRegistrar;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v0

    .line 93
    .local v0, "outputDir":Ljava/io/File;
    :try_start_0
    const-string v1, "CAP"

    const-string v2, ".jpg"

    invoke-static {v1, v2, v0}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    .line 97
    .local v1, "temporaryCaptureFile":Ljava/io/File;
    nop

    .line 99
    nop

    .line 100
    invoke-virtual {p0, v1}, Lio/flutter/plugins/camerax/ImageCaptureProxyApi;->createImageCaptureOutputFileOptions(Ljava/io/File;)Landroidx/camera/core/ImageCapture$OutputFileOptions;

    move-result-object v2

    .line 101
    .local v2, "outputFileOptions":Landroidx/camera/core/ImageCapture$OutputFileOptions;
    nop

    .line 102
    invoke-virtual {p0, v1, p2, p3}, Lio/flutter/plugins/camerax/ImageCaptureProxyApi;->createOnImageSavedCallback(Ljava/io/File;Lio/flutter/plugins/camerax/SystemServicesManager;Lkotlin/jvm/functions/Function1;)Landroidx/camera/core/ImageCapture$OnImageSavedCallback;

    move-result-object v3

    .line 104
    .local v3, "onImageSavedCallback":Landroidx/camera/core/ImageCapture$OnImageSavedCallback;
    nop

    .line 105
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v4

    .line 104
    invoke-virtual {p1, v2, v4, v3}, Landroidx/camera/core/ImageCapture;->takePicture(Landroidx/camera/core/ImageCapture$OutputFileOptions;Ljava/util/concurrent/Executor;Landroidx/camera/core/ImageCapture$OnImageSavedCallback;)V

    .line 106
    return-void

    .line 94
    .end local v1    # "temporaryCaptureFile":Ljava/io/File;
    .end local v2    # "outputFileOptions":Landroidx/camera/core/ImageCapture$OutputFileOptions;
    .end local v3    # "onImageSavedCallback":Landroidx/camera/core/ImageCapture$OnImageSavedCallback;
    :catch_0
    move-exception v1

    goto :goto_0

    :catch_1
    move-exception v1

    .line 95
    .local v1, "e":Ljava/lang/Exception;
    :goto_0
    invoke-static {v1, p3}, Lio/flutter/plugins/camerax/ResultCompat;->failure(Ljava/lang/Throwable;Ljava/lang/Object;)V

    .line 96
    return-void
.end method
