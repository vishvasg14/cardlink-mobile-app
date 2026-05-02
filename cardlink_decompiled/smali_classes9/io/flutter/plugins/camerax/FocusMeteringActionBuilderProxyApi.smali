.class Lio/flutter/plugins/camerax/FocusMeteringActionBuilderProxyApi;
.super Lio/flutter/plugins/camerax/PigeonApiFocusMeteringActionBuilder;
.source "FocusMeteringActionBuilderProxyApi.java"


# direct methods
.method constructor <init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V
    .locals 0
    .param p1, "pigeonRegistrar"    # Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    .line 18
    invoke-direct {p0, p1}, Lio/flutter/plugins/camerax/PigeonApiFocusMeteringActionBuilder;-><init>(Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;)V

    .line 19
    return-void
.end method


# virtual methods
.method public addPoint(Landroidx/camera/core/FocusMeteringAction$Builder;Landroidx/camera/core/MeteringPoint;)V
    .locals 0
    .param p1, "pigeonInstance"    # Landroidx/camera/core/FocusMeteringAction$Builder;
    .param p2, "point"    # Landroidx/camera/core/MeteringPoint;

    .line 36
    invoke-virtual {p1, p2}, Landroidx/camera/core/FocusMeteringAction$Builder;->addPoint(Landroidx/camera/core/MeteringPoint;)Landroidx/camera/core/FocusMeteringAction$Builder;

    .line 37
    return-void
.end method

.method public addPointWithMode(Landroidx/camera/core/FocusMeteringAction$Builder;Landroidx/camera/core/MeteringPoint;Lio/flutter/plugins/camerax/MeteringMode;)V
    .locals 1
    .param p1, "pigeonInstance"    # Landroidx/camera/core/FocusMeteringAction$Builder;
    .param p2, "point"    # Landroidx/camera/core/MeteringPoint;
    .param p3, "mode"    # Lio/flutter/plugins/camerax/MeteringMode;

    .line 44
    invoke-virtual {p0, p3}, Lio/flutter/plugins/camerax/FocusMeteringActionBuilderProxyApi;->getNativeMeteringMode(Lio/flutter/plugins/camerax/MeteringMode;)I

    move-result v0

    invoke-virtual {p1, p2, v0}, Landroidx/camera/core/FocusMeteringAction$Builder;->addPoint(Landroidx/camera/core/MeteringPoint;I)Landroidx/camera/core/FocusMeteringAction$Builder;

    .line 45
    return-void
.end method

.method public build(Landroidx/camera/core/FocusMeteringAction$Builder;)Landroidx/camera/core/FocusMeteringAction;
    .locals 1
    .param p1, "pigeonInstance"    # Landroidx/camera/core/FocusMeteringAction$Builder;

    .line 55
    invoke-virtual {p1}, Landroidx/camera/core/FocusMeteringAction$Builder;->build()Landroidx/camera/core/FocusMeteringAction;

    move-result-object v0

    return-object v0
.end method

.method public disableAutoCancel(Landroidx/camera/core/FocusMeteringAction$Builder;)V
    .locals 0
    .param p1, "pigeonInstance"    # Landroidx/camera/core/FocusMeteringAction$Builder;

    .line 49
    invoke-virtual {p1}, Landroidx/camera/core/FocusMeteringAction$Builder;->disableAutoCancel()Landroidx/camera/core/FocusMeteringAction$Builder;

    .line 50
    return-void
.end method

.method getNativeMeteringMode(Lio/flutter/plugins/camerax/MeteringMode;)I
    .locals 3
    .param p1, "mode"    # Lio/flutter/plugins/camerax/MeteringMode;

    .line 59
    sget-object v0, Lio/flutter/plugins/camerax/FocusMeteringActionBuilderProxyApi$1;->$SwitchMap$io$flutter$plugins$camerax$MeteringMode:[I

    invoke-virtual {p1}, Lio/flutter/plugins/camerax/MeteringMode;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    .line 68
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "MeteringMode "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " is unhandled by FocusMeteringActionBuilderProxyApi."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 65
    :pswitch_0
    const/4 v0, 0x4

    return v0

    .line 63
    :pswitch_1
    const/4 v0, 0x1

    return v0

    .line 61
    :pswitch_2
    const/4 v0, 0x2

    return v0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public pigeon_defaultConstructor(Landroidx/camera/core/MeteringPoint;)Landroidx/camera/core/FocusMeteringAction$Builder;
    .locals 1
    .param p1, "point"    # Landroidx/camera/core/MeteringPoint;

    .line 24
    new-instance v0, Landroidx/camera/core/FocusMeteringAction$Builder;

    invoke-direct {v0, p1}, Landroidx/camera/core/FocusMeteringAction$Builder;-><init>(Landroidx/camera/core/MeteringPoint;)V

    return-object v0
.end method

.method public withMode(Landroidx/camera/core/MeteringPoint;Lio/flutter/plugins/camerax/MeteringMode;)Landroidx/camera/core/FocusMeteringAction$Builder;
    .locals 2
    .param p1, "point"    # Landroidx/camera/core/MeteringPoint;
    .param p2, "mode"    # Lio/flutter/plugins/camerax/MeteringMode;

    .line 31
    new-instance v0, Landroidx/camera/core/FocusMeteringAction$Builder;

    invoke-virtual {p0, p2}, Lio/flutter/plugins/camerax/FocusMeteringActionBuilderProxyApi;->getNativeMeteringMode(Lio/flutter/plugins/camerax/MeteringMode;)I

    move-result v1

    invoke-direct {v0, p1, v1}, Landroidx/camera/core/FocusMeteringAction$Builder;-><init>(Landroidx/camera/core/MeteringPoint;I)V

    return-object v0
.end method
