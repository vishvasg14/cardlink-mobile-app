.class public Lio/flutter/plugins/camerax/ProxyApiRegistrar;
.super Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;
.source "ProxyApiRegistrar.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/flutter/plugins/camerax/ProxyApiRegistrar$FlutterMethodRunnable;
    }
.end annotation


# instance fields
.field private final cameraPermissionsManager:Lio/flutter/plugins/camerax/CameraPermissionsManager;

.field private context:Landroid/content/Context;

.field private permissionsRegistry:Lio/flutter/plugins/camerax/CameraPermissionsManager$PermissionsRegistry;

.field private previewProxyApi:Lio/flutter/plugins/camerax/PreviewProxyApi;

.field private final textureRegistry:Lio/flutter/view/TextureRegistry;


# direct methods
.method public constructor <init>(Lio/flutter/plugin/common/BinaryMessenger;Landroid/content/Context;Lio/flutter/view/TextureRegistry;)V
    .locals 1
    .param p1, "binaryMessenger"    # Lio/flutter/plugin/common/BinaryMessenger;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "textureRegistry"    # Lio/flutter/view/TextureRegistry;

    .line 69
    invoke-direct {p0, p1}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;-><init>(Lio/flutter/plugin/common/BinaryMessenger;)V

    .line 23
    new-instance v0, Lio/flutter/plugins/camerax/CameraPermissionsManager;

    invoke-direct {v0}, Lio/flutter/plugins/camerax/CameraPermissionsManager;-><init>()V

    iput-object v0, p0, Lio/flutter/plugins/camerax/ProxyApiRegistrar;->cameraPermissionsManager:Lio/flutter/plugins/camerax/CameraPermissionsManager;

    .line 70
    iput-object p2, p0, Lio/flutter/plugins/camerax/ProxyApiRegistrar;->context:Landroid/content/Context;

    .line 71
    iput-object p3, p0, Lio/flutter/plugins/camerax/ProxyApiRegistrar;->textureRegistry:Lio/flutter/view/TextureRegistry;

    .line 72
    return-void
.end method


# virtual methods
.method public getActivity()Landroid/app/Activity;
    .locals 1

    .line 97
    iget-object v0, p0, Lio/flutter/plugins/camerax/ProxyApiRegistrar;->context:Landroid/content/Context;

    instance-of v0, v0, Landroid/app/Activity;

    if-eqz v0, :cond_0

    .line 98
    iget-object v0, p0, Lio/flutter/plugins/camerax/ProxyApiRegistrar;->context:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    return-object v0

    .line 101
    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getCameraPermissionsManager()Lio/flutter/plugins/camerax/CameraPermissionsManager;
    .locals 1

    .line 121
    iget-object v0, p0, Lio/flutter/plugins/camerax/ProxyApiRegistrar;->cameraPermissionsManager:Lio/flutter/plugins/camerax/CameraPermissionsManager;

    return-object v0
.end method

.method public getContext()Landroid/content/Context;
    .locals 1

    .line 92
    iget-object v0, p0, Lio/flutter/plugins/camerax/ProxyApiRegistrar;->context:Landroid/content/Context;

    return-object v0
.end method

.method getDefaultClearFinalizedWeakReferencesInterval()J
    .locals 2

    .line 140
    const-wide/16 v0, 0xbb8

    return-wide v0
.end method

.method getDisplay()Landroid/view/Display;
    .locals 2

    .line 147
    invoke-virtual {p0}, Lio/flutter/plugins/camerax/ProxyApiRegistrar;->getActivity()Landroid/app/Activity;

    move-result-object v0

    .line 148
    .local v0, "activity":Landroid/app/Activity;
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 152
    :cond_0
    const/16 v1, 0x1e

    invoke-virtual {p0, v1}, Lio/flutter/plugins/camerax/ProxyApiRegistrar;->sdkIsAtLeast(I)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 153
    invoke-virtual {v0}, Landroid/app/Activity;->getDisplay()Landroid/view/Display;

    move-result-object v1

    return-object v1

    .line 155
    :cond_1
    const-string v1, "window"

    invoke-virtual {v0, v1}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/WindowManager;

    .line 156
    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    .line 155
    return-object v1

    .line 149
    :cond_2
    :goto_0
    const/4 v1, 0x0

    return-object v1
.end method

.method public getLifecycleOwner()Landroidx/lifecycle/LifecycleOwner;
    .locals 2

    .line 110
    iget-object v0, p0, Lio/flutter/plugins/camerax/ProxyApiRegistrar;->context:Landroid/content/Context;

    instance-of v0, v0, Landroidx/lifecycle/LifecycleOwner;

    if-eqz v0, :cond_0

    .line 111
    iget-object v0, p0, Lio/flutter/plugins/camerax/ProxyApiRegistrar;->context:Landroid/content/Context;

    check-cast v0, Landroidx/lifecycle/LifecycleOwner;

    return-object v0

    .line 112
    :cond_0
    iget-object v0, p0, Lio/flutter/plugins/camerax/ProxyApiRegistrar;->context:Landroid/content/Context;

    instance-of v0, v0, Landroid/app/Activity;

    if-eqz v0, :cond_1

    .line 113
    new-instance v0, Lio/flutter/plugins/camerax/ProxyLifecycleProvider;

    iget-object v1, p0, Lio/flutter/plugins/camerax/ProxyApiRegistrar;->context:Landroid/content/Context;

    check-cast v1, Landroid/app/Activity;

    invoke-direct {v0, v1}, Lio/flutter/plugins/camerax/ProxyLifecycleProvider;-><init>(Landroid/app/Activity;)V

    return-object v0

    .line 116
    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method getPermissionsRegistry()Lio/flutter/plugins/camerax/CameraPermissionsManager$PermissionsRegistry;
    .locals 1

    .line 131
    iget-object v0, p0, Lio/flutter/plugins/camerax/ProxyApiRegistrar;->permissionsRegistry:Lio/flutter/plugins/camerax/CameraPermissionsManager$PermissionsRegistry;

    return-object v0
.end method

.method public getPigeonApiAnalyzer()Lio/flutter/plugins/camerax/PigeonApiAnalyzer;
    .locals 1

    .line 316
    new-instance v0, Lio/flutter/plugins/camerax/AnalyzerProxyApi;

    invoke-direct {v0, p0}, Lio/flutter/plugins/camerax/AnalyzerProxyApi;-><init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V

    return-object v0
.end method

.method public getPigeonApiAspectRatioStrategy()Lio/flutter/plugins/camerax/PigeonApiAspectRatioStrategy;
    .locals 1

    .line 286
    new-instance v0, Lio/flutter/plugins/camerax/AspectRatioStrategyProxyApi;

    invoke-direct {v0, p0}, Lio/flutter/plugins/camerax/AspectRatioStrategyProxyApi;-><init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V

    return-object v0
.end method

.method public getPigeonApiCamera()Lio/flutter/plugins/camerax/PigeonApiCamera;
    .locals 1

    .line 211
    new-instance v0, Lio/flutter/plugins/camerax/CameraProxyApi;

    invoke-direct {v0, p0}, Lio/flutter/plugins/camerax/CameraProxyApi;-><init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V

    return-object v0
.end method

.method public getPigeonApiCamera2CameraControl()Lio/flutter/plugins/camerax/PigeonApiCamera2CameraControl;
    .locals 1

    .line 394
    new-instance v0, Lio/flutter/plugins/camerax/Camera2CameraControlProxyApi;

    invoke-direct {v0, p0}, Lio/flutter/plugins/camerax/Camera2CameraControlProxyApi;-><init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V

    return-object v0
.end method

.method public getPigeonApiCamera2CameraInfo()Lio/flutter/plugins/camerax/PigeonApiCamera2CameraInfo;
    .locals 1

    .line 412
    new-instance v0, Lio/flutter/plugins/camerax/Camera2CameraInfoProxyApi;

    invoke-direct {v0, p0}, Lio/flutter/plugins/camerax/Camera2CameraInfoProxyApi;-><init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V

    return-object v0
.end method

.method public getPigeonApiCameraCharacteristics()Lio/flutter/plugins/camerax/PigeonApiCameraCharacteristics;
    .locals 1

    .line 406
    new-instance v0, Lio/flutter/plugins/camerax/CameraCharacteristicsProxyApi;

    invoke-direct {v0, p0}, Lio/flutter/plugins/camerax/CameraCharacteristicsProxyApi;-><init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V

    return-object v0
.end method

.method public getPigeonApiCameraControl()Lio/flutter/plugins/camerax/PigeonApiCameraControl;
    .locals 1

    .line 358
    new-instance v0, Lio/flutter/plugins/camerax/CameraControlProxyApi;

    invoke-direct {v0, p0}, Lio/flutter/plugins/camerax/CameraControlProxyApi;-><init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V

    return-object v0
.end method

.method public getPigeonApiCameraInfo()Lio/flutter/plugins/camerax/PigeonApiCameraInfo;
    .locals 1

    .line 193
    new-instance v0, Lio/flutter/plugins/camerax/CameraInfoProxyApi;

    invoke-direct {v0, p0}, Lio/flutter/plugins/camerax/CameraInfoProxyApi;-><init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V

    return-object v0
.end method

.method public getPigeonApiCameraIntegerRange()Lio/flutter/plugins/camerax/PigeonApiCameraIntegerRange;
    .locals 1

    .line 175
    new-instance v0, Lio/flutter/plugins/camerax/CameraIntegerRangeProxyApi;

    invoke-direct {v0, p0}, Lio/flutter/plugins/camerax/CameraIntegerRangeProxyApi;-><init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V

    return-object v0
.end method

.method public getPigeonApiCameraPermissionsError()Lio/flutter/plugins/camerax/CameraPermissionsErrorProxyApi;
    .locals 1

    .line 431
    new-instance v0, Lio/flutter/plugins/camerax/CameraPermissionsErrorProxyApi;

    invoke-direct {v0, p0}, Lio/flutter/plugins/camerax/CameraPermissionsErrorProxyApi;-><init>(Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;)V

    return-object v0
.end method

.method public bridge synthetic getPigeonApiCameraPermissionsError()Lio/flutter/plugins/camerax/PigeonApiCameraPermissionsError;
    .locals 1

    .line 22
    invoke-virtual {p0}, Lio/flutter/plugins/camerax/ProxyApiRegistrar;->getPigeonApiCameraPermissionsError()Lio/flutter/plugins/camerax/CameraPermissionsErrorProxyApi;

    move-result-object v0

    return-object v0
.end method

.method public getPigeonApiCameraSelector()Lio/flutter/plugins/camerax/PigeonApiCameraSelector;
    .locals 1

    .line 199
    new-instance v0, Lio/flutter/plugins/camerax/CameraSelectorProxyApi;

    invoke-direct {v0, p0}, Lio/flutter/plugins/camerax/CameraSelectorProxyApi;-><init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V

    return-object v0
.end method

.method public getPigeonApiCameraSize()Lio/flutter/plugins/camerax/PigeonApiCameraSize;
    .locals 1

    .line 163
    new-instance v0, Lio/flutter/plugins/camerax/CameraSizeProxyApi;

    invoke-direct {v0, p0}, Lio/flutter/plugins/camerax/CameraSizeProxyApi;-><init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V

    return-object v0
.end method

.method public getPigeonApiCameraState()Lio/flutter/plugins/camerax/PigeonApiCameraState;
    .locals 1

    .line 292
    new-instance v0, Lio/flutter/plugins/camerax/CameraStateProxyApi;

    invoke-direct {v0, p0}, Lio/flutter/plugins/camerax/CameraStateProxyApi;-><init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V

    return-object v0
.end method

.method public getPigeonApiCameraStateStateError()Lio/flutter/plugins/camerax/PigeonApiCameraStateStateError;
    .locals 1

    .line 322
    new-instance v0, Lio/flutter/plugins/camerax/CameraStateStateErrorProxyApi;

    invoke-direct {v0, p0}, Lio/flutter/plugins/camerax/CameraStateStateErrorProxyApi;-><init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V

    return-object v0
.end method

.method public getPigeonApiCaptureRequest()Lio/flutter/plugins/camerax/PigeonApiCaptureRequest;
    .locals 1

    .line 382
    new-instance v0, Lio/flutter/plugins/camerax/CaptureRequestProxyApi;

    invoke-direct {v0, p0}, Lio/flutter/plugins/camerax/CaptureRequestProxyApi;-><init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V

    return-object v0
.end method

.method public getPigeonApiCaptureRequestOptions()Lio/flutter/plugins/camerax/PigeonApiCaptureRequestOptions;
    .locals 1

    .line 388
    new-instance v0, Lio/flutter/plugins/camerax/CaptureRequestOptionsProxyApi;

    invoke-direct {v0, p0}, Lio/flutter/plugins/camerax/CaptureRequestOptionsProxyApi;-><init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V

    return-object v0
.end method

.method public getPigeonApiDeviceOrientationManager()Lio/flutter/plugins/camerax/DeviceOrientationManagerProxyApi;
    .locals 1

    .line 223
    new-instance v0, Lio/flutter/plugins/camerax/DeviceOrientationManagerProxyApi;

    invoke-direct {v0, p0}, Lio/flutter/plugins/camerax/DeviceOrientationManagerProxyApi;-><init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V

    return-object v0
.end method

.method public bridge synthetic getPigeonApiDeviceOrientationManager()Lio/flutter/plugins/camerax/PigeonApiDeviceOrientationManager;
    .locals 1

    .line 22
    invoke-virtual {p0}, Lio/flutter/plugins/camerax/ProxyApiRegistrar;->getPigeonApiDeviceOrientationManager()Lio/flutter/plugins/camerax/DeviceOrientationManagerProxyApi;

    move-result-object v0

    return-object v0
.end method

.method public getPigeonApiDisplayOrientedMeteringPointFactory()Lio/flutter/plugins/camerax/PigeonApiDisplayOrientedMeteringPointFactory;
    .locals 1

    .line 425
    new-instance v0, Lio/flutter/plugins/camerax/DisplayOrientedMeteringPointFactoryProxyApi;

    invoke-direct {v0, p0}, Lio/flutter/plugins/camerax/DisplayOrientedMeteringPointFactoryProxyApi;-><init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V

    return-object v0
.end method

.method public getPigeonApiExposureState()Lio/flutter/plugins/camerax/PigeonApiExposureState;
    .locals 1

    .line 298
    new-instance v0, Lio/flutter/plugins/camerax/ExposureStateProxyApi;

    invoke-direct {v0, p0}, Lio/flutter/plugins/camerax/ExposureStateProxyApi;-><init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V

    return-object v0
.end method

.method public getPigeonApiFallbackStrategy()Lio/flutter/plugins/camerax/PigeonApiFallbackStrategy;
    .locals 1

    .line 352
    new-instance v0, Lio/flutter/plugins/camerax/FallbackStrategyProxyApi;

    invoke-direct {v0, p0}, Lio/flutter/plugins/camerax/FallbackStrategyProxyApi;-><init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V

    return-object v0
.end method

.method public getPigeonApiFocusMeteringAction()Lio/flutter/plugins/camerax/PigeonApiFocusMeteringAction;
    .locals 1

    .line 370
    new-instance v0, Lio/flutter/plugins/camerax/FocusMeteringActionProxyApi;

    invoke-direct {v0, p0}, Lio/flutter/plugins/camerax/FocusMeteringActionProxyApi;-><init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V

    return-object v0
.end method

.method public getPigeonApiFocusMeteringActionBuilder()Lio/flutter/plugins/camerax/PigeonApiFocusMeteringActionBuilder;
    .locals 1

    .line 364
    new-instance v0, Lio/flutter/plugins/camerax/FocusMeteringActionBuilderProxyApi;

    invoke-direct {v0, p0}, Lio/flutter/plugins/camerax/FocusMeteringActionBuilderProxyApi;-><init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V

    return-object v0
.end method

.method public getPigeonApiFocusMeteringResult()Lio/flutter/plugins/camerax/PigeonApiFocusMeteringResult;
    .locals 1

    .line 376
    new-instance v0, Lio/flutter/plugins/camerax/FocusMeteringResultProxyApi;

    invoke-direct {v0, p0}, Lio/flutter/plugins/camerax/FocusMeteringResultProxyApi;-><init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V

    return-object v0
.end method

.method public getPigeonApiImageAnalysis()Lio/flutter/plugins/camerax/PigeonApiImageAnalysis;
    .locals 1

    .line 310
    new-instance v0, Lio/flutter/plugins/camerax/ImageAnalysisProxyApi;

    invoke-direct {v0, p0}, Lio/flutter/plugins/camerax/ImageAnalysisProxyApi;-><init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V

    return-object v0
.end method

.method public getPigeonApiImageCapture()Lio/flutter/plugins/camerax/PigeonApiImageCapture;
    .locals 1

    .line 268
    new-instance v0, Lio/flutter/plugins/camerax/ImageCaptureProxyApi;

    invoke-direct {v0, p0}, Lio/flutter/plugins/camerax/ImageCaptureProxyApi;-><init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V

    return-object v0
.end method

.method public getPigeonApiImageProxy()Lio/flutter/plugins/camerax/PigeonApiImageProxy;
    .locals 1

    .line 334
    new-instance v0, Lio/flutter/plugins/camerax/ImageProxyProxyApi;

    invoke-direct {v0, p0}, Lio/flutter/plugins/camerax/ImageProxyProxyApi;-><init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V

    return-object v0
.end method

.method public getPigeonApiImageProxyUtils()Lio/flutter/plugins/camerax/PigeonApiImageProxyUtils;
    .locals 1

    .line 437
    new-instance v0, Lio/flutter/plugins/camerax/ImageProxyUtilsProxyApi;

    invoke-direct {v0, p0}, Lio/flutter/plugins/camerax/ImageProxyUtilsProxyApi;-><init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V

    return-object v0
.end method

.method public getPigeonApiLiveData()Lio/flutter/plugins/camerax/PigeonApiLiveData;
    .locals 1

    .line 328
    new-instance v0, Lio/flutter/plugins/camerax/LiveDataProxyApi;

    invoke-direct {v0, p0}, Lio/flutter/plugins/camerax/LiveDataProxyApi;-><init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V

    return-object v0
.end method

.method public getPigeonApiMeteringPoint()Lio/flutter/plugins/camerax/PigeonApiMeteringPoint;
    .locals 1

    .line 181
    new-instance v0, Lio/flutter/plugins/camerax/MeteringPointProxyApi;

    invoke-direct {v0, p0}, Lio/flutter/plugins/camerax/MeteringPointProxyApi;-><init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V

    return-object v0
.end method

.method public getPigeonApiMeteringPointFactory()Lio/flutter/plugins/camerax/PigeonApiMeteringPointFactory;
    .locals 1

    .line 418
    new-instance v0, Lio/flutter/plugins/camerax/MeteringPointFactoryProxyApi;

    invoke-direct {v0, p0}, Lio/flutter/plugins/camerax/MeteringPointFactoryProxyApi;-><init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V

    return-object v0
.end method

.method public getPigeonApiObserver()Lio/flutter/plugins/camerax/PigeonApiObserver;
    .locals 1

    .line 187
    new-instance v0, Lio/flutter/plugins/camerax/ObserverProxyApi;

    invoke-direct {v0, p0}, Lio/flutter/plugins/camerax/ObserverProxyApi;-><init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V

    return-object v0
.end method

.method public getPigeonApiPendingRecording()Lio/flutter/plugins/camerax/PigeonApiPendingRecording;
    .locals 1

    .line 256
    new-instance v0, Lio/flutter/plugins/camerax/PendingRecordingProxyApi;

    invoke-direct {v0, p0}, Lio/flutter/plugins/camerax/PendingRecordingProxyApi;-><init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V

    return-object v0
.end method

.method public getPigeonApiPlaneProxy()Lio/flutter/plugins/camerax/PigeonApiPlaneProxy;
    .locals 1

    .line 340
    new-instance v0, Lio/flutter/plugins/camerax/PlaneProxyProxyApi;

    invoke-direct {v0, p0}, Lio/flutter/plugins/camerax/PlaneProxyProxyApi;-><init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V

    return-object v0
.end method

.method public getPigeonApiPreview()Lio/flutter/plugins/camerax/PigeonApiPreview;
    .locals 1

    .line 229
    iget-object v0, p0, Lio/flutter/plugins/camerax/ProxyApiRegistrar;->previewProxyApi:Lio/flutter/plugins/camerax/PreviewProxyApi;

    if-nez v0, :cond_0

    .line 230
    new-instance v0, Lio/flutter/plugins/camerax/PreviewProxyApi;

    invoke-direct {v0, p0}, Lio/flutter/plugins/camerax/PreviewProxyApi;-><init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V

    iput-object v0, p0, Lio/flutter/plugins/camerax/ProxyApiRegistrar;->previewProxyApi:Lio/flutter/plugins/camerax/PreviewProxyApi;

    .line 232
    :cond_0
    iget-object v0, p0, Lio/flutter/plugins/camerax/ProxyApiRegistrar;->previewProxyApi:Lio/flutter/plugins/camerax/PreviewProxyApi;

    return-object v0
.end method

.method public getPigeonApiProcessCameraProvider()Lio/flutter/plugins/camerax/PigeonApiProcessCameraProvider;
    .locals 1

    .line 205
    new-instance v0, Lio/flutter/plugins/camerax/ProcessCameraProviderProxyApi;

    invoke-direct {v0, p0}, Lio/flutter/plugins/camerax/ProcessCameraProviderProxyApi;-><init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V

    return-object v0
.end method

.method public getPigeonApiQualitySelector()Lio/flutter/plugins/camerax/PigeonApiQualitySelector;
    .locals 1

    .line 346
    new-instance v0, Lio/flutter/plugins/camerax/QualitySelectorProxyApi;

    invoke-direct {v0, p0}, Lio/flutter/plugins/camerax/QualitySelectorProxyApi;-><init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V

    return-object v0
.end method

.method public getPigeonApiRecorder()Lio/flutter/plugins/camerax/PigeonApiRecorder;
    .locals 1

    .line 244
    new-instance v0, Lio/flutter/plugins/camerax/RecorderProxyApi;

    invoke-direct {v0, p0}, Lio/flutter/plugins/camerax/RecorderProxyApi;-><init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V

    return-object v0
.end method

.method public getPigeonApiRecording()Lio/flutter/plugins/camerax/PigeonApiRecording;
    .locals 1

    .line 262
    new-instance v0, Lio/flutter/plugins/camerax/RecordingProxyApi;

    invoke-direct {v0, p0}, Lio/flutter/plugins/camerax/RecordingProxyApi;-><init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V

    return-object v0
.end method

.method public getPigeonApiResolutionFilter()Lio/flutter/plugins/camerax/PigeonApiResolutionFilter;
    .locals 1

    .line 400
    new-instance v0, Lio/flutter/plugins/camerax/ResolutionFilterProxyApi;

    invoke-direct {v0, p0}, Lio/flutter/plugins/camerax/ResolutionFilterProxyApi;-><init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V

    return-object v0
.end method

.method public getPigeonApiResolutionInfo()Lio/flutter/plugins/camerax/PigeonApiResolutionInfo;
    .locals 1

    .line 169
    new-instance v0, Lio/flutter/plugins/camerax/ResolutionInfoProxyApi;

    invoke-direct {v0, p0}, Lio/flutter/plugins/camerax/ResolutionInfoProxyApi;-><init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V

    return-object v0
.end method

.method public getPigeonApiResolutionSelector()Lio/flutter/plugins/camerax/PigeonApiResolutionSelector;
    .locals 1

    .line 280
    new-instance v0, Lio/flutter/plugins/camerax/ResolutionSelectorProxyApi;

    invoke-direct {v0, p0}, Lio/flutter/plugins/camerax/ResolutionSelectorProxyApi;-><init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V

    return-object v0
.end method

.method public getPigeonApiResolutionStrategy()Lio/flutter/plugins/camerax/PigeonApiResolutionStrategy;
    .locals 1

    .line 274
    new-instance v0, Lio/flutter/plugins/camerax/ResolutionStrategyProxyApi;

    invoke-direct {v0, p0}, Lio/flutter/plugins/camerax/ResolutionStrategyProxyApi;-><init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V

    return-object v0
.end method

.method public bridge synthetic getPigeonApiSystemServicesManager()Lio/flutter/plugins/camerax/PigeonApiSystemServicesManager;
    .locals 1

    .line 22
    invoke-virtual {p0}, Lio/flutter/plugins/camerax/ProxyApiRegistrar;->getPigeonApiSystemServicesManager()Lio/flutter/plugins/camerax/SystemServicesManagerProxyApi;

    move-result-object v0

    return-object v0
.end method

.method public getPigeonApiSystemServicesManager()Lio/flutter/plugins/camerax/SystemServicesManagerProxyApi;
    .locals 1

    .line 217
    new-instance v0, Lio/flutter/plugins/camerax/SystemServicesManagerProxyApi;

    invoke-direct {v0, p0}, Lio/flutter/plugins/camerax/SystemServicesManagerProxyApi;-><init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V

    return-object v0
.end method

.method public getPigeonApiVideoCapture()Lio/flutter/plugins/camerax/PigeonApiVideoCapture;
    .locals 1

    .line 238
    new-instance v0, Lio/flutter/plugins/camerax/VideoCaptureProxyApi;

    invoke-direct {v0, p0}, Lio/flutter/plugins/camerax/VideoCaptureProxyApi;-><init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V

    return-object v0
.end method

.method public getPigeonApiVideoRecordEventListener()Lio/flutter/plugins/camerax/PigeonApiVideoRecordEventListener;
    .locals 1

    .line 250
    new-instance v0, Lio/flutter/plugins/camerax/VideoRecordEventListenerProxyApi;

    invoke-direct {v0, p0}, Lio/flutter/plugins/camerax/VideoRecordEventListenerProxyApi;-><init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V

    return-object v0
.end method

.method public getPigeonApiZoomState()Lio/flutter/plugins/camerax/PigeonApiZoomState;
    .locals 1

    .line 304
    new-instance v0, Lio/flutter/plugins/camerax/ZoomStateProxyApi;

    invoke-direct {v0, p0}, Lio/flutter/plugins/camerax/ZoomStateProxyApi;-><init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V

    return-object v0
.end method

.method getTextureRegistry()Lio/flutter/view/TextureRegistry;
    .locals 1

    .line 136
    iget-object v0, p0, Lio/flutter/plugins/camerax/ProxyApiRegistrar;->textureRegistry:Lio/flutter/view/TextureRegistry;

    return-object v0
.end method

.method runOnMainThread(Lio/flutter/plugins/camerax/ProxyApiRegistrar$FlutterMethodRunnable;)V
    .locals 2
    .param p1, "runnable"    # Lio/flutter/plugins/camerax/ProxyApiRegistrar$FlutterMethodRunnable;

    .line 83
    iget-object v0, p0, Lio/flutter/plugins/camerax/ProxyApiRegistrar;->context:Landroid/content/Context;

    instance-of v0, v0, Landroid/app/Activity;

    if-eqz v0, :cond_0

    .line 84
    iget-object v0, p0, Lio/flutter/plugins/camerax/ProxyApiRegistrar;->context:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    invoke-virtual {v0, p1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_0

    .line 86
    :cond_0
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-virtual {v0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 88
    :goto_0
    return-void
.end method

.method sdkIsAtLeast(I)Z
    .locals 1
    .param p1, "version"    # I

    .line 77
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v0, p1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public setContext(Landroid/content/Context;)V
    .locals 0
    .param p1, "context"    # Landroid/content/Context;

    .line 105
    iput-object p1, p0, Lio/flutter/plugins/camerax/ProxyApiRegistrar;->context:Landroid/content/Context;

    .line 106
    return-void
.end method

.method setPermissionsRegistry(Lio/flutter/plugins/camerax/CameraPermissionsManager$PermissionsRegistry;)V
    .locals 0
    .param p1, "permissionsRegistry"    # Lio/flutter/plugins/camerax/CameraPermissionsManager$PermissionsRegistry;

    .line 126
    iput-object p1, p0, Lio/flutter/plugins/camerax/ProxyApiRegistrar;->permissionsRegistry:Lio/flutter/plugins/camerax/CameraPermissionsManager$PermissionsRegistry;

    .line 127
    return-void
.end method
