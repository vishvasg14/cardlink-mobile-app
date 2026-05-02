.class Lio/flutter/plugins/camerax/ImageProxyProxyApi;
.super Lio/flutter/plugins/camerax/PigeonApiImageProxy;
.source "ImageProxyProxyApi.java"


# direct methods
.method constructor <init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V
    .locals 0
    .param p1, "pigeonRegistrar"    # Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    .line 20
    invoke-direct {p0, p1}, Lio/flutter/plugins/camerax/PigeonApiImageProxy;-><init>(Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;)V

    .line 21
    return-void
.end method


# virtual methods
.method public close(Landroidx/camera/core/ImageProxy;)V
    .locals 0
    .param p1, "pigeonInstance"    # Landroidx/camera/core/ImageProxy;

    .line 46
    invoke-interface {p1}, Landroidx/camera/core/ImageProxy;->close()V

    .line 47
    return-void
.end method

.method public format(Landroidx/camera/core/ImageProxy;)J
    .locals 2
    .param p1, "pigeonInstance"    # Landroidx/camera/core/ImageProxy;

    .line 25
    invoke-interface {p1}, Landroidx/camera/core/ImageProxy;->getFormat()I

    move-result v0

    int-to-long v0, v0

    return-wide v0
.end method

.method public getPlanes(Landroidx/camera/core/ImageProxy;)Ljava/util/List;
    .locals 1
    .param p1, "pigeonInstance"    # Landroidx/camera/core/ImageProxy;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/camera/core/ImageProxy;",
            ")",
            "Ljava/util/List<",
            "Landroidx/camera/core/ImageProxy$PlaneProxy;",
            ">;"
        }
    .end annotation

    .line 41
    invoke-interface {p1}, Landroidx/camera/core/ImageProxy;->getPlanes()[Landroidx/camera/core/ImageProxy$PlaneProxy;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public height(Landroidx/camera/core/ImageProxy;)J
    .locals 2
    .param p1, "pigeonInstance"    # Landroidx/camera/core/ImageProxy;

    .line 35
    invoke-interface {p1}, Landroidx/camera/core/ImageProxy;->getHeight()I

    move-result v0

    int-to-long v0, v0

    return-wide v0
.end method

.method public width(Landroidx/camera/core/ImageProxy;)J
    .locals 2
    .param p1, "pigeonInstance"    # Landroidx/camera/core/ImageProxy;

    .line 30
    invoke-interface {p1}, Landroidx/camera/core/ImageProxy;->getWidth()I

    move-result v0

    int-to-long v0, v0

    return-wide v0
.end method
