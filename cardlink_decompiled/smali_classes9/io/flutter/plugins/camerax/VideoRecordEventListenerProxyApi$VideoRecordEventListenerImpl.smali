.class Lio/flutter/plugins/camerax/VideoRecordEventListenerProxyApi$VideoRecordEventListenerImpl;
.super Ljava/lang/Object;
.source "VideoRecordEventListenerProxyApi.java"

# interfaces
.implements Lio/flutter/plugins/camerax/VideoRecordEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/flutter/plugins/camerax/VideoRecordEventListenerProxyApi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "VideoRecordEventListenerImpl"
.end annotation


# instance fields
.field final api:Lio/flutter/plugins/camerax/VideoRecordEventListenerProxyApi;


# direct methods
.method constructor <init>(Lio/flutter/plugins/camerax/VideoRecordEventListenerProxyApi;)V
    .locals 0
    .param p1, "api"    # Lio/flutter/plugins/camerax/VideoRecordEventListenerProxyApi;

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    iput-object p1, p0, Lio/flutter/plugins/camerax/VideoRecordEventListenerProxyApi$VideoRecordEventListenerImpl;->api:Lio/flutter/plugins/camerax/VideoRecordEventListenerProxyApi;

    .line 29
    return-void
.end method


# virtual methods
.method public onEvent(Landroidx/camera/video/VideoRecordEvent;)V
    .locals 2
    .param p1, "event"    # Landroidx/camera/video/VideoRecordEvent;

    .line 33
    iget-object v0, p0, Lio/flutter/plugins/camerax/VideoRecordEventListenerProxyApi$VideoRecordEventListenerImpl;->api:Lio/flutter/plugins/camerax/VideoRecordEventListenerProxyApi;

    invoke-virtual {v0}, Lio/flutter/plugins/camerax/VideoRecordEventListenerProxyApi;->getPigeonRegistrar()Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    move-result-object v0

    new-instance v1, Lio/flutter/plugins/camerax/VideoRecordEventListenerProxyApi$VideoRecordEventListenerImpl$1;

    invoke-direct {v1, p0, p1}, Lio/flutter/plugins/camerax/VideoRecordEventListenerProxyApi$VideoRecordEventListenerImpl$1;-><init>(Lio/flutter/plugins/camerax/VideoRecordEventListenerProxyApi$VideoRecordEventListenerImpl;Landroidx/camera/video/VideoRecordEvent;)V

    .line 34
    invoke-virtual {v0, v1}, Lio/flutter/plugins/camerax/ProxyApiRegistrar;->runOnMainThread(Lio/flutter/plugins/camerax/ProxyApiRegistrar$FlutterMethodRunnable;)V

    .line 52
    return-void
.end method
