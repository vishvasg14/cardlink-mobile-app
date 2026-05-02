.class Lio/flutter/plugins/camerax/SystemServicesManagerProxyApi$SystemServicesManagerImpl$1;
.super Lio/flutter/plugins/camerax/ProxyApiRegistrar$FlutterMethodRunnable;
.source "SystemServicesManagerProxyApi.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/flutter/plugins/camerax/SystemServicesManagerProxyApi$SystemServicesManagerImpl;->onCameraError(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/flutter/plugins/camerax/SystemServicesManagerProxyApi$SystemServicesManagerImpl;

.field final synthetic val$errorDescription:Ljava/lang/String;


# direct methods
.method public static synthetic $r8$lambda$ogqBCUEKCBdK1lU-Z95AU8jjhnE(Lio/flutter/plugins/camerax/SystemServicesManagerProxyApi$SystemServicesManagerImpl$1;Lio/flutter/plugins/camerax/ResultCompat;)Lkotlin/Unit;
    .locals 0

    invoke-direct {p0, p1}, Lio/flutter/plugins/camerax/SystemServicesManagerProxyApi$SystemServicesManagerImpl$1;->lambda$run$0(Lio/flutter/plugins/camerax/ResultCompat;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>(Lio/flutter/plugins/camerax/SystemServicesManagerProxyApi$SystemServicesManagerImpl;Ljava/lang/String;)V
    .locals 0
    .param p1, "this$0"    # Lio/flutter/plugins/camerax/SystemServicesManagerProxyApi$SystemServicesManagerImpl;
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

    .line 38
    iput-object p1, p0, Lio/flutter/plugins/camerax/SystemServicesManagerProxyApi$SystemServicesManagerImpl$1;->this$0:Lio/flutter/plugins/camerax/SystemServicesManagerProxyApi$SystemServicesManagerImpl;

    iput-object p2, p0, Lio/flutter/plugins/camerax/SystemServicesManagerProxyApi$SystemServicesManagerImpl$1;->val$errorDescription:Ljava/lang/String;

    invoke-direct {p0}, Lio/flutter/plugins/camerax/ProxyApiRegistrar$FlutterMethodRunnable;-><init>()V

    return-void
.end method

.method private synthetic lambda$run$0(Lio/flutter/plugins/camerax/ResultCompat;)Lkotlin/Unit;
    .locals 2
    .param p1, "result"    # Lio/flutter/plugins/camerax/ResultCompat;

    .line 46
    invoke-virtual {p1}, Lio/flutter/plugins/camerax/ResultCompat;->isFailure()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 47
    nop

    .line 49
    invoke-virtual {p1}, Lio/flutter/plugins/camerax/ResultCompat;->exceptionOrNull()Ljava/lang/Throwable;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Throwable;

    .line 47
    const-string v1, "SystemServicesManager.onCameraError"

    invoke-virtual {p0, v1, v0}, Lio/flutter/plugins/camerax/SystemServicesManagerProxyApi$SystemServicesManagerImpl$1;->onFailure(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 51
    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 41
    iget-object v0, p0, Lio/flutter/plugins/camerax/SystemServicesManagerProxyApi$SystemServicesManagerImpl$1;->this$0:Lio/flutter/plugins/camerax/SystemServicesManagerProxyApi$SystemServicesManagerImpl;

    iget-object v0, v0, Lio/flutter/plugins/camerax/SystemServicesManagerProxyApi$SystemServicesManagerImpl;->api:Lio/flutter/plugins/camerax/SystemServicesManagerProxyApi;

    iget-object v1, p0, Lio/flutter/plugins/camerax/SystemServicesManagerProxyApi$SystemServicesManagerImpl$1;->this$0:Lio/flutter/plugins/camerax/SystemServicesManagerProxyApi$SystemServicesManagerImpl;

    iget-object v2, p0, Lio/flutter/plugins/camerax/SystemServicesManagerProxyApi$SystemServicesManagerImpl$1;->val$errorDescription:Ljava/lang/String;

    new-instance v3, Lio/flutter/plugins/camerax/SystemServicesManagerProxyApi$SystemServicesManagerImpl$1$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0}, Lio/flutter/plugins/camerax/SystemServicesManagerProxyApi$SystemServicesManagerImpl$1$$ExternalSyntheticLambda0;-><init>(Lio/flutter/plugins/camerax/SystemServicesManagerProxyApi$SystemServicesManagerImpl$1;)V

    .line 44
    invoke-static {v3}, Lio/flutter/plugins/camerax/ResultCompat;->asCompatCallback(Lkotlin/jvm/functions/Function1;)Lkotlin/jvm/functions/Function1;

    move-result-object v3

    .line 41
    invoke-virtual {v0, v1, v2, v3}, Lio/flutter/plugins/camerax/SystemServicesManagerProxyApi;->onCameraError(Lio/flutter/plugins/camerax/SystemServicesManager;Ljava/lang/String;Lkotlin/jvm/functions/Function1;)V

    .line 53
    return-void
.end method
