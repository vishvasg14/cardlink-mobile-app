.class Lio/flutter/plugins/camerax/CameraStateProxyApi;
.super Lio/flutter/plugins/camerax/PigeonApiCameraState;
.source "CameraStateProxyApi.java"


# direct methods
.method constructor <init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V
    .locals 0
    .param p1, "pigeonRegistrar"    # Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    .line 19
    invoke-direct {p0, p1}, Lio/flutter/plugins/camerax/PigeonApiCameraState;-><init>(Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;)V

    .line 20
    return-void
.end method


# virtual methods
.method public error(Landroidx/camera/core/CameraState;)Landroidx/camera/core/CameraState$StateError;
    .locals 1
    .param p1, "pigeonInstance"    # Landroidx/camera/core/CameraState;

    .line 43
    invoke-virtual {p1}, Landroidx/camera/core/CameraState;->getError()Landroidx/camera/core/CameraState$StateError;

    move-result-object v0

    return-object v0
.end method

.method public type(Landroidx/camera/core/CameraState;)Lio/flutter/plugins/camerax/CameraStateType;
    .locals 2
    .param p1, "pigeonInstance"    # Landroidx/camera/core/CameraState;

    .line 25
    sget-object v0, Lio/flutter/plugins/camerax/CameraStateProxyApi$1;->$SwitchMap$androidx$camera$core$CameraState$Type:[I

    invoke-virtual {p1}, Landroidx/camera/core/CameraState;->getType()Landroidx/camera/core/CameraState$Type;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/camera/core/CameraState$Type;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    .line 37
    sget-object v0, Lio/flutter/plugins/camerax/CameraStateType;->UNKNOWN:Lio/flutter/plugins/camerax/CameraStateType;

    return-object v0

    .line 35
    :pswitch_0
    sget-object v0, Lio/flutter/plugins/camerax/CameraStateType;->CLOSED:Lio/flutter/plugins/camerax/CameraStateType;

    return-object v0

    .line 33
    :pswitch_1
    sget-object v0, Lio/flutter/plugins/camerax/CameraStateType;->CLOSING:Lio/flutter/plugins/camerax/CameraStateType;

    return-object v0

    .line 31
    :pswitch_2
    sget-object v0, Lio/flutter/plugins/camerax/CameraStateType;->OPEN:Lio/flutter/plugins/camerax/CameraStateType;

    return-object v0

    .line 29
    :pswitch_3
    sget-object v0, Lio/flutter/plugins/camerax/CameraStateType;->OPENING:Lio/flutter/plugins/camerax/CameraStateType;

    return-object v0

    .line 27
    :pswitch_4
    sget-object v0, Lio/flutter/plugins/camerax/CameraStateType;->PENDING_OPEN:Lio/flutter/plugins/camerax/CameraStateType;

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
