.class Lio/flutter/plugins/camerax/PlaneProxyProxyApi;
.super Lio/flutter/plugins/camerax/PigeonApiPlaneProxy;
.source "PlaneProxyProxyApi.java"


# direct methods
.method constructor <init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V
    .locals 0
    .param p1, "pigeonRegistrar"    # Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    .line 18
    invoke-direct {p0, p1}, Lio/flutter/plugins/camerax/PigeonApiPlaneProxy;-><init>(Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;)V

    .line 19
    return-void
.end method


# virtual methods
.method public buffer(Landroidx/camera/core/ImageProxy$PlaneProxy;)[B
    .locals 4
    .param p1, "pigeonInstance"    # Landroidx/camera/core/ImageProxy$PlaneProxy;

    .line 24
    invoke-interface {p1}, Landroidx/camera/core/ImageProxy$PlaneProxy;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 26
    .local v0, "buffer":Ljava/nio/ByteBuffer;
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v1

    new-array v1, v1, [B

    .line 27
    .local v1, "bytes":[B
    const/4 v2, 0x0

    array-length v3, v1

    invoke-virtual {v0, v1, v2, v3}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    .line 29
    return-object v1
.end method

.method public pixelStride(Landroidx/camera/core/ImageProxy$PlaneProxy;)J
    .locals 2
    .param p1, "pigeonInstance"    # Landroidx/camera/core/ImageProxy$PlaneProxy;

    .line 34
    invoke-interface {p1}, Landroidx/camera/core/ImageProxy$PlaneProxy;->getPixelStride()I

    move-result v0

    int-to-long v0, v0

    return-wide v0
.end method

.method public rowStride(Landroidx/camera/core/ImageProxy$PlaneProxy;)J
    .locals 2
    .param p1, "pigeonInstance"    # Landroidx/camera/core/ImageProxy$PlaneProxy;

    .line 39
    invoke-interface {p1}, Landroidx/camera/core/ImageProxy$PlaneProxy;->getRowStride()I

    move-result v0

    int-to-long v0, v0

    return-wide v0
.end method
