.class public final Lio/flutter/plugins/camerax/PigeonApiLiveData$Companion;
.super Ljava/lang/Object;
.source "CameraXLibrary.g.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/flutter/plugins/camerax/PigeonApiLiveData;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0018\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0008\u0010\u0008\u001a\u0004\u0018\u00010\t\u00a8\u0006\n"
    }
    d2 = {
        "Lio/flutter/plugins/camerax/PigeonApiLiveData$Companion;",
        "",
        "<init>",
        "()V",
        "setUpMessageHandlers",
        "",
        "binaryMessenger",
        "Lio/flutter/plugin/common/BinaryMessenger;",
        "api",
        "Lio/flutter/plugins/camerax/PigeonApiLiveData;",
        "camera_android_camerax_debug"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method public static synthetic $r8$lambda$3be_kOw3ztsQz-M0yyQXI2ijaF0(Lio/flutter/plugins/camerax/PigeonApiLiveData;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lio/flutter/plugins/camerax/PigeonApiLiveData$Companion;->setUpMessageHandlers$lambda$0$0(Lio/flutter/plugins/camerax/PigeonApiLiveData;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Lm2iA3YQnFUx3wRNdOPnNqqIEI8(Lio/flutter/plugins/camerax/PigeonApiLiveData;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lio/flutter/plugins/camerax/PigeonApiLiveData$Companion;->setUpMessageHandlers$lambda$2$0(Lio/flutter/plugins/camerax/PigeonApiLiveData;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V

    return-void
.end method

.method public static synthetic $r8$lambda$rn1H5FjaLyp6Sf50J-8OVDbwc-I(Lio/flutter/plugins/camerax/PigeonApiLiveData;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lio/flutter/plugins/camerax/PigeonApiLiveData$Companion;->setUpMessageHandlers$lambda$1$0(Lio/flutter/plugins/camerax/PigeonApiLiveData;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 5463
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0}, Lio/flutter/plugins/camerax/PigeonApiLiveData$Companion;-><init>()V

    return-void
.end method

.method private static final setUpMessageHandlers$lambda$0$0(Lio/flutter/plugins/camerax/PigeonApiLiveData;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V
    .locals 5
    .param p0, "$api"    # Lio/flutter/plugins/camerax/PigeonApiLiveData;
    .param p1, "message"    # Ljava/lang/Object;
    .param p2, "reply"    # Lio/flutter/plugin/common/BasicMessageChannel$Reply;

    const-string v0, "reply"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 5475
    const-string v0, "null cannot be cast to non-null type kotlin.collections.List<kotlin.Any?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v0, p1

    check-cast v0, Ljava/util/List;

    .line 5477
    .local v0, "args":Ljava/util/List;
    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type io.flutter.plugins.camerax.LiveDataProxyApi.LiveDataWrapper"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Lio/flutter/plugins/camerax/LiveDataProxyApi$LiveDataWrapper;

    .line 5476
    nop

    .line 5478
    .local v1, "pigeon_instanceArg":Lio/flutter/plugins/camerax/LiveDataProxyApi$LiveDataWrapper;
    const/4 v2, 0x1

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    const-string v3, "null cannot be cast to non-null type androidx.lifecycle.Observer<*>"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Landroidx/lifecycle/Observer;

    .line 5480
    .local v2, "observerArg":Landroidx/lifecycle/Observer;
    nop

    .line 5481
    :try_start_0
    invoke-virtual {p0, v1, v2}, Lio/flutter/plugins/camerax/PigeonApiLiveData;->observe(Lio/flutter/plugins/camerax/LiveDataProxyApi$LiveDataWrapper;Landroidx/lifecycle/Observer;)V

    .line 5482
    const/4 v3, 0x0

    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 5483
    :catchall_0
    move-exception v3

    .line 5484
    .local v3, "exception":Ljava/lang/Throwable;
    sget-object v4, Lio/flutter/plugins/camerax/CameraXLibraryPigeonUtils;->INSTANCE:Lio/flutter/plugins/camerax/CameraXLibraryPigeonUtils;

    invoke-virtual {v4, v3}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonUtils;->wrapError(Ljava/lang/Throwable;)Ljava/util/List;

    move-result-object v4

    move-object v3, v4

    .line 5480
    .end local v3    # "exception":Ljava/lang/Throwable;
    :goto_0
    nop

    .line 5479
    nop

    .line 5486
    .local v3, "wrapped":Ljava/util/List;
    invoke-interface {p2, v3}, Lio/flutter/plugin/common/BasicMessageChannel$Reply;->reply(Ljava/lang/Object;)V

    .line 5487
    return-void
.end method

.method private static final setUpMessageHandlers$lambda$1$0(Lio/flutter/plugins/camerax/PigeonApiLiveData;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V
    .locals 4
    .param p0, "$api"    # Lio/flutter/plugins/camerax/PigeonApiLiveData;
    .param p1, "message"    # Ljava/lang/Object;
    .param p2, "reply"    # Lio/flutter/plugin/common/BasicMessageChannel$Reply;

    const-string v0, "reply"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 5500
    const-string v0, "null cannot be cast to non-null type kotlin.collections.List<kotlin.Any?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v0, p1

    check-cast v0, Ljava/util/List;

    .line 5502
    .local v0, "args":Ljava/util/List;
    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type io.flutter.plugins.camerax.LiveDataProxyApi.LiveDataWrapper"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Lio/flutter/plugins/camerax/LiveDataProxyApi$LiveDataWrapper;

    .line 5501
    nop

    .line 5504
    .local v1, "pigeon_instanceArg":Lio/flutter/plugins/camerax/LiveDataProxyApi$LiveDataWrapper;
    nop

    .line 5505
    :try_start_0
    invoke-virtual {p0, v1}, Lio/flutter/plugins/camerax/PigeonApiLiveData;->removeObservers(Lio/flutter/plugins/camerax/LiveDataProxyApi$LiveDataWrapper;)V

    .line 5506
    const/4 v2, 0x0

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 5507
    :catchall_0
    move-exception v2

    .line 5508
    .local v2, "exception":Ljava/lang/Throwable;
    sget-object v3, Lio/flutter/plugins/camerax/CameraXLibraryPigeonUtils;->INSTANCE:Lio/flutter/plugins/camerax/CameraXLibraryPigeonUtils;

    invoke-virtual {v3, v2}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonUtils;->wrapError(Ljava/lang/Throwable;)Ljava/util/List;

    move-result-object v3

    move-object v2, v3

    .line 5504
    .end local v2    # "exception":Ljava/lang/Throwable;
    :goto_0
    nop

    .line 5503
    nop

    .line 5510
    .local v2, "wrapped":Ljava/util/List;
    invoke-interface {p2, v2}, Lio/flutter/plugin/common/BasicMessageChannel$Reply;->reply(Ljava/lang/Object;)V

    .line 5511
    return-void
.end method

.method private static final setUpMessageHandlers$lambda$2$0(Lio/flutter/plugins/camerax/PigeonApiLiveData;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V
    .locals 4
    .param p0, "$api"    # Lio/flutter/plugins/camerax/PigeonApiLiveData;
    .param p1, "message"    # Ljava/lang/Object;
    .param p2, "reply"    # Lio/flutter/plugin/common/BasicMessageChannel$Reply;

    const-string v0, "reply"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 5524
    const-string v0, "null cannot be cast to non-null type kotlin.collections.List<kotlin.Any?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v0, p1

    check-cast v0, Ljava/util/List;

    .line 5526
    .local v0, "args":Ljava/util/List;
    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type io.flutter.plugins.camerax.LiveDataProxyApi.LiveDataWrapper"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Lio/flutter/plugins/camerax/LiveDataProxyApi$LiveDataWrapper;

    .line 5525
    nop

    .line 5528
    .local v1, "pigeon_instanceArg":Lio/flutter/plugins/camerax/LiveDataProxyApi$LiveDataWrapper;
    nop

    .line 5529
    :try_start_0
    invoke-virtual {p0, v1}, Lio/flutter/plugins/camerax/PigeonApiLiveData;->getValue(Lio/flutter/plugins/camerax/LiveDataProxyApi$LiveDataWrapper;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 5530
    :catchall_0
    move-exception v2

    .line 5531
    .local v2, "exception":Ljava/lang/Throwable;
    sget-object v3, Lio/flutter/plugins/camerax/CameraXLibraryPigeonUtils;->INSTANCE:Lio/flutter/plugins/camerax/CameraXLibraryPigeonUtils;

    invoke-virtual {v3, v2}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonUtils;->wrapError(Ljava/lang/Throwable;)Ljava/util/List;

    move-result-object v3

    move-object v2, v3

    .line 5528
    .end local v2    # "exception":Ljava/lang/Throwable;
    :goto_0
    nop

    .line 5527
    nop

    .line 5533
    .local v2, "wrapped":Ljava/util/List;
    invoke-interface {p2, v2}, Lio/flutter/plugin/common/BasicMessageChannel$Reply;->reply(Ljava/lang/Object;)V

    .line 5534
    return-void
.end method


# virtual methods
.method public final setUpMessageHandlers(Lio/flutter/plugin/common/BinaryMessenger;Lio/flutter/plugins/camerax/PigeonApiLiveData;)V
    .locals 6
    .param p1, "binaryMessenger"    # Lio/flutter/plugin/common/BinaryMessenger;
    .param p2, "api"    # Lio/flutter/plugins/camerax/PigeonApiLiveData;

    const-string v0, "binaryMessenger"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 5466
    if-eqz p2, :cond_0

    invoke-virtual {p2}, Lio/flutter/plugins/camerax/PigeonApiLiveData;->getPigeonRegistrar()Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;->getCodec()Lio/flutter/plugin/common/MessageCodec;

    move-result-object v0

    if-nez v0, :cond_1

    :cond_0
    new-instance v0, Lio/flutter/plugins/camerax/CameraXLibraryPigeonCodec;

    invoke-direct {v0}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonCodec;-><init>()V

    check-cast v0, Lio/flutter/plugin/common/MessageCodec;

    .line 5467
    .local v0, "codec":Lio/flutter/plugin/common/MessageCodec;
    :cond_1
    move-object v1, p0

    check-cast v1, Lio/flutter/plugins/camerax/PigeonApiLiveData$Companion;

    .local v1, "$this$setUpMessageHandlers_u24lambda_u240":Lio/flutter/plugins/camerax/PigeonApiLiveData$Companion;
    const/4 v2, 0x0

    .line 5469
    .local v2, "$i$a$-run-PigeonApiLiveData$Companion$setUpMessageHandlers$1":I
    new-instance v3, Lio/flutter/plugin/common/BasicMessageChannel;

    .line 5470
    nop

    .line 5471
    nop

    .line 5472
    nop

    .line 5469
    const-string v4, "dev.flutter.pigeon.camera_android_camerax.LiveData.observe"

    invoke-direct {v3, p1, v4, v0}, Lio/flutter/plugin/common/BasicMessageChannel;-><init>(Lio/flutter/plugin/common/BinaryMessenger;Ljava/lang/String;Lio/flutter/plugin/common/MessageCodec;)V

    .line 5468
    nop

    .line 5473
    .local v3, "channel":Lio/flutter/plugin/common/BasicMessageChannel;
    const/4 v4, 0x0

    if-eqz p2, :cond_2

    .line 5474
    new-instance v5, Lio/flutter/plugins/camerax/PigeonApiLiveData$Companion$$ExternalSyntheticLambda0;

    invoke-direct {v5, p2}, Lio/flutter/plugins/camerax/PigeonApiLiveData$Companion$$ExternalSyntheticLambda0;-><init>(Lio/flutter/plugins/camerax/PigeonApiLiveData;)V

    invoke-virtual {v3, v5}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    goto :goto_0

    .line 5489
    :cond_2
    invoke-virtual {v3, v4}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    .line 5491
    :goto_0
    nop

    .line 5467
    .end local v1    # "$this$setUpMessageHandlers_u24lambda_u240":Lio/flutter/plugins/camerax/PigeonApiLiveData$Companion;
    .end local v2    # "$i$a$-run-PigeonApiLiveData$Companion$setUpMessageHandlers$1":I
    .end local v3    # "channel":Lio/flutter/plugin/common/BasicMessageChannel;
    nop

    .line 5492
    move-object v1, p0

    check-cast v1, Lio/flutter/plugins/camerax/PigeonApiLiveData$Companion;

    .local v1, "$this$setUpMessageHandlers_u24lambda_u241":Lio/flutter/plugins/camerax/PigeonApiLiveData$Companion;
    const/4 v2, 0x0

    .line 5494
    .local v2, "$i$a$-run-PigeonApiLiveData$Companion$setUpMessageHandlers$2":I
    new-instance v3, Lio/flutter/plugin/common/BasicMessageChannel;

    .line 5495
    nop

    .line 5496
    nop

    .line 5497
    nop

    .line 5494
    const-string v5, "dev.flutter.pigeon.camera_android_camerax.LiveData.removeObservers"

    invoke-direct {v3, p1, v5, v0}, Lio/flutter/plugin/common/BasicMessageChannel;-><init>(Lio/flutter/plugin/common/BinaryMessenger;Ljava/lang/String;Lio/flutter/plugin/common/MessageCodec;)V

    .line 5493
    nop

    .line 5498
    .restart local v3    # "channel":Lio/flutter/plugin/common/BasicMessageChannel;
    if-eqz p2, :cond_3

    .line 5499
    new-instance v5, Lio/flutter/plugins/camerax/PigeonApiLiveData$Companion$$ExternalSyntheticLambda1;

    invoke-direct {v5, p2}, Lio/flutter/plugins/camerax/PigeonApiLiveData$Companion$$ExternalSyntheticLambda1;-><init>(Lio/flutter/plugins/camerax/PigeonApiLiveData;)V

    invoke-virtual {v3, v5}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    goto :goto_1

    .line 5513
    :cond_3
    invoke-virtual {v3, v4}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    .line 5515
    :goto_1
    nop

    .line 5492
    .end local v1    # "$this$setUpMessageHandlers_u24lambda_u241":Lio/flutter/plugins/camerax/PigeonApiLiveData$Companion;
    .end local v2    # "$i$a$-run-PigeonApiLiveData$Companion$setUpMessageHandlers$2":I
    .end local v3    # "channel":Lio/flutter/plugin/common/BasicMessageChannel;
    nop

    .line 5516
    move-object v1, p0

    check-cast v1, Lio/flutter/plugins/camerax/PigeonApiLiveData$Companion;

    .local v1, "$this$setUpMessageHandlers_u24lambda_u242":Lio/flutter/plugins/camerax/PigeonApiLiveData$Companion;
    const/4 v2, 0x0

    .line 5518
    .local v2, "$i$a$-run-PigeonApiLiveData$Companion$setUpMessageHandlers$3":I
    new-instance v3, Lio/flutter/plugin/common/BasicMessageChannel;

    .line 5519
    nop

    .line 5520
    nop

    .line 5521
    nop

    .line 5518
    const-string v5, "dev.flutter.pigeon.camera_android_camerax.LiveData.getValue"

    invoke-direct {v3, p1, v5, v0}, Lio/flutter/plugin/common/BasicMessageChannel;-><init>(Lio/flutter/plugin/common/BinaryMessenger;Ljava/lang/String;Lio/flutter/plugin/common/MessageCodec;)V

    .line 5517
    nop

    .line 5522
    .restart local v3    # "channel":Lio/flutter/plugin/common/BasicMessageChannel;
    if-eqz p2, :cond_4

    .line 5523
    new-instance v4, Lio/flutter/plugins/camerax/PigeonApiLiveData$Companion$$ExternalSyntheticLambda2;

    invoke-direct {v4, p2}, Lio/flutter/plugins/camerax/PigeonApiLiveData$Companion$$ExternalSyntheticLambda2;-><init>(Lio/flutter/plugins/camerax/PigeonApiLiveData;)V

    invoke-virtual {v3, v4}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    goto :goto_2

    .line 5536
    :cond_4
    invoke-virtual {v3, v4}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    .line 5538
    :goto_2
    nop

    .line 5516
    .end local v1    # "$this$setUpMessageHandlers_u24lambda_u242":Lio/flutter/plugins/camerax/PigeonApiLiveData$Companion;
    .end local v2    # "$i$a$-run-PigeonApiLiveData$Companion$setUpMessageHandlers$3":I
    .end local v3    # "channel":Lio/flutter/plugin/common/BasicMessageChannel;
    nop

    .line 5539
    return-void
.end method
