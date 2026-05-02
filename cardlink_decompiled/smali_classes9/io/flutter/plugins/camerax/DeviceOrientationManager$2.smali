.class Lio/flutter/plugins/camerax/DeviceOrientationManager$2;
.super Lio/flutter/plugins/camerax/ProxyApiRegistrar$FlutterMethodRunnable;
.source "DeviceOrientationManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/flutter/plugins/camerax/DeviceOrientationManager;->handleOrientationChange(Lio/flutter/plugins/camerax/DeviceOrientationManager;Lio/flutter/embedding/engine/systemchannels/PlatformChannel$DeviceOrientation;Lio/flutter/embedding/engine/systemchannels/PlatformChannel$DeviceOrientation;Lio/flutter/plugins/camerax/DeviceOrientationManagerProxyApi;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$api:Lio/flutter/plugins/camerax/DeviceOrientationManagerProxyApi;

.field final synthetic val$manager:Lio/flutter/plugins/camerax/DeviceOrientationManager;

.field final synthetic val$newOrientation:Lio/flutter/embedding/engine/systemchannels/PlatformChannel$DeviceOrientation;


# direct methods
.method public static synthetic $r8$lambda$HzqVo9ObP42_AmekjbuQTi_lRqU(Lio/flutter/plugins/camerax/DeviceOrientationManager$2;Lio/flutter/plugins/camerax/ResultCompat;)Lkotlin/Unit;
    .locals 0

    invoke-direct {p0, p1}, Lio/flutter/plugins/camerax/DeviceOrientationManager$2;->lambda$run$0(Lio/flutter/plugins/camerax/ResultCompat;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>(Lio/flutter/plugins/camerax/DeviceOrientationManagerProxyApi;Lio/flutter/plugins/camerax/DeviceOrientationManager;Lio/flutter/embedding/engine/systemchannels/PlatformChannel$DeviceOrientation;)V
    .locals 0

    .line 119
    iput-object p1, p0, Lio/flutter/plugins/camerax/DeviceOrientationManager$2;->val$api:Lio/flutter/plugins/camerax/DeviceOrientationManagerProxyApi;

    iput-object p2, p0, Lio/flutter/plugins/camerax/DeviceOrientationManager$2;->val$manager:Lio/flutter/plugins/camerax/DeviceOrientationManager;

    iput-object p3, p0, Lio/flutter/plugins/camerax/DeviceOrientationManager$2;->val$newOrientation:Lio/flutter/embedding/engine/systemchannels/PlatformChannel$DeviceOrientation;

    invoke-direct {p0}, Lio/flutter/plugins/camerax/ProxyApiRegistrar$FlutterMethodRunnable;-><init>()V

    return-void
.end method

.method private synthetic lambda$run$0(Lio/flutter/plugins/camerax/ResultCompat;)Lkotlin/Unit;
    .locals 2
    .param p1, "result"    # Lio/flutter/plugins/camerax/ResultCompat;

    .line 127
    invoke-virtual {p1}, Lio/flutter/plugins/camerax/ResultCompat;->isFailure()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 128
    nop

    .line 130
    invoke-virtual {p1}, Lio/flutter/plugins/camerax/ResultCompat;->exceptionOrNull()Ljava/lang/Throwable;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Throwable;

    .line 128
    const-string v1, "DeviceOrientationManager.onDeviceOrientationChanged"

    invoke-virtual {p0, v1, v0}, Lio/flutter/plugins/camerax/DeviceOrientationManager$2;->onFailure(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 132
    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 122
    iget-object v0, p0, Lio/flutter/plugins/camerax/DeviceOrientationManager$2;->val$api:Lio/flutter/plugins/camerax/DeviceOrientationManagerProxyApi;

    iget-object v1, p0, Lio/flutter/plugins/camerax/DeviceOrientationManager$2;->val$manager:Lio/flutter/plugins/camerax/DeviceOrientationManager;

    iget-object v2, p0, Lio/flutter/plugins/camerax/DeviceOrientationManager$2;->val$newOrientation:Lio/flutter/embedding/engine/systemchannels/PlatformChannel$DeviceOrientation;

    .line 124
    invoke-virtual {v2}, Lio/flutter/embedding/engine/systemchannels/PlatformChannel$DeviceOrientation;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lio/flutter/plugins/camerax/DeviceOrientationManager$2$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0}, Lio/flutter/plugins/camerax/DeviceOrientationManager$2$$ExternalSyntheticLambda0;-><init>(Lio/flutter/plugins/camerax/DeviceOrientationManager$2;)V

    .line 125
    invoke-static {v3}, Lio/flutter/plugins/camerax/ResultCompat;->asCompatCallback(Lkotlin/jvm/functions/Function1;)Lkotlin/jvm/functions/Function1;

    move-result-object v3

    .line 122
    invoke-virtual {v0, v1, v2, v3}, Lio/flutter/plugins/camerax/DeviceOrientationManagerProxyApi;->onDeviceOrientationChanged(Lio/flutter/plugins/camerax/DeviceOrientationManager;Ljava/lang/String;Lkotlin/jvm/functions/Function1;)V

    .line 134
    return-void
.end method
