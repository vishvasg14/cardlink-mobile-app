.class public interface abstract Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataHostApi;
.super Ljava/lang/Object;
.source "GeneratedCameraXLibrary.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/flutter/plugins/camerax/GeneratedCameraXLibrary;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "LiveDataHostApi"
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

    .line 3225
    sget-object v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataHostApiCodec;->INSTANCE:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataHostApiCodec;

    return-object v0
.end method

.method public static synthetic lambda$setup$0(Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataHostApi;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V
    .locals 9
    .param p0, "api"    # Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataHostApi;
    .param p1, "message"    # Ljava/lang/Object;
    .param p2, "reply"    # Lio/flutter/plugin/common/BasicMessageChannel$Reply;

    .line 3238
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 3239
    .local v0, "wrapped":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    move-object v1, p1

    check-cast v1, Ljava/util/ArrayList;

    .line 3240
    .local v1, "args":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    .line 3241
    .local v3, "identifierArg":Ljava/lang/Number;
    const/4 v4, 0x1

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    .line 3243
    .local v4, "observerIdentifierArg":Ljava/lang/Number;
    nop

    .line 3244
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

    .line 3245
    :goto_0
    if-nez v4, :cond_1

    move-object v7, v5

    goto :goto_1

    :cond_1
    invoke-virtual {v4}, Ljava/lang/Number;->longValue()J

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    .line 3243
    :goto_1
    invoke-interface {p0, v6, v7}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataHostApi;->observe(Ljava/lang/Long;Ljava/lang/Long;)V

    .line 3246
    invoke-virtual {v0, v2, v5}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 3250
    goto :goto_2

    .line 3247
    :catchall_0
    move-exception v2

    .line 3248
    .local v2, "exception":Ljava/lang/Throwable;
    invoke-static {v2}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary;->wrapError(Ljava/lang/Throwable;)Ljava/util/ArrayList;

    move-result-object v5

    .line 3249
    .local v5, "wrappedError":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    move-object v0, v5

    .line 3251
    .end local v2    # "exception":Ljava/lang/Throwable;
    .end local v5    # "wrappedError":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    :goto_2
    invoke-interface {p2, v0}, Lio/flutter/plugin/common/BasicMessageChannel$Reply;->reply(Ljava/lang/Object;)V

    .line 3252
    return-void
.end method

.method public static synthetic lambda$setup$1(Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataHostApi;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V
    .locals 7
    .param p0, "api"    # Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataHostApi;
    .param p1, "message"    # Ljava/lang/Object;
    .param p2, "reply"    # Lio/flutter/plugin/common/BasicMessageChannel$Reply;

    .line 3264
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 3265
    .local v0, "wrapped":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    move-object v1, p1

    check-cast v1, Ljava/util/ArrayList;

    .line 3266
    .local v1, "args":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    .line 3268
    .local v3, "identifierArg":Ljava/lang/Number;
    const/4 v4, 0x0

    if-nez v3, :cond_0

    move-object v5, v4

    goto :goto_0

    :cond_0
    :try_start_0
    invoke-virtual {v3}, Ljava/lang/Number;->longValue()J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    :goto_0
    invoke-interface {p0, v5}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataHostApi;->removeObservers(Ljava/lang/Long;)V

    .line 3269
    invoke-virtual {v0, v2, v4}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 3273
    goto :goto_1

    .line 3270
    :catchall_0
    move-exception v2

    .line 3271
    .local v2, "exception":Ljava/lang/Throwable;
    invoke-static {v2}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary;->wrapError(Ljava/lang/Throwable;)Ljava/util/ArrayList;

    move-result-object v4

    .line 3272
    .local v4, "wrappedError":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    move-object v0, v4

    .line 3274
    .end local v2    # "exception":Ljava/lang/Throwable;
    .end local v4    # "wrappedError":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    :goto_1
    invoke-interface {p2, v0}, Lio/flutter/plugin/common/BasicMessageChannel$Reply;->reply(Ljava/lang/Object;)V

    .line 3275
    return-void
.end method

.method public static synthetic lambda$setup$2(Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataHostApi;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V
    .locals 7
    .param p0, "api"    # Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataHostApi;
    .param p1, "message"    # Ljava/lang/Object;
    .param p2, "reply"    # Lio/flutter/plugin/common/BasicMessageChannel$Reply;

    .line 3287
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 3288
    .local v0, "wrapped":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    move-object v1, p1

    check-cast v1, Ljava/util/ArrayList;

    .line 3289
    .local v1, "args":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    .line 3290
    .local v3, "identifierArg":Ljava/lang/Number;
    const/4 v4, 0x1

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataSupportedTypeData;

    .line 3292
    .local v4, "typeArg":Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataSupportedTypeData;
    nop

    .line 3294
    if-nez v3, :cond_0

    const/4 v5, 0x0

    goto :goto_0

    :cond_0
    :try_start_0
    invoke-virtual {v3}, Ljava/lang/Number;->longValue()J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    .line 3293
    :goto_0
    invoke-interface {p0, v5, v4}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataHostApi;->getValue(Ljava/lang/Long;Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataSupportedTypeData;)Ljava/lang/Long;

    move-result-object v5

    .line 3295
    .local v5, "output":Ljava/lang/Long;
    invoke-virtual {v0, v2, v5}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 3299
    .end local v5    # "output":Ljava/lang/Long;
    goto :goto_1

    .line 3296
    :catchall_0
    move-exception v2

    .line 3297
    .local v2, "exception":Ljava/lang/Throwable;
    invoke-static {v2}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary;->wrapError(Ljava/lang/Throwable;)Ljava/util/ArrayList;

    move-result-object v5

    .line 3298
    .local v5, "wrappedError":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    move-object v0, v5

    .line 3300
    .end local v2    # "exception":Ljava/lang/Throwable;
    .end local v5    # "wrappedError":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    :goto_1
    invoke-interface {p2, v0}, Lio/flutter/plugin/common/BasicMessageChannel$Reply;->reply(Ljava/lang/Object;)V

    .line 3301
    return-void
.end method

.method public static setup(Lio/flutter/plugin/common/BinaryMessenger;Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataHostApi;)V
    .locals 4
    .param p0, "binaryMessenger"    # Lio/flutter/plugin/common/BinaryMessenger;
    .param p1, "api"    # Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataHostApi;

    .line 3232
    new-instance v0, Lio/flutter/plugin/common/BasicMessageChannel;

    .line 3234
    invoke-static {}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataHostApi;->getCodec()Lio/flutter/plugin/common/MessageCodec;

    move-result-object v1

    const-string v2, "dev.flutter.pigeon.LiveDataHostApi.observe"

    invoke-direct {v0, p0, v2, v1}, Lio/flutter/plugin/common/BasicMessageChannel;-><init>(Lio/flutter/plugin/common/BinaryMessenger;Ljava/lang/String;Lio/flutter/plugin/common/MessageCodec;)V

    .line 3235
    .local v0, "channel":Lio/flutter/plugin/common/BasicMessageChannel;, "Lio/flutter/plugin/common/BasicMessageChannel<Ljava/lang/Object;>;"
    const/4 v1, 0x0

    if-eqz p1, :cond_0

    .line 3236
    new-instance v2, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataHostApi$$ExternalSyntheticLambda0;

    invoke-direct {v2, p1}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataHostApi$$ExternalSyntheticLambda0;-><init>(Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataHostApi;)V

    invoke-virtual {v0, v2}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    goto :goto_0

    .line 3254
    :cond_0
    invoke-virtual {v0, v1}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    .line 3258
    .end local v0    # "channel":Lio/flutter/plugin/common/BasicMessageChannel;, "Lio/flutter/plugin/common/BasicMessageChannel<Ljava/lang/Object;>;"
    :goto_0
    new-instance v0, Lio/flutter/plugin/common/BasicMessageChannel;

    .line 3260
    invoke-static {}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataHostApi;->getCodec()Lio/flutter/plugin/common/MessageCodec;

    move-result-object v2

    const-string v3, "dev.flutter.pigeon.LiveDataHostApi.removeObservers"

    invoke-direct {v0, p0, v3, v2}, Lio/flutter/plugin/common/BasicMessageChannel;-><init>(Lio/flutter/plugin/common/BinaryMessenger;Ljava/lang/String;Lio/flutter/plugin/common/MessageCodec;)V

    .line 3261
    .restart local v0    # "channel":Lio/flutter/plugin/common/BasicMessageChannel;, "Lio/flutter/plugin/common/BasicMessageChannel<Ljava/lang/Object;>;"
    if-eqz p1, :cond_1

    .line 3262
    new-instance v2, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataHostApi$$ExternalSyntheticLambda1;

    invoke-direct {v2, p1}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataHostApi$$ExternalSyntheticLambda1;-><init>(Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataHostApi;)V

    invoke-virtual {v0, v2}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    goto :goto_1

    .line 3277
    :cond_1
    invoke-virtual {v0, v1}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    .line 3281
    .end local v0    # "channel":Lio/flutter/plugin/common/BasicMessageChannel;, "Lio/flutter/plugin/common/BasicMessageChannel<Ljava/lang/Object;>;"
    :goto_1
    new-instance v0, Lio/flutter/plugin/common/BasicMessageChannel;

    .line 3283
    invoke-static {}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataHostApi;->getCodec()Lio/flutter/plugin/common/MessageCodec;

    move-result-object v2

    const-string v3, "dev.flutter.pigeon.LiveDataHostApi.getValue"

    invoke-direct {v0, p0, v3, v2}, Lio/flutter/plugin/common/BasicMessageChannel;-><init>(Lio/flutter/plugin/common/BinaryMessenger;Ljava/lang/String;Lio/flutter/plugin/common/MessageCodec;)V

    .line 3284
    .restart local v0    # "channel":Lio/flutter/plugin/common/BasicMessageChannel;, "Lio/flutter/plugin/common/BasicMessageChannel<Ljava/lang/Object;>;"
    if-eqz p1, :cond_2

    .line 3285
    new-instance v1, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataHostApi$$ExternalSyntheticLambda2;

    invoke-direct {v1, p1}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataHostApi$$ExternalSyntheticLambda2;-><init>(Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataHostApi;)V

    invoke-virtual {v0, v1}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    goto :goto_2

    .line 3303
    :cond_2
    invoke-virtual {v0, v1}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    .line 3306
    .end local v0    # "channel":Lio/flutter/plugin/common/BasicMessageChannel;, "Lio/flutter/plugin/common/BasicMessageChannel<Ljava/lang/Object;>;"
    :goto_2
    return-void
.end method


# virtual methods
.method public abstract getValue(Ljava/lang/Long;Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataSupportedTypeData;)Ljava/lang/Long;
.end method

.method public abstract observe(Ljava/lang/Long;Ljava/lang/Long;)V
.end method

.method public abstract removeObservers(Ljava/lang/Long;)V
.end method
