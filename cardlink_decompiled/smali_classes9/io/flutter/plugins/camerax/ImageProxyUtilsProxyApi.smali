.class public Lio/flutter/plugins/camerax/ImageProxyUtilsProxyApi;
.super Lio/flutter/plugins/camerax/PigeonApiImageProxyUtils;
.source "ImageProxyUtilsProxyApi.java"


# direct methods
.method constructor <init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V
    .locals 0
    .param p1, "pigeonRegistrar"    # Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    .line 19
    invoke-direct {p0, p1}, Lio/flutter/plugins/camerax/PigeonApiImageProxyUtils;-><init>(Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;)V

    .line 20
    return-void
.end method


# virtual methods
.method public getNv21Buffer(JJLjava/util/List;)[B
    .locals 4
    .param p1, "imageWidth"    # J
    .param p3, "imageHeight"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JJ",
            "Ljava/util/List<",
            "+",
            "Landroidx/camera/core/ImageProxy$PlaneProxy;",
            ">;)[B"
        }
    .end annotation

    .line 28
    .local p5, "planes":Ljava/util/List;, "Ljava/util/List<+Landroidx/camera/core/ImageProxy$PlaneProxy;>;"
    long-to-int v0, p1

    long-to-int v1, p3

    .line 29
    invoke-static {p5, v0, v1}, Lio/flutter/plugins/camerax/ImageProxyUtils;->planesToNV21(Ljava/util/List;II)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 32
    .local v0, "nv21Buffer":Ljava/nio/ByteBuffer;
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v1

    new-array v1, v1, [B

    .line 33
    .local v1, "bytes":[B
    const/4 v2, 0x0

    array-length v3, v1

    invoke-virtual {v0, v1, v2, v3}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    .line 35
    return-object v1
.end method
