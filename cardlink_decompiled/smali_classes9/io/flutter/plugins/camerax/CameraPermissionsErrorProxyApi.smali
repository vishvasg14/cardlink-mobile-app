.class public Lio/flutter/plugins/camerax/CameraPermissionsErrorProxyApi;
.super Lio/flutter/plugins/camerax/PigeonApiCameraPermissionsError;
.source "CameraPermissionsErrorProxyApi.java"


# direct methods
.method public constructor <init>(Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;)V
    .locals 0
    .param p1, "pigeonRegistrar"    # Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;

    .line 17
    invoke-direct {p0, p1}, Lio/flutter/plugins/camerax/PigeonApiCameraPermissionsError;-><init>(Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;)V

    .line 18
    return-void
.end method


# virtual methods
.method public description(Lio/flutter/plugins/camerax/CameraPermissionsError;)Ljava/lang/String;
    .locals 1
    .param p1, "pigeonInstance"    # Lio/flutter/plugins/camerax/CameraPermissionsError;

    .line 29
    invoke-virtual {p1}, Lio/flutter/plugins/camerax/CameraPermissionsError;->getDescription()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public errorCode(Lio/flutter/plugins/camerax/CameraPermissionsError;)Ljava/lang/String;
    .locals 1
    .param p1, "pigeonInstance"    # Lio/flutter/plugins/camerax/CameraPermissionsError;

    .line 23
    invoke-virtual {p1}, Lio/flutter/plugins/camerax/CameraPermissionsError;->getErrorCode()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
