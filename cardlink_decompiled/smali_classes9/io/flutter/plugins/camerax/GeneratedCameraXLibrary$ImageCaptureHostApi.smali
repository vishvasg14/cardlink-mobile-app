.class public interface abstract Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ImageCaptureHostApi;
.super Ljava/lang/Object;
.source "GeneratedCameraXLibrary.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/flutter/plugins/camerax/GeneratedCameraXLibrary;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "ImageCaptureHostApi"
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

    .line 2462
    new-instance v0, Lio/flutter/plugin/common/StandardMessageCodec;

    invoke-direct {v0}, Lio/flutter/plugin/common/StandardMessageCodec;-><init>()V

    return-object v0
.end method

.method public static synthetic lambda$setup$0(Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ImageCaptureHostApi;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V
    .locals 13
    .param p0, "api"    # Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ImageCaptureHostApi;
    .param p1, "message"    # Ljava/lang/Object;
    .param p2, "reply"    # Lio/flutter/plugin/common/BasicMessageChannel$Reply;

    .line 2476
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2477
    .local v0, "wrapped":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    move-object v1, p1

    check-cast v1, Ljava/util/ArrayList;

    .line 2478
    .local v1, "args":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    .line 2479
    .local v3, "identifierArg":Ljava/lang/Number;
    const/4 v4, 0x1

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    .line 2480
    .local v4, "targetRotationArg":Ljava/lang/Number;
    const/4 v5, 0x2

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Number;

    .line 2481
    .local v5, "flashModeArg":Ljava/lang/Number;
    const/4 v6, 0x3

    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Number;

    .line 2483
    .local v6, "resolutionSelectorIdArg":Ljava/lang/Number;
    nop

    .line 2484
    const/4 v7, 0x0

    if-nez v3, :cond_0

    move-object v8, v7

    goto :goto_0

    :cond_0
    :try_start_0
    invoke-virtual {v3}, Ljava/lang/Number;->longValue()J

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    .line 2485
    :goto_0
    if-nez v4, :cond_1

    move-object v9, v7

    goto :goto_1

    :cond_1
    invoke-virtual {v4}, Ljava/lang/Number;->longValue()J

    move-result-wide v9

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    .line 2486
    :goto_1
    if-nez v5, :cond_2

    move-object v10, v7

    goto :goto_2

    :cond_2
    invoke-virtual {v5}, Ljava/lang/Number;->longValue()J

    move-result-wide v10

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    .line 2487
    :goto_2
    if-nez v6, :cond_3

    .line 2488
    move-object v11, v7

    goto :goto_3

    .line 2489
    :cond_3
    invoke-virtual {v6}, Ljava/lang/Number;->longValue()J

    move-result-wide v11

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    .line 2483
    :goto_3
    invoke-interface {p0, v8, v9, v10, v11}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ImageCaptureHostApi;->create(Ljava/lang/Long;Ljava/lang/Long;Ljava/lang/Long;Ljava/lang/Long;)V

    .line 2490
    invoke-virtual {v0, v2, v7}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2494
    goto :goto_4

    .line 2491
    :catchall_0
    move-exception v2

    .line 2492
    .local v2, "exception":Ljava/lang/Throwable;
    invoke-static {v2}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary;->wrapError(Ljava/lang/Throwable;)Ljava/util/ArrayList;

    move-result-object v7

    .line 2493
    .local v7, "wrappedError":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    move-object v0, v7

    .line 2495
    .end local v2    # "exception":Ljava/lang/Throwable;
    .end local v7    # "wrappedError":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    :goto_4
    invoke-interface {p2, v0}, Lio/flutter/plugin/common/BasicMessageChannel$Reply;->reply(Ljava/lang/Object;)V

    .line 2496
    return-void
.end method

.method public static synthetic lambda$setup$1(Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ImageCaptureHostApi;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V
    .locals 9
    .param p0, "api"    # Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ImageCaptureHostApi;
    .param p1, "message"    # Ljava/lang/Object;
    .param p2, "reply"    # Lio/flutter/plugin/common/BasicMessageChannel$Reply;

    .line 2508
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2509
    .local v0, "wrapped":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    move-object v1, p1

    check-cast v1, Ljava/util/ArrayList;

    .line 2510
    .local v1, "args":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    .line 2511
    .local v3, "identifierArg":Ljava/lang/Number;
    const/4 v4, 0x1

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    .line 2513
    .local v4, "flashModeArg":Ljava/lang/Number;
    nop

    .line 2514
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

    .line 2515
    :goto_0
    if-nez v4, :cond_1

    move-object v7, v5

    goto :goto_1

    :cond_1
    invoke-virtual {v4}, Ljava/lang/Number;->longValue()J

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    .line 2513
    :goto_1
    invoke-interface {p0, v6, v7}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ImageCaptureHostApi;->setFlashMode(Ljava/lang/Long;Ljava/lang/Long;)V

    .line 2516
    invoke-virtual {v0, v2, v5}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2520
    goto :goto_2

    .line 2517
    :catchall_0
    move-exception v2

    .line 2518
    .local v2, "exception":Ljava/lang/Throwable;
    invoke-static {v2}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary;->wrapError(Ljava/lang/Throwable;)Ljava/util/ArrayList;

    move-result-object v5

    .line 2519
    .local v5, "wrappedError":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    move-object v0, v5

    .line 2521
    .end local v2    # "exception":Ljava/lang/Throwable;
    .end local v5    # "wrappedError":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    :goto_2
    invoke-interface {p2, v0}, Lio/flutter/plugin/common/BasicMessageChannel$Reply;->reply(Ljava/lang/Object;)V

    .line 2522
    return-void
.end method

.method public static synthetic lambda$setup$2(Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ImageCaptureHostApi;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V
    .locals 6
    .param p0, "api"    # Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ImageCaptureHostApi;
    .param p1, "message"    # Ljava/lang/Object;
    .param p2, "reply"    # Lio/flutter/plugin/common/BasicMessageChannel$Reply;

    .line 2534
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2535
    .local v0, "wrapped":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    move-object v1, p1

    check-cast v1, Ljava/util/ArrayList;

    .line 2536
    .local v1, "args":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    .line 2537
    .local v2, "identifierArg":Ljava/lang/Number;
    new-instance v3, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ImageCaptureHostApi$1;

    invoke-direct {v3, v0, p2}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ImageCaptureHostApi$1;-><init>(Ljava/util/ArrayList;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V

    .line 2550
    .local v3, "resultCallback":Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$Result;, "Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$Result<Ljava/lang/String;>;"
    nop

    .line 2551
    if-nez v2, :cond_0

    const/4 v4, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v2}, Ljava/lang/Number;->longValue()J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    .line 2550
    :goto_0
    invoke-interface {p0, v4, v3}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ImageCaptureHostApi;->takePicture(Ljava/lang/Long;Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$Result;)V

    .line 2552
    return-void
.end method

.method public static synthetic lambda$setup$3(Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ImageCaptureHostApi;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V
    .locals 9
    .param p0, "api"    # Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ImageCaptureHostApi;
    .param p1, "message"    # Ljava/lang/Object;
    .param p2, "reply"    # Lio/flutter/plugin/common/BasicMessageChannel$Reply;

    .line 2566
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2567
    .local v0, "wrapped":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    move-object v1, p1

    check-cast v1, Ljava/util/ArrayList;

    .line 2568
    .local v1, "args":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    .line 2569
    .local v3, "identifierArg":Ljava/lang/Number;
    const/4 v4, 0x1

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    .line 2571
    .local v4, "rotationArg":Ljava/lang/Number;
    nop

    .line 2572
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

    .line 2573
    :goto_0
    if-nez v4, :cond_1

    move-object v7, v5

    goto :goto_1

    :cond_1
    invoke-virtual {v4}, Ljava/lang/Number;->longValue()J

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    .line 2571
    :goto_1
    invoke-interface {p0, v6, v7}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ImageCaptureHostApi;->setTargetRotation(Ljava/lang/Long;Ljava/lang/Long;)V

    .line 2574
    invoke-virtual {v0, v2, v5}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2578
    goto :goto_2

    .line 2575
    :catchall_0
    move-exception v2

    .line 2576
    .local v2, "exception":Ljava/lang/Throwable;
    invoke-static {v2}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary;->wrapError(Ljava/lang/Throwable;)Ljava/util/ArrayList;

    move-result-object v5

    .line 2577
    .local v5, "wrappedError":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    move-object v0, v5

    .line 2579
    .end local v2    # "exception":Ljava/lang/Throwable;
    .end local v5    # "wrappedError":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    :goto_2
    invoke-interface {p2, v0}, Lio/flutter/plugin/common/BasicMessageChannel$Reply;->reply(Ljava/lang/Object;)V

    .line 2580
    return-void
.end method

.method public static setup(Lio/flutter/plugin/common/BinaryMessenger;Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ImageCaptureHostApi;)V
    .locals 4
    .param p0, "binaryMessenger"    # Lio/flutter/plugin/common/BinaryMessenger;
    .param p1, "api"    # Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ImageCaptureHostApi;

    .line 2470
    new-instance v0, Lio/flutter/plugin/common/BasicMessageChannel;

    .line 2472
    invoke-static {}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ImageCaptureHostApi;->getCodec()Lio/flutter/plugin/common/MessageCodec;

    move-result-object v1

    const-string v2, "dev.flutter.pigeon.ImageCaptureHostApi.create"

    invoke-direct {v0, p0, v2, v1}, Lio/flutter/plugin/common/BasicMessageChannel;-><init>(Lio/flutter/plugin/common/BinaryMessenger;Ljava/lang/String;Lio/flutter/plugin/common/MessageCodec;)V

    .line 2473
    .local v0, "channel":Lio/flutter/plugin/common/BasicMessageChannel;, "Lio/flutter/plugin/common/BasicMessageChannel<Ljava/lang/Object;>;"
    const/4 v1, 0x0

    if-eqz p1, :cond_0

    .line 2474
    new-instance v2, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ImageCaptureHostApi$$ExternalSyntheticLambda0;

    invoke-direct {v2, p1}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ImageCaptureHostApi$$ExternalSyntheticLambda0;-><init>(Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ImageCaptureHostApi;)V

    invoke-virtual {v0, v2}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    goto :goto_0

    .line 2498
    :cond_0
    invoke-virtual {v0, v1}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    .line 2502
    .end local v0    # "channel":Lio/flutter/plugin/common/BasicMessageChannel;, "Lio/flutter/plugin/common/BasicMessageChannel<Ljava/lang/Object;>;"
    :goto_0
    new-instance v0, Lio/flutter/plugin/common/BasicMessageChannel;

    .line 2504
    invoke-static {}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ImageCaptureHostApi;->getCodec()Lio/flutter/plugin/common/MessageCodec;

    move-result-object v2

    const-string v3, "dev.flutter.pigeon.ImageCaptureHostApi.setFlashMode"

    invoke-direct {v0, p0, v3, v2}, Lio/flutter/plugin/common/BasicMessageChannel;-><init>(Lio/flutter/plugin/common/BinaryMessenger;Ljava/lang/String;Lio/flutter/plugin/common/MessageCodec;)V

    .line 2505
    .restart local v0    # "channel":Lio/flutter/plugin/common/BasicMessageChannel;, "Lio/flutter/plugin/common/BasicMessageChannel<Ljava/lang/Object;>;"
    if-eqz p1, :cond_1

    .line 2506
    new-instance v2, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ImageCaptureHostApi$$ExternalSyntheticLambda1;

    invoke-direct {v2, p1}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ImageCaptureHostApi$$ExternalSyntheticLambda1;-><init>(Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ImageCaptureHostApi;)V

    invoke-virtual {v0, v2}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    goto :goto_1

    .line 2524
    :cond_1
    invoke-virtual {v0, v1}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    .line 2528
    .end local v0    # "channel":Lio/flutter/plugin/common/BasicMessageChannel;, "Lio/flutter/plugin/common/BasicMessageChannel<Ljava/lang/Object;>;"
    :goto_1
    new-instance v0, Lio/flutter/plugin/common/BasicMessageChannel;

    .line 2530
    invoke-static {}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ImageCaptureHostApi;->getCodec()Lio/flutter/plugin/common/MessageCodec;

    move-result-object v2

    const-string v3, "dev.flutter.pigeon.ImageCaptureHostApi.takePicture"

    invoke-direct {v0, p0, v3, v2}, Lio/flutter/plugin/common/BasicMessageChannel;-><init>(Lio/flutter/plugin/common/BinaryMessenger;Ljava/lang/String;Lio/flutter/plugin/common/MessageCodec;)V

    .line 2531
    .restart local v0    # "channel":Lio/flutter/plugin/common/BasicMessageChannel;, "Lio/flutter/plugin/common/BasicMessageChannel<Ljava/lang/Object;>;"
    if-eqz p1, :cond_2

    .line 2532
    new-instance v2, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ImageCaptureHostApi$$ExternalSyntheticLambda2;

    invoke-direct {v2, p1}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ImageCaptureHostApi$$ExternalSyntheticLambda2;-><init>(Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ImageCaptureHostApi;)V

    invoke-virtual {v0, v2}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    goto :goto_2

    .line 2554
    :cond_2
    invoke-virtual {v0, v1}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    .line 2558
    .end local v0    # "channel":Lio/flutter/plugin/common/BasicMessageChannel;, "Lio/flutter/plugin/common/BasicMessageChannel<Ljava/lang/Object;>;"
    :goto_2
    new-instance v0, Lio/flutter/plugin/common/BasicMessageChannel;

    .line 2562
    invoke-static {}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ImageCaptureHostApi;->getCodec()Lio/flutter/plugin/common/MessageCodec;

    move-result-object v2

    const-string v3, "dev.flutter.pigeon.ImageCaptureHostApi.setTargetRotation"

    invoke-direct {v0, p0, v3, v2}, Lio/flutter/plugin/common/BasicMessageChannel;-><init>(Lio/flutter/plugin/common/BinaryMessenger;Ljava/lang/String;Lio/flutter/plugin/common/MessageCodec;)V

    .line 2563
    .restart local v0    # "channel":Lio/flutter/plugin/common/BasicMessageChannel;, "Lio/flutter/plugin/common/BasicMessageChannel<Ljava/lang/Object;>;"
    if-eqz p1, :cond_3

    .line 2564
    new-instance v1, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ImageCaptureHostApi$$ExternalSyntheticLambda3;

    invoke-direct {v1, p1}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ImageCaptureHostApi$$ExternalSyntheticLambda3;-><init>(Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ImageCaptureHostApi;)V

    invoke-virtual {v0, v1}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    goto :goto_3

    .line 2582
    :cond_3
    invoke-virtual {v0, v1}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    .line 2585
    .end local v0    # "channel":Lio/flutter/plugin/common/BasicMessageChannel;, "Lio/flutter/plugin/common/BasicMessageChannel<Ljava/lang/Object;>;"
    :goto_3
    return-void
.end method


# virtual methods
.method public abstract create(Ljava/lang/Long;Ljava/lang/Long;Ljava/lang/Long;Ljava/lang/Long;)V
.end method

.method public abstract setFlashMode(Ljava/lang/Long;Ljava/lang/Long;)V
.end method

.method public abstract setTargetRotation(Ljava/lang/Long;Ljava/lang/Long;)V
.end method

.method public abstract takePicture(Ljava/lang/Long;Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$Result;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Long;",
            "Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$Result<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation
.end method
