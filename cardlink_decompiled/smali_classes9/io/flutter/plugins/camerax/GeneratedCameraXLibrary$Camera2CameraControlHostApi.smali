.class public interface abstract Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$Camera2CameraControlHostApi;
.super Ljava/lang/Object;
.source "GeneratedCameraXLibrary.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/flutter/plugins/camerax/GeneratedCameraXLibrary;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Camera2CameraControlHostApi"
.end annotation


# direct methods
.method public static getCodec()Lio/flutter/plugin/common/MessageCodec;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/flutter/plugin/common/MessageCodec<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 4282
    new-instance v0, Lio/flutter/plugin/common/StandardMessageCodec;

    invoke-direct {v0}, Lio/flutter/plugin/common/StandardMessageCodec;-><init>()V

    return-object v0
.end method

.method public static synthetic lambda$setup$0(Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$Camera2CameraControlHostApi;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V
    .locals 9
    .param p0, "api"    # Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$Camera2CameraControlHostApi;
    .param p1, "message"    # Ljava/lang/Object;
    .param p2, "reply"    # Lio/flutter/plugin/common/BasicMessageChannel$Reply;

    .line 4299
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 4300
    .local v0, "wrapped":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    move-object v1, p1

    check-cast v1, Ljava/util/ArrayList;

    .line 4301
    .local v1, "args":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    .line 4302
    .local v3, "identifierArg":Ljava/lang/Number;
    const/4 v4, 0x1

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    .line 4304
    .local v4, "cameraControlIdentifierArg":Ljava/lang/Number;
    nop

    .line 4305
    const/4 v5, 0x0

    if-nez v3, :cond_0

    move-object v6, v5

    goto :goto_0

    :cond_0
    :try_start_0
    invoke-virtual {v3}, Ljava/lang/Number;->longValue()J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    .line 4306
    :goto_0
    if-nez v4, :cond_1

    .line 4307
    move-object v7, v5

    goto :goto_1

    .line 4308
    :cond_1
    invoke-virtual {v4}, Ljava/lang/Number;->longValue()J

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    .line 4304
    :goto_1
    invoke-interface {p0, v6, v7}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$Camera2CameraControlHostApi;->create(Ljava/lang/Long;Ljava/lang/Long;)V

    .line 4309
    invoke-virtual {v0, v2, v5}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 4313
    goto :goto_2

    .line 4310
    :catchall_0
    move-exception v2

    .line 4311
    .local v2, "exception":Ljava/lang/Throwable;
    invoke-static {v2}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary;->wrapError(Ljava/lang/Throwable;)Ljava/util/ArrayList;

    move-result-object v5

    .line 4312
    .local v5, "wrappedError":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    move-object v0, v5

    .line 4314
    .end local v2    # "exception":Ljava/lang/Throwable;
    .end local v5    # "wrappedError":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    :goto_2
    invoke-interface {p2, v0}, Lio/flutter/plugin/common/BasicMessageChannel$Reply;->reply(Ljava/lang/Object;)V

    .line 4315
    return-void
.end method

.method public static synthetic lambda$setup$1(Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$Camera2CameraControlHostApi;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V
    .locals 9
    .param p0, "api"    # Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$Camera2CameraControlHostApi;
    .param p1, "message"    # Ljava/lang/Object;
    .param p2, "reply"    # Lio/flutter/plugin/common/BasicMessageChannel$Reply;

    .line 4329
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 4330
    .local v0, "wrapped":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    move-object v1, p1

    check-cast v1, Ljava/util/ArrayList;

    .line 4331
    .local v1, "args":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    .line 4332
    .local v2, "identifierArg":Ljava/lang/Number;
    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    .line 4333
    .local v3, "captureRequestOptionsIdentifierArg":Ljava/lang/Number;
    new-instance v4, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$Camera2CameraControlHostApi$1;

    invoke-direct {v4, v0, p2}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$Camera2CameraControlHostApi$1;-><init>(Ljava/util/ArrayList;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V

    .line 4346
    .local v4, "resultCallback":Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$Result;, "Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$Result<Ljava/lang/Void;>;"
    nop

    .line 4347
    const/4 v5, 0x0

    if-nez v2, :cond_0

    move-object v6, v5

    goto :goto_0

    :cond_0
    invoke-virtual {v2}, Ljava/lang/Number;->longValue()J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    .line 4348
    :goto_0
    if-nez v3, :cond_1

    .line 4349
    goto :goto_1

    .line 4350
    :cond_1
    invoke-virtual {v3}, Ljava/lang/Number;->longValue()J

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    .line 4346
    :goto_1
    invoke-interface {p0, v6, v5, v4}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$Camera2CameraControlHostApi;->addCaptureRequestOptions(Ljava/lang/Long;Ljava/lang/Long;Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$Result;)V

    .line 4352
    return-void
.end method

.method public static setup(Lio/flutter/plugin/common/BinaryMessenger;Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$Camera2CameraControlHostApi;)V
    .locals 4
    .param p0, "binaryMessenger"    # Lio/flutter/plugin/common/BinaryMessenger;
    .param p1, "api"    # Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$Camera2CameraControlHostApi;

    .line 4291
    new-instance v0, Lio/flutter/plugin/common/BasicMessageChannel;

    .line 4295
    invoke-static {}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$Camera2CameraControlHostApi;->getCodec()Lio/flutter/plugin/common/MessageCodec;

    move-result-object v1

    const-string v2, "dev.flutter.pigeon.Camera2CameraControlHostApi.create"

    invoke-direct {v0, p0, v2, v1}, Lio/flutter/plugin/common/BasicMessageChannel;-><init>(Lio/flutter/plugin/common/BinaryMessenger;Ljava/lang/String;Lio/flutter/plugin/common/MessageCodec;)V

    .line 4296
    .local v0, "channel":Lio/flutter/plugin/common/BasicMessageChannel;, "Lio/flutter/plugin/common/BasicMessageChannel<Ljava/lang/Object;>;"
    const/4 v1, 0x0

    if-eqz p1, :cond_0

    .line 4297
    new-instance v2, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$Camera2CameraControlHostApi$$ExternalSyntheticLambda0;

    invoke-direct {v2, p1}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$Camera2CameraControlHostApi$$ExternalSyntheticLambda0;-><init>(Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$Camera2CameraControlHostApi;)V

    invoke-virtual {v0, v2}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    goto :goto_0

    .line 4317
    :cond_0
    invoke-virtual {v0, v1}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    .line 4321
    .end local v0    # "channel":Lio/flutter/plugin/common/BasicMessageChannel;, "Lio/flutter/plugin/common/BasicMessageChannel<Ljava/lang/Object;>;"
    :goto_0
    new-instance v0, Lio/flutter/plugin/common/BasicMessageChannel;

    .line 4325
    invoke-static {}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$Camera2CameraControlHostApi;->getCodec()Lio/flutter/plugin/common/MessageCodec;

    move-result-object v2

    const-string v3, "dev.flutter.pigeon.Camera2CameraControlHostApi.addCaptureRequestOptions"

    invoke-direct {v0, p0, v3, v2}, Lio/flutter/plugin/common/BasicMessageChannel;-><init>(Lio/flutter/plugin/common/BinaryMessenger;Ljava/lang/String;Lio/flutter/plugin/common/MessageCodec;)V

    .line 4326
    .restart local v0    # "channel":Lio/flutter/plugin/common/BasicMessageChannel;, "Lio/flutter/plugin/common/BasicMessageChannel<Ljava/lang/Object;>;"
    if-eqz p1, :cond_1

    .line 4327
    new-instance v1, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$Camera2CameraControlHostApi$$ExternalSyntheticLambda1;

    invoke-direct {v1, p1}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$Camera2CameraControlHostApi$$ExternalSyntheticLambda1;-><init>(Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$Camera2CameraControlHostApi;)V

    invoke-virtual {v0, v1}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    goto :goto_1

    .line 4354
    :cond_1
    invoke-virtual {v0, v1}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    .line 4357
    .end local v0    # "channel":Lio/flutter/plugin/common/BasicMessageChannel;, "Lio/flutter/plugin/common/BasicMessageChannel<Ljava/lang/Object;>;"
    :goto_1
    return-void
.end method


# virtual methods
.method public abstract addCaptureRequestOptions(Ljava/lang/Long;Ljava/lang/Long;Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$Result;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Long;",
            "Ljava/lang/Long;",
            "Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$Result<",
            "Ljava/lang/Void;",
            ">;)V"
        }
    .end annotation
.end method

.method public abstract create(Ljava/lang/Long;Ljava/lang/Long;)V
.end method
