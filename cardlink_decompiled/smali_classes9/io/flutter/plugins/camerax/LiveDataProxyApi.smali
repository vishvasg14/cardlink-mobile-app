.class public Lio/flutter/plugins/camerax/LiveDataProxyApi;
.super Lio/flutter/plugins/camerax/PigeonApiLiveData;
.source "LiveDataProxyApi.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/flutter/plugins/camerax/LiveDataProxyApi$LiveDataWrapper;
    }
.end annotation


# direct methods
.method constructor <init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V
    .locals 0
    .param p1, "pigeonRegistrar"    # Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    .line 40
    invoke-direct {p0, p1}, Lio/flutter/plugins/camerax/PigeonApiLiveData;-><init>(Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;)V

    .line 41
    return-void
.end method


# virtual methods
.method public bridge synthetic getPigeonRegistrar()Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;
    .locals 1

    .line 18
    invoke-virtual {p0}, Lio/flutter/plugins/camerax/LiveDataProxyApi;->getPigeonRegistrar()Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    move-result-object v0

    return-object v0
.end method

.method public getPigeonRegistrar()Lio/flutter/plugins/camerax/ProxyApiRegistrar;
    .locals 1

    .line 46
    invoke-super {p0}, Lio/flutter/plugins/camerax/PigeonApiLiveData;->getPigeonRegistrar()Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;

    move-result-object v0

    check-cast v0, Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    return-object v0
.end method

.method public getValue(Lio/flutter/plugins/camerax/LiveDataProxyApi$LiveDataWrapper;)Ljava/lang/Object;
    .locals 1
    .param p1, "pigeonInstance"    # Lio/flutter/plugins/camerax/LiveDataProxyApi$LiveDataWrapper;

    .line 79
    invoke-virtual {p1}, Lio/flutter/plugins/camerax/LiveDataProxyApi$LiveDataWrapper;->getLiveData()Landroidx/lifecycle/LiveData;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public observe(Lio/flutter/plugins/camerax/LiveDataProxyApi$LiveDataWrapper;Landroidx/lifecycle/Observer;)V
    .locals 3
    .param p1, "pigeonInstance"    # Lio/flutter/plugins/camerax/LiveDataProxyApi$LiveDataWrapper;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/flutter/plugins/camerax/LiveDataProxyApi$LiveDataWrapper;",
            "Landroidx/lifecycle/Observer<",
            "*>;)V"
        }
    .end annotation

    .line 58
    .local p2, "observer":Landroidx/lifecycle/Observer;, "Landroidx/lifecycle/Observer<*>;"
    invoke-virtual {p0}, Lio/flutter/plugins/camerax/LiveDataProxyApi;->getPigeonRegistrar()Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    move-result-object v0

    invoke-virtual {v0}, Lio/flutter/plugins/camerax/ProxyApiRegistrar;->getLifecycleOwner()Landroidx/lifecycle/LifecycleOwner;

    move-result-object v0

    .line 59
    .local v0, "lifecycleOwner":Landroidx/lifecycle/LifecycleOwner;
    if-eqz v0, :cond_0

    .line 63
    invoke-virtual {p1}, Lio/flutter/plugins/camerax/LiveDataProxyApi$LiveDataWrapper;->getLiveData()Landroidx/lifecycle/LiveData;

    move-result-object v1

    .line 64
    .local v1, "castedLiveData":Landroidx/lifecycle/LiveData;, "Landroidx/lifecycle/LiveData<Ljava/lang/Object;>;"
    invoke-virtual {v1, v0, p2}, Landroidx/lifecycle/LiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    .line 65
    return-void

    .line 60
    .end local v1    # "castedLiveData":Landroidx/lifecycle/LiveData;, "Landroidx/lifecycle/LiveData<Ljava/lang/Object;>;"
    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "LifecycleOwner must be set to observe a LiveData instance."

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public removeObservers(Lio/flutter/plugins/camerax/LiveDataProxyApi$LiveDataWrapper;)V
    .locals 2
    .param p1, "pigeonInstance"    # Lio/flutter/plugins/camerax/LiveDataProxyApi$LiveDataWrapper;

    .line 69
    invoke-virtual {p0}, Lio/flutter/plugins/camerax/LiveDataProxyApi;->getPigeonRegistrar()Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    move-result-object v0

    invoke-virtual {v0}, Lio/flutter/plugins/camerax/ProxyApiRegistrar;->getLifecycleOwner()Landroidx/lifecycle/LifecycleOwner;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 73
    invoke-virtual {p1}, Lio/flutter/plugins/camerax/LiveDataProxyApi$LiveDataWrapper;->getLiveData()Landroidx/lifecycle/LiveData;

    move-result-object v0

    invoke-virtual {p0}, Lio/flutter/plugins/camerax/LiveDataProxyApi;->getPigeonRegistrar()Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    move-result-object v1

    invoke-virtual {v1}, Lio/flutter/plugins/camerax/ProxyApiRegistrar;->getLifecycleOwner()Landroidx/lifecycle/LifecycleOwner;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/lifecycle/LiveData;->removeObservers(Landroidx/lifecycle/LifecycleOwner;)V

    .line 74
    return-void

    .line 70
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "LifecycleOwner must be set to remove LiveData observers."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public type(Lio/flutter/plugins/camerax/LiveDataProxyApi$LiveDataWrapper;)Lio/flutter/plugins/camerax/LiveDataSupportedType;
    .locals 1
    .param p1, "pigeonInstance"    # Lio/flutter/plugins/camerax/LiveDataProxyApi$LiveDataWrapper;

    .line 52
    invoke-virtual {p1}, Lio/flutter/plugins/camerax/LiveDataProxyApi$LiveDataWrapper;->getGenericType()Lio/flutter/plugins/camerax/LiveDataSupportedType;

    move-result-object v0

    return-object v0
.end method
