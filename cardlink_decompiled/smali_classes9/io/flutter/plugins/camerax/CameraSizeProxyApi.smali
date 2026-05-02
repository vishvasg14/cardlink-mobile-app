.class Lio/flutter/plugins/camerax/CameraSizeProxyApi;
.super Lio/flutter/plugins/camerax/PigeonApiCameraSize;
.source "CameraSizeProxyApi.java"


# direct methods
.method constructor <init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V
    .locals 0
    .param p1, "pigeonRegistrar"    # Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    .line 17
    invoke-direct {p0, p1}, Lio/flutter/plugins/camerax/PigeonApiCameraSize;-><init>(Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;)V

    .line 18
    return-void
.end method


# virtual methods
.method public height(Landroid/util/Size;)J
    .locals 2
    .param p1, "pigeonInstance"    # Landroid/util/Size;

    .line 33
    invoke-virtual {p1}, Landroid/util/Size;->getHeight()I

    move-result v0

    int-to-long v0, v0

    return-wide v0
.end method

.method public pigeon_defaultConstructor(JJ)Landroid/util/Size;
    .locals 3
    .param p1, "width"    # J
    .param p3, "height"    # J

    .line 23
    new-instance v0, Landroid/util/Size;

    long-to-int v1, p1

    long-to-int v2, p3

    invoke-direct {v0, v1, v2}, Landroid/util/Size;-><init>(II)V

    return-object v0
.end method

.method public width(Landroid/util/Size;)J
    .locals 2
    .param p1, "pigeonInstance"    # Landroid/util/Size;

    .line 28
    invoke-virtual {p1}, Landroid/util/Size;->getWidth()I

    move-result v0

    int-to-long v0, v0

    return-wide v0
.end method
