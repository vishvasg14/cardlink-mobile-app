.class public interface abstract Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CaptureRequestOptionsHostApi;
.super Ljava/lang/Object;
.source "GeneratedCameraXLibrary.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/flutter/plugins/camerax/GeneratedCameraXLibrary;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "CaptureRequestOptionsHostApi"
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

    .line 4233
    sget-object v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CaptureRequestOptionsHostApiCodec;->INSTANCE:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CaptureRequestOptionsHostApiCodec;

    return-object v0
.end method

.method public static synthetic lambda$setup$0(Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CaptureRequestOptionsHostApi;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V
    .locals 8
    .param p0, "api"    # Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CaptureRequestOptionsHostApi;
    .param p1, "message"    # Ljava/lang/Object;
    .param p2, "reply"    # Lio/flutter/plugin/common/BasicMessageChannel$Reply;

    .line 4250
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 4251
    .local v0, "wrapped":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    move-object v1, p1

    check-cast v1, Ljava/util/ArrayList;

    .line 4252
    .local v1, "args":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    .line 4253
    .local v3, "identifierArg":Ljava/lang/Number;
    const/4 v4, 0x1

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map;

    .line 4255
    .local v4, "optionsArg":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Long;Ljava/lang/Object;>;"
    nop

    .line 4256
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

    .line 4255
    :goto_0
    invoke-interface {p0, v6, v4}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CaptureRequestOptionsHostApi;->create(Ljava/lang/Long;Ljava/util/Map;)V

    .line 4257
    invoke-virtual {v0, v2, v5}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 4261
    goto :goto_1

    .line 4258
    :catchall_0
    move-exception v2

    .line 4259
    .local v2, "exception":Ljava/lang/Throwable;
    invoke-static {v2}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary;->wrapError(Ljava/lang/Throwable;)Ljava/util/ArrayList;

    move-result-object v5

    .line 4260
    .local v5, "wrappedError":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    move-object v0, v5

    .line 4262
    .end local v2    # "exception":Ljava/lang/Throwable;
    .end local v5    # "wrappedError":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    :goto_1
    invoke-interface {p2, v0}, Lio/flutter/plugin/common/BasicMessageChannel$Reply;->reply(Ljava/lang/Object;)V

    .line 4263
    return-void
.end method

.method public static setup(Lio/flutter/plugin/common/BinaryMessenger;Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CaptureRequestOptionsHostApi;)V
    .locals 3
    .param p0, "binaryMessenger"    # Lio/flutter/plugin/common/BinaryMessenger;
    .param p1, "api"    # Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CaptureRequestOptionsHostApi;

    .line 4242
    new-instance v0, Lio/flutter/plugin/common/BasicMessageChannel;

    .line 4246
    invoke-static {}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CaptureRequestOptionsHostApi;->getCodec()Lio/flutter/plugin/common/MessageCodec;

    move-result-object v1

    const-string v2, "dev.flutter.pigeon.CaptureRequestOptionsHostApi.create"

    invoke-direct {v0, p0, v2, v1}, Lio/flutter/plugin/common/BasicMessageChannel;-><init>(Lio/flutter/plugin/common/BinaryMessenger;Ljava/lang/String;Lio/flutter/plugin/common/MessageCodec;)V

    .line 4247
    .local v0, "channel":Lio/flutter/plugin/common/BasicMessageChannel;, "Lio/flutter/plugin/common/BasicMessageChannel<Ljava/lang/Object;>;"
    if-eqz p1, :cond_0

    .line 4248
    new-instance v1, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CaptureRequestOptionsHostApi$$ExternalSyntheticLambda0;

    invoke-direct {v1, p1}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CaptureRequestOptionsHostApi$$ExternalSyntheticLambda0;-><init>(Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CaptureRequestOptionsHostApi;)V

    invoke-virtual {v0, v1}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    goto :goto_0

    .line 4265
    :cond_0
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    .line 4268
    .end local v0    # "channel":Lio/flutter/plugin/common/BasicMessageChannel;, "Lio/flutter/plugin/common/BasicMessageChannel<Ljava/lang/Object;>;"
    :goto_0
    return-void
.end method


# virtual methods
.method public abstract create(Ljava/lang/Long;Ljava/util/Map;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Long;",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation
.end method
