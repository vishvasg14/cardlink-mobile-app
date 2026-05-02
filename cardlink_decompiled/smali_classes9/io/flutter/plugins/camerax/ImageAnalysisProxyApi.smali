.class Lio/flutter/plugins/camerax/ImageAnalysisProxyApi;
.super Lio/flutter/plugins/camerax/PigeonApiImageAnalysis;
.source "ImageAnalysisProxyApi.java"


# static fields
.field static final CLEAR_FINALIZED_WEAK_REFERENCES_INTERVAL_FOR_IMAGE_ANALYSIS:J = 0x3e8L


# direct methods
.method constructor <init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V
    .locals 0
    .param p1, "pigeonRegistrar"    # Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    .line 58
    invoke-direct {p0, p1}, Lio/flutter/plugins/camerax/PigeonApiImageAnalysis;-><init>(Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;)V

    .line 59
    return-void
.end method


# virtual methods
.method public clearAnalyzer(Landroidx/camera/core/ImageAnalysis;)V
    .locals 3
    .param p1, "pigeonInstance"    # Landroidx/camera/core/ImageAnalysis;

    .line 79
    invoke-virtual {p1}, Landroidx/camera/core/ImageAnalysis;->clearAnalyzer()V

    .line 80
    invoke-virtual {p0}, Lio/flutter/plugins/camerax/ImageAnalysisProxyApi;->getPigeonRegistrar()Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    move-result-object v0

    .line 81
    invoke-virtual {v0}, Lio/flutter/plugins/camerax/ProxyApiRegistrar;->getInstanceManager()Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;

    move-result-object v0

    .line 83
    invoke-virtual {p0}, Lio/flutter/plugins/camerax/ImageAnalysisProxyApi;->getPigeonRegistrar()Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    move-result-object v1

    invoke-virtual {v1}, Lio/flutter/plugins/camerax/ProxyApiRegistrar;->getDefaultClearFinalizedWeakReferencesInterval()J

    move-result-wide v1

    .line 82
    invoke-virtual {v0, v1, v2}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;->setClearFinalizedWeakReferencesInterval(J)V

    .line 84
    return-void
.end method

.method public bridge synthetic getPigeonRegistrar()Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;
    .locals 1

    .line 23
    invoke-virtual {p0}, Lio/flutter/plugins/camerax/ImageAnalysisProxyApi;->getPigeonRegistrar()Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    move-result-object v0

    return-object v0
.end method

.method public getPigeonRegistrar()Lio/flutter/plugins/camerax/ProxyApiRegistrar;
    .locals 1

    .line 64
    invoke-super {p0}, Lio/flutter/plugins/camerax/PigeonApiImageAnalysis;->getPigeonRegistrar()Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;

    move-result-object v0

    check-cast v0, Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    return-object v0
.end method

.method public pigeon_defaultConstructor(Landroidx/camera/core/resolutionselector/ResolutionSelector;Ljava/lang/Long;Landroid/util/Range;Ljava/lang/Long;)Landroidx/camera/core/ImageAnalysis;
    .locals 3
    .param p1, "resolutionSelector"    # Landroidx/camera/core/resolutionselector/ResolutionSelector;
    .param p2, "targetRotation"    # Ljava/lang/Long;
    .param p4, "outputImageFormat"    # Ljava/lang/Long;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/camera/core/resolutionselector/ResolutionSelector;",
            "Ljava/lang/Long;",
            "Landroid/util/Range<",
            "*>;",
            "Ljava/lang/Long;",
            ")",
            "Landroidx/camera/core/ImageAnalysis;"
        }
    .end annotation

    .line 36
    .local p3, "targetFpsRange":Landroid/util/Range;, "Landroid/util/Range<*>;"
    new-instance v0, Landroidx/camera/core/ImageAnalysis$Builder;

    invoke-direct {v0}, Landroidx/camera/core/ImageAnalysis$Builder;-><init>()V

    .line 37
    .local v0, "builder":Landroidx/camera/core/ImageAnalysis$Builder;
    if-eqz p1, :cond_0

    .line 38
    invoke-virtual {v0, p1}, Landroidx/camera/core/ImageAnalysis$Builder;->setResolutionSelector(Landroidx/camera/core/resolutionselector/ResolutionSelector;)Landroidx/camera/core/ImageAnalysis$Builder;

    .line 40
    :cond_0
    if-eqz p2, :cond_1

    .line 41
    invoke-virtual {p2}, Ljava/lang/Long;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Landroidx/camera/core/ImageAnalysis$Builder;->setTargetRotation(I)Landroidx/camera/core/ImageAnalysis$Builder;

    .line 44
    :cond_1
    if-eqz p4, :cond_2

    .line 45
    invoke-virtual {p4}, Ljava/lang/Long;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Landroidx/camera/core/ImageAnalysis$Builder;->setOutputImageFormat(I)Landroidx/camera/core/ImageAnalysis$Builder;

    .line 48
    :cond_2
    if-eqz p3, :cond_3

    .line 49
    new-instance v1, Landroidx/camera/camera2/interop/Camera2Interop$Extender;

    invoke-direct {v1, v0}, Landroidx/camera/camera2/interop/Camera2Interop$Extender;-><init>(Landroidx/camera/core/ExtendableBuilder;)V

    .line 50
    .local v1, "extender":Landroidx/camera/camera2/interop/Camera2Interop$Extender;, "Landroidx/camera/camera2/interop/Camera2Interop$Extender<Landroidx/camera/core/ImageAnalysis;>;"
    sget-object v2, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_TARGET_FPS_RANGE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {v1, v2, p3}, Landroidx/camera/camera2/interop/Camera2Interop$Extender;->setCaptureRequestOption(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)Landroidx/camera/camera2/interop/Camera2Interop$Extender;

    .line 54
    .end local v1    # "extender":Landroidx/camera/camera2/interop/Camera2Interop$Extender;, "Landroidx/camera/camera2/interop/Camera2Interop$Extender<Landroidx/camera/core/ImageAnalysis;>;"
    :cond_3
    invoke-virtual {v0}, Landroidx/camera/core/ImageAnalysis$Builder;->build()Landroidx/camera/core/ImageAnalysis;

    move-result-object v1

    return-object v1
.end method

.method public resolutionSelector(Landroidx/camera/core/ImageAnalysis;)Landroidx/camera/core/resolutionselector/ResolutionSelector;
    .locals 1
    .param p1, "pigeonInstance"    # Landroidx/camera/core/ImageAnalysis;

    .line 94
    invoke-virtual {p1}, Landroidx/camera/core/ImageAnalysis;->getResolutionSelector()Landroidx/camera/core/resolutionselector/ResolutionSelector;

    move-result-object v0

    return-object v0
.end method

.method public setAnalyzer(Landroidx/camera/core/ImageAnalysis;Landroidx/camera/core/ImageAnalysis$Analyzer;)V
    .locals 3
    .param p1, "pigeonInstance"    # Landroidx/camera/core/ImageAnalysis;
    .param p2, "analyzer"    # Landroidx/camera/core/ImageAnalysis$Analyzer;

    .line 69
    invoke-virtual {p0}, Lio/flutter/plugins/camerax/ImageAnalysisProxyApi;->getPigeonRegistrar()Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    move-result-object v0

    .line 70
    invoke-virtual {v0}, Lio/flutter/plugins/camerax/ProxyApiRegistrar;->getInstanceManager()Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;

    move-result-object v0

    .line 71
    const-wide/16 v1, 0x3e8

    invoke-virtual {v0, v1, v2}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;->setClearFinalizedWeakReferencesInterval(J)V

    .line 73
    nop

    .line 74
    invoke-virtual {p0}, Lio/flutter/plugins/camerax/ImageAnalysisProxyApi;->getPigeonRegistrar()Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    move-result-object v0

    invoke-virtual {v0}, Lio/flutter/plugins/camerax/ProxyApiRegistrar;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroidx/core/content/ContextCompat;->getMainExecutor(Landroid/content/Context;)Ljava/util/concurrent/Executor;

    move-result-object v0

    .line 73
    invoke-virtual {p1, v0, p2}, Landroidx/camera/core/ImageAnalysis;->setAnalyzer(Ljava/util/concurrent/Executor;Landroidx/camera/core/ImageAnalysis$Analyzer;)V

    .line 75
    return-void
.end method

.method public setTargetRotation(Landroidx/camera/core/ImageAnalysis;J)V
    .locals 1
    .param p1, "pigeonInstance"    # Landroidx/camera/core/ImageAnalysis;
    .param p2, "rotation"    # J

    .line 88
    long-to-int v0, p2

    invoke-virtual {p1, v0}, Landroidx/camera/core/ImageAnalysis;->setTargetRotation(I)V

    .line 89
    return-void
.end method
