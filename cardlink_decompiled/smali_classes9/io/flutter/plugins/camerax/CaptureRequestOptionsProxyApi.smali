.class Lio/flutter/plugins/camerax/CaptureRequestOptionsProxyApi;
.super Lio/flutter/plugins/camerax/PigeonApiCaptureRequestOptions;
.source "CaptureRequestOptionsProxyApi.java"


# direct methods
.method constructor <init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V
    .locals 0
    .param p1, "pigeonRegistrar"    # Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    .line 21
    invoke-direct {p0, p1}, Lio/flutter/plugins/camerax/PigeonApiCaptureRequestOptions;-><init>(Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;)V

    .line 22
    return-void
.end method


# virtual methods
.method createBuilder()Landroidx/camera/camera2/interop/CaptureRequestOptions$Builder;
    .locals 1

    .line 26
    new-instance v0, Landroidx/camera/camera2/interop/CaptureRequestOptions$Builder;

    invoke-direct {v0}, Landroidx/camera/camera2/interop/CaptureRequestOptions$Builder;-><init>()V

    return-object v0
.end method

.method public getCaptureRequestOption(Landroidx/camera/camera2/interop/CaptureRequestOptions;Landroid/hardware/camera2/CaptureRequest$Key;)Ljava/lang/Object;
    .locals 1
    .param p1, "pigeonInstance"    # Landroidx/camera/camera2/interop/CaptureRequestOptions;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/camera/camera2/interop/CaptureRequestOptions;",
            "Landroid/hardware/camera2/CaptureRequest$Key<",
            "*>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 57
    .local p2, "key":Landroid/hardware/camera2/CaptureRequest$Key;, "Landroid/hardware/camera2/CaptureRequest$Key<*>;"
    invoke-virtual {p1, p2}, Landroidx/camera/camera2/interop/CaptureRequestOptions;->getCaptureRequestOption(Landroid/hardware/camera2/CaptureRequest$Key;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public pigeon_defaultConstructor(Ljava/util/Map;)Landroidx/camera/camera2/interop/CaptureRequestOptions;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Landroid/hardware/camera2/CaptureRequest$Key<",
            "*>;*>;)",
            "Landroidx/camera/camera2/interop/CaptureRequestOptions;"
        }
    .end annotation

    .line 35
    .local p1, "options":Ljava/util/Map;, "Ljava/util/Map<Landroid/hardware/camera2/CaptureRequest$Key<*>;*>;"
    invoke-virtual {p0}, Lio/flutter/plugins/camerax/CaptureRequestOptionsProxyApi;->createBuilder()Landroidx/camera/camera2/interop/CaptureRequestOptions$Builder;

    move-result-object v0

    .line 37
    .local v0, "builder":Landroidx/camera/camera2/interop/CaptureRequestOptions$Builder;
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 38
    .local v2, "option":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Landroid/hardware/camera2/CaptureRequest$Key<*>;*>;"
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    .line 40
    .local v3, "optionValue":Ljava/lang/Object;
    if-nez v3, :cond_0

    .line 41
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {v0, v4}, Landroidx/camera/camera2/interop/CaptureRequestOptions$Builder;->clearCaptureRequestOption(Landroid/hardware/camera2/CaptureRequest$Key;)Landroidx/camera/camera2/interop/CaptureRequestOptions$Builder;

    .line 42
    goto :goto_0

    .line 45
    :cond_0
    nop

    .line 46
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    .line 45
    invoke-virtual {v0, v4, v5}, Landroidx/camera/camera2/interop/CaptureRequestOptions$Builder;->setCaptureRequestOption(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)Landroidx/camera/camera2/interop/CaptureRequestOptions$Builder;

    .line 47
    .end local v2    # "option":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Landroid/hardware/camera2/CaptureRequest$Key<*>;*>;"
    .end local v3    # "optionValue":Ljava/lang/Object;
    goto :goto_0

    .line 49
    :cond_1
    invoke-virtual {v0}, Landroidx/camera/camera2/interop/CaptureRequestOptions$Builder;->build()Landroidx/camera/camera2/interop/CaptureRequestOptions;

    move-result-object v1

    return-object v1
.end method
