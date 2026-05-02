.class public Lio/flutter/plugins/camerax/DeviceOrientationManager;
.super Ljava/lang/Object;
.source "DeviceOrientationManager.java"


# static fields
.field private static final orientationIntentFilter:Landroid/content/IntentFilter;


# instance fields
.field private final api:Lio/flutter/plugins/camerax/DeviceOrientationManagerProxyApi;

.field private broadcastReceiver:Landroid/content/BroadcastReceiver;

.field private lastOrientation:Lio/flutter/embedding/engine/systemchannels/PlatformChannel$DeviceOrientation;

.field protected orientationEventListener:Landroid/view/OrientationEventListener;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 28
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.CONFIGURATION_CHANGED"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    sput-object v0, Lio/flutter/plugins/camerax/DeviceOrientationManager;->orientationIntentFilter:Landroid/content/IntentFilter;

    return-void
.end method

.method constructor <init>(Lio/flutter/plugins/camerax/DeviceOrientationManagerProxyApi;)V
    .locals 0
    .param p1, "api"    # Lio/flutter/plugins/camerax/DeviceOrientationManagerProxyApi;

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    iput-object p1, p0, Lio/flutter/plugins/camerax/DeviceOrientationManager;->api:Lio/flutter/plugins/camerax/DeviceOrientationManagerProxyApi;

    .line 39
    return-void
.end method

.method static handleOrientationChange(Lio/flutter/plugins/camerax/DeviceOrientationManager;Lio/flutter/embedding/engine/systemchannels/PlatformChannel$DeviceOrientation;Lio/flutter/embedding/engine/systemchannels/PlatformChannel$DeviceOrientation;Lio/flutter/plugins/camerax/DeviceOrientationManagerProxyApi;)V
    .locals 2
    .param p0, "manager"    # Lio/flutter/plugins/camerax/DeviceOrientationManager;
    .param p1, "newOrientation"    # Lio/flutter/embedding/engine/systemchannels/PlatformChannel$DeviceOrientation;
    .param p2, "previousOrientation"    # Lio/flutter/embedding/engine/systemchannels/PlatformChannel$DeviceOrientation;
    .param p3, "api"    # Lio/flutter/plugins/camerax/DeviceOrientationManagerProxyApi;

    .line 116
    invoke-virtual {p1, p2}, Lio/flutter/embedding/engine/systemchannels/PlatformChannel$DeviceOrientation;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 117
    invoke-virtual {p3}, Lio/flutter/plugins/camerax/DeviceOrientationManagerProxyApi;->getPigeonRegistrar()Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    move-result-object v0

    new-instance v1, Lio/flutter/plugins/camerax/DeviceOrientationManager$2;

    invoke-direct {v1, p3, p0, p1}, Lio/flutter/plugins/camerax/DeviceOrientationManager$2;-><init>(Lio/flutter/plugins/camerax/DeviceOrientationManagerProxyApi;Lio/flutter/plugins/camerax/DeviceOrientationManager;Lio/flutter/embedding/engine/systemchannels/PlatformChannel$DeviceOrientation;)V

    .line 118
    invoke-virtual {v0, v1}, Lio/flutter/plugins/camerax/ProxyApiRegistrar;->runOnMainThread(Lio/flutter/plugins/camerax/ProxyApiRegistrar$FlutterMethodRunnable;)V

    .line 137
    :cond_0
    return-void
.end method


# virtual methods
.method protected createOrientationEventListener()Landroid/view/OrientationEventListener;
    .locals 2

    .line 72
    new-instance v0, Lio/flutter/plugins/camerax/DeviceOrientationManager$1;

    invoke-virtual {p0}, Lio/flutter/plugins/camerax/DeviceOrientationManager;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lio/flutter/plugins/camerax/DeviceOrientationManager$1;-><init>(Lio/flutter/plugins/camerax/DeviceOrientationManager;Landroid/content/Context;)V

    return-object v0
.end method

.method getContext()Landroid/content/Context;
    .locals 1

    .line 43
    iget-object v0, p0, Lio/flutter/plugins/camerax/DeviceOrientationManager;->api:Lio/flutter/plugins/camerax/DeviceOrientationManagerProxyApi;

    invoke-virtual {v0}, Lio/flutter/plugins/camerax/DeviceOrientationManagerProxyApi;->getPigeonRegistrar()Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    move-result-object v0

    invoke-virtual {v0}, Lio/flutter/plugins/camerax/ProxyApiRegistrar;->getContext()Landroid/content/Context;

    move-result-object v0

    return-object v0
.end method

.method getDefaultRotation()I
    .locals 3

    .line 186
    invoke-virtual {p0}, Lio/flutter/plugins/camerax/DeviceOrientationManager;->getDisplay()Landroid/view/Display;

    move-result-object v0

    .line 188
    .local v0, "display":Landroid/view/Display;
    if-nez v0, :cond_0

    .line 192
    const-string v1, "DeviceOrientationManager"

    const-string v2, "Cannot get display: Activity may be null (destroyed or not yet attached) due to a race condition."

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 195
    const/4 v1, 0x0

    return v1

    .line 198
    :cond_0
    invoke-virtual {v0}, Landroid/view/Display;->getRotation()I

    move-result v1

    return v1
.end method

.method getDisplay()Landroid/view/Display;
    .locals 1

    .line 212
    iget-object v0, p0, Lio/flutter/plugins/camerax/DeviceOrientationManager;->api:Lio/flutter/plugins/camerax/DeviceOrientationManagerProxyApi;

    invoke-virtual {v0}, Lio/flutter/plugins/camerax/DeviceOrientationManagerProxyApi;->getPigeonRegistrar()Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    move-result-object v0

    invoke-virtual {v0}, Lio/flutter/plugins/camerax/ProxyApiRegistrar;->getDisplay()Landroid/view/Display;

    move-result-object v0

    return-object v0
.end method

.method getUiOrientation()Lio/flutter/embedding/engine/systemchannels/PlatformChannel$DeviceOrientation;
    .locals 3

    .line 151
    invoke-virtual {p0}, Lio/flutter/plugins/camerax/DeviceOrientationManager;->getDefaultRotation()I

    move-result v0

    .line 152
    .local v0, "rotation":I
    invoke-virtual {p0}, Lio/flutter/plugins/camerax/DeviceOrientationManager;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget v1, v1, Landroid/content/res/Configuration;->orientation:I

    .line 154
    .local v1, "orientation":I
    const/4 v2, 0x1

    packed-switch v1, :pswitch_data_0

    .line 170
    sget-object v2, Lio/flutter/embedding/engine/systemchannels/PlatformChannel$DeviceOrientation;->PORTRAIT_UP:Lio/flutter/embedding/engine/systemchannels/PlatformChannel$DeviceOrientation;

    return-object v2

    .line 162
    :pswitch_0
    if-eqz v0, :cond_1

    if-ne v0, v2, :cond_0

    goto :goto_0

    .line 165
    :cond_0
    sget-object v2, Lio/flutter/embedding/engine/systemchannels/PlatformChannel$DeviceOrientation;->LANDSCAPE_RIGHT:Lio/flutter/embedding/engine/systemchannels/PlatformChannel$DeviceOrientation;

    return-object v2

    .line 163
    :cond_1
    :goto_0
    sget-object v2, Lio/flutter/embedding/engine/systemchannels/PlatformChannel$DeviceOrientation;->LANDSCAPE_LEFT:Lio/flutter/embedding/engine/systemchannels/PlatformChannel$DeviceOrientation;

    return-object v2

    .line 156
    :pswitch_1
    if-eqz v0, :cond_3

    if-ne v0, v2, :cond_2

    goto :goto_1

    .line 159
    :cond_2
    sget-object v2, Lio/flutter/embedding/engine/systemchannels/PlatformChannel$DeviceOrientation;->PORTRAIT_DOWN:Lio/flutter/embedding/engine/systemchannels/PlatformChannel$DeviceOrientation;

    return-object v2

    .line 157
    :cond_3
    :goto_1
    sget-object v2, Lio/flutter/embedding/engine/systemchannels/PlatformChannel$DeviceOrientation;->PORTRAIT_UP:Lio/flutter/embedding/engine/systemchannels/PlatformChannel$DeviceOrientation;

    return-object v2

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method handleUiOrientationChange()V
    .locals 3

    .line 99
    invoke-virtual {p0}, Lio/flutter/plugins/camerax/DeviceOrientationManager;->getUiOrientation()Lio/flutter/embedding/engine/systemchannels/PlatformChannel$DeviceOrientation;

    move-result-object v0

    .line 100
    .local v0, "orientation":Lio/flutter/embedding/engine/systemchannels/PlatformChannel$DeviceOrientation;
    iget-object v1, p0, Lio/flutter/plugins/camerax/DeviceOrientationManager;->lastOrientation:Lio/flutter/embedding/engine/systemchannels/PlatformChannel$DeviceOrientation;

    iget-object v2, p0, Lio/flutter/plugins/camerax/DeviceOrientationManager;->api:Lio/flutter/plugins/camerax/DeviceOrientationManagerProxyApi;

    invoke-static {p0, v0, v1, v2}, Lio/flutter/plugins/camerax/DeviceOrientationManager;->handleOrientationChange(Lio/flutter/plugins/camerax/DeviceOrientationManager;Lio/flutter/embedding/engine/systemchannels/PlatformChannel$DeviceOrientation;Lio/flutter/embedding/engine/systemchannels/PlatformChannel$DeviceOrientation;Lio/flutter/plugins/camerax/DeviceOrientationManagerProxyApi;)V

    .line 101
    iput-object v0, p0, Lio/flutter/plugins/camerax/DeviceOrientationManager;->lastOrientation:Lio/flutter/embedding/engine/systemchannels/PlatformChannel$DeviceOrientation;

    .line 102
    return-void
.end method

.method public start()V
    .locals 1

    .line 55
    invoke-virtual {p0}, Lio/flutter/plugins/camerax/DeviceOrientationManager;->stop()V

    .line 59
    invoke-virtual {p0}, Lio/flutter/plugins/camerax/DeviceOrientationManager;->createOrientationEventListener()Landroid/view/OrientationEventListener;

    move-result-object v0

    iput-object v0, p0, Lio/flutter/plugins/camerax/DeviceOrientationManager;->orientationEventListener:Landroid/view/OrientationEventListener;

    .line 60
    iget-object v0, p0, Lio/flutter/plugins/camerax/DeviceOrientationManager;->orientationEventListener:Landroid/view/OrientationEventListener;

    invoke-virtual {v0}, Landroid/view/OrientationEventListener;->enable()V

    .line 61
    return-void
.end method

.method public stop()V
    .locals 2

    .line 82
    iget-object v0, p0, Lio/flutter/plugins/camerax/DeviceOrientationManager;->orientationEventListener:Landroid/view/OrientationEventListener;

    if-nez v0, :cond_0

    .line 83
    return-void

    .line 85
    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lio/flutter/plugins/camerax/DeviceOrientationManager;->lastOrientation:Lio/flutter/embedding/engine/systemchannels/PlatformChannel$DeviceOrientation;

    .line 87
    iget-object v1, p0, Lio/flutter/plugins/camerax/DeviceOrientationManager;->orientationEventListener:Landroid/view/OrientationEventListener;

    invoke-virtual {v1}, Landroid/view/OrientationEventListener;->disable()V

    .line 88
    iput-object v0, p0, Lio/flutter/plugins/camerax/DeviceOrientationManager;->orientationEventListener:Landroid/view/OrientationEventListener;

    .line 89
    return-void
.end method
