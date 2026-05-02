.class Lio/flutter/plugins/camerax/VideoRecordEventListenerProxyApi$VideoRecordEventListenerImpl$1;
.super Lio/flutter/plugins/camerax/ProxyApiRegistrar$FlutterMethodRunnable;
.source "VideoRecordEventListenerProxyApi.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/flutter/plugins/camerax/VideoRecordEventListenerProxyApi$VideoRecordEventListenerImpl;->onEvent(Landroidx/camera/video/VideoRecordEvent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/flutter/plugins/camerax/VideoRecordEventListenerProxyApi$VideoRecordEventListenerImpl;

.field final synthetic val$event:Landroidx/camera/video/VideoRecordEvent;


# direct methods
.method public static synthetic $r8$lambda$CBml7QVfA0XON_CoHoAH9icqX00(Lio/flutter/plugins/camerax/VideoRecordEventListenerProxyApi$VideoRecordEventListenerImpl$1;Lio/flutter/plugins/camerax/ResultCompat;)Lkotlin/Unit;
    .locals 0

    invoke-direct {p0, p1}, Lio/flutter/plugins/camerax/VideoRecordEventListenerProxyApi$VideoRecordEventListenerImpl$1;->lambda$run$0(Lio/flutter/plugins/camerax/ResultCompat;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>(Lio/flutter/plugins/camerax/VideoRecordEventListenerProxyApi$VideoRecordEventListenerImpl;Landroidx/camera/video/VideoRecordEvent;)V
    .locals 0
    .param p1, "this$0"    # Lio/flutter/plugins/camerax/VideoRecordEventListenerProxyApi$VideoRecordEventListenerImpl;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 35
    iput-object p1, p0, Lio/flutter/plugins/camerax/VideoRecordEventListenerProxyApi$VideoRecordEventListenerImpl$1;->this$0:Lio/flutter/plugins/camerax/VideoRecordEventListenerProxyApi$VideoRecordEventListenerImpl;

    iput-object p2, p0, Lio/flutter/plugins/camerax/VideoRecordEventListenerProxyApi$VideoRecordEventListenerImpl$1;->val$event:Landroidx/camera/video/VideoRecordEvent;

    invoke-direct {p0}, Lio/flutter/plugins/camerax/ProxyApiRegistrar$FlutterMethodRunnable;-><init>()V

    return-void
.end method

.method private synthetic lambda$run$0(Lio/flutter/plugins/camerax/ResultCompat;)Lkotlin/Unit;
    .locals 2
    .param p1, "result"    # Lio/flutter/plugins/camerax/ResultCompat;

    .line 43
    invoke-virtual {p1}, Lio/flutter/plugins/camerax/ResultCompat;->isFailure()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 44
    nop

    .line 46
    invoke-virtual {p1}, Lio/flutter/plugins/camerax/ResultCompat;->exceptionOrNull()Ljava/lang/Throwable;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Throwable;

    .line 44
    const-string v1, "VideoRecordEventListener.onEvent"

    invoke-virtual {p0, v1, v0}, Lio/flutter/plugins/camerax/VideoRecordEventListenerProxyApi$VideoRecordEventListenerImpl$1;->onFailure(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 48
    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 38
    iget-object v0, p0, Lio/flutter/plugins/camerax/VideoRecordEventListenerProxyApi$VideoRecordEventListenerImpl$1;->this$0:Lio/flutter/plugins/camerax/VideoRecordEventListenerProxyApi$VideoRecordEventListenerImpl;

    iget-object v0, v0, Lio/flutter/plugins/camerax/VideoRecordEventListenerProxyApi$VideoRecordEventListenerImpl;->api:Lio/flutter/plugins/camerax/VideoRecordEventListenerProxyApi;

    iget-object v1, p0, Lio/flutter/plugins/camerax/VideoRecordEventListenerProxyApi$VideoRecordEventListenerImpl$1;->this$0:Lio/flutter/plugins/camerax/VideoRecordEventListenerProxyApi$VideoRecordEventListenerImpl;

    iget-object v2, p0, Lio/flutter/plugins/camerax/VideoRecordEventListenerProxyApi$VideoRecordEventListenerImpl$1;->val$event:Landroidx/camera/video/VideoRecordEvent;

    new-instance v3, Lio/flutter/plugins/camerax/VideoRecordEventListenerProxyApi$VideoRecordEventListenerImpl$1$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0}, Lio/flutter/plugins/camerax/VideoRecordEventListenerProxyApi$VideoRecordEventListenerImpl$1$$ExternalSyntheticLambda0;-><init>(Lio/flutter/plugins/camerax/VideoRecordEventListenerProxyApi$VideoRecordEventListenerImpl$1;)V

    .line 41
    invoke-static {v3}, Lio/flutter/plugins/camerax/ResultCompat;->asCompatCallback(Lkotlin/jvm/functions/Function1;)Lkotlin/jvm/functions/Function1;

    move-result-object v3

    .line 38
    invoke-virtual {v0, v1, v2, v3}, Lio/flutter/plugins/camerax/VideoRecordEventListenerProxyApi;->onEvent(Lio/flutter/plugins/camerax/VideoRecordEventListener;Landroidx/camera/video/VideoRecordEvent;Lkotlin/jvm/functions/Function1;)V

    .line 50
    return-void
.end method
