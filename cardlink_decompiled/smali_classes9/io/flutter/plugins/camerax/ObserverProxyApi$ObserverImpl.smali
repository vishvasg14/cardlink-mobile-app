.class Lio/flutter/plugins/camerax/ObserverProxyApi$ObserverImpl;
.super Ljava/lang/Object;
.source "ObserverProxyApi.java"

# interfaces
.implements Landroidx/lifecycle/Observer;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/flutter/plugins/camerax/ObserverProxyApi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "ObserverImpl"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Landroidx/lifecycle/Observer<",
        "TT;>;"
    }
.end annotation


# instance fields
.field final api:Lio/flutter/plugins/camerax/ObserverProxyApi;


# direct methods
.method constructor <init>(Lio/flutter/plugins/camerax/ObserverProxyApi;)V
    .locals 0
    .param p1, "api"    # Lio/flutter/plugins/camerax/ObserverProxyApi;

    .line 21
    .local p0, "this":Lio/flutter/plugins/camerax/ObserverProxyApi$ObserverImpl;, "Lio/flutter/plugins/camerax/ObserverProxyApi$ObserverImpl<TT;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    iput-object p1, p0, Lio/flutter/plugins/camerax/ObserverProxyApi$ObserverImpl;->api:Lio/flutter/plugins/camerax/ObserverProxyApi;

    .line 23
    return-void
.end method


# virtual methods
.method public onChanged(Ljava/lang/Object;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 27
    .local p0, "this":Lio/flutter/plugins/camerax/ObserverProxyApi$ObserverImpl;, "Lio/flutter/plugins/camerax/ObserverProxyApi$ObserverImpl<TT;>;"
    .local p1, "t":Ljava/lang/Object;, "TT;"
    iget-object v0, p0, Lio/flutter/plugins/camerax/ObserverProxyApi$ObserverImpl;->api:Lio/flutter/plugins/camerax/ObserverProxyApi;

    invoke-virtual {v0}, Lio/flutter/plugins/camerax/ObserverProxyApi;->getPigeonRegistrar()Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    move-result-object v0

    new-instance v1, Lio/flutter/plugins/camerax/ObserverProxyApi$ObserverImpl$1;

    invoke-direct {v1, p0, p1}, Lio/flutter/plugins/camerax/ObserverProxyApi$ObserverImpl$1;-><init>(Lio/flutter/plugins/camerax/ObserverProxyApi$ObserverImpl;Ljava/lang/Object;)V

    .line 28
    invoke-virtual {v0, v1}, Lio/flutter/plugins/camerax/ProxyApiRegistrar;->runOnMainThread(Lio/flutter/plugins/camerax/ProxyApiRegistrar$FlutterMethodRunnable;)V

    .line 46
    return-void
.end method
