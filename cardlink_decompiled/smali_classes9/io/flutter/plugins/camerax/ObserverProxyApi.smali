.class Lio/flutter/plugins/camerax/ObserverProxyApi;
.super Lio/flutter/plugins/camerax/PigeonApiObserver;
.source "ObserverProxyApi.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/flutter/plugins/camerax/ObserverProxyApi$ObserverImpl;
    }
.end annotation


# direct methods
.method constructor <init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V
    .locals 0
    .param p1, "pigeonRegistrar"    # Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    .line 50
    invoke-direct {p0, p1}, Lio/flutter/plugins/camerax/PigeonApiObserver;-><init>(Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;)V

    .line 51
    return-void
.end method


# virtual methods
.method public bridge synthetic getPigeonRegistrar()Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;
    .locals 1

    .line 16
    invoke-virtual {p0}, Lio/flutter/plugins/camerax/ObserverProxyApi;->getPigeonRegistrar()Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    move-result-object v0

    return-object v0
.end method

.method public getPigeonRegistrar()Lio/flutter/plugins/camerax/ProxyApiRegistrar;
    .locals 1

    .line 56
    invoke-super {p0}, Lio/flutter/plugins/camerax/PigeonApiObserver;->getPigeonRegistrar()Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;

    move-result-object v0

    check-cast v0, Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    return-object v0
.end method

.method public pigeon_defaultConstructor()Landroidx/lifecycle/Observer;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroidx/lifecycle/Observer<",
            "*>;"
        }
    .end annotation

    .line 62
    new-instance v0, Lio/flutter/plugins/camerax/ObserverProxyApi$ObserverImpl;

    invoke-direct {v0, p0}, Lio/flutter/plugins/camerax/ObserverProxyApi$ObserverImpl;-><init>(Lio/flutter/plugins/camerax/ObserverProxyApi;)V

    return-object v0
.end method
