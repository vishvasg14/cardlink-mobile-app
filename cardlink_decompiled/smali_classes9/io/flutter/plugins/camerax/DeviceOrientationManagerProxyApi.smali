.class public Lio/flutter/plugins/camerax/DeviceOrientationManagerProxyApi;
.super Lio/flutter/plugins/camerax/PigeonApiDeviceOrientationManager;
.source "DeviceOrientationManagerProxyApi.java"


# direct methods
.method constructor <init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V
    .locals 0
    .param p1, "pigeonRegistrar"    # Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    .line 16
    invoke-direct {p0, p1}, Lio/flutter/plugins/camerax/PigeonApiDeviceOrientationManager;-><init>(Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;)V

    .line 17
    return-void
.end method


# virtual methods
.method public getDefaultDisplayRotation(Lio/flutter/plugins/camerax/DeviceOrientationManager;)J
    .locals 2
    .param p1, "pigeonInstance"    # Lio/flutter/plugins/camerax/DeviceOrientationManager;

    .line 45
    invoke-virtual {p1}, Lio/flutter/plugins/camerax/DeviceOrientationManager;->getDefaultRotation()I

    move-result v0

    int-to-long v0, v0

    return-wide v0
.end method

.method public bridge synthetic getPigeonRegistrar()Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;
    .locals 1

    .line 14
    invoke-virtual {p0}, Lio/flutter/plugins/camerax/DeviceOrientationManagerProxyApi;->getPigeonRegistrar()Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    move-result-object v0

    return-object v0
.end method

.method public getPigeonRegistrar()Lio/flutter/plugins/camerax/ProxyApiRegistrar;
    .locals 1

    .line 22
    invoke-super {p0}, Lio/flutter/plugins/camerax/PigeonApiDeviceOrientationManager;->getPigeonRegistrar()Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;

    move-result-object v0

    check-cast v0, Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    return-object v0
.end method

.method public getUiOrientation(Lio/flutter/plugins/camerax/DeviceOrientationManager;)Ljava/lang/String;
    .locals 1
    .param p1, "pigeonInstance"    # Lio/flutter/plugins/camerax/DeviceOrientationManager;

    .line 51
    invoke-virtual {p1}, Lio/flutter/plugins/camerax/DeviceOrientationManager;->getUiOrientation()Lio/flutter/embedding/engine/systemchannels/PlatformChannel$DeviceOrientation;

    move-result-object v0

    invoke-virtual {v0}, Lio/flutter/embedding/engine/systemchannels/PlatformChannel$DeviceOrientation;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public pigeon_defaultConstructor()Lio/flutter/plugins/camerax/DeviceOrientationManager;
    .locals 1

    .line 28
    new-instance v0, Lio/flutter/plugins/camerax/DeviceOrientationManager;

    invoke-direct {v0, p0}, Lio/flutter/plugins/camerax/DeviceOrientationManager;-><init>(Lio/flutter/plugins/camerax/DeviceOrientationManagerProxyApi;)V

    return-object v0
.end method

.method public startListeningForDeviceOrientationChange(Lio/flutter/plugins/camerax/DeviceOrientationManager;)V
    .locals 0
    .param p1, "pigeonInstance"    # Lio/flutter/plugins/camerax/DeviceOrientationManager;

    .line 34
    invoke-virtual {p1}, Lio/flutter/plugins/camerax/DeviceOrientationManager;->start()V

    .line 35
    return-void
.end method

.method public stopListeningForDeviceOrientationChange(Lio/flutter/plugins/camerax/DeviceOrientationManager;)V
    .locals 0
    .param p1, "pigeonInstance"    # Lio/flutter/plugins/camerax/DeviceOrientationManager;

    .line 40
    invoke-virtual {p1}, Lio/flutter/plugins/camerax/DeviceOrientationManager;->stop()V

    .line 41
    return-void
.end method
