.class public final Lio/flutter/plugins/camerax/PigeonApiResolutionStrategy$Companion;
.super Ljava/lang/Object;
.source "CameraXLibrary.g.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/flutter/plugins/camerax/PigeonApiResolutionStrategy;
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
        "Lio/flutter/plugins/camerax/PigeonApiResolutionStrategy$Companion;",
        "",
        "<init>",
        "()V",
        "setUpMessageHandlers",
        "",
        "binaryMessenger",
        "Lio/flutter/plugin/common/BinaryMessenger;",
        "api",
        "Lio/flutter/plugins/camerax/PigeonApiResolutionStrategy;",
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
.method public static synthetic $r8$lambda$MTHl7gBFvQeEgyBThCMdZkw_yrg(Lio/flutter/plugins/camerax/PigeonApiResolutionStrategy;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lio/flutter/plugins/camerax/PigeonApiResolutionStrategy$Companion;->setUpMessageHandlers$lambda$0$0(Lio/flutter/plugins/camerax/PigeonApiResolutionStrategy;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V

    return-void
.end method

.method public static synthetic $r8$lambda$MjhZ84YimCblfLd-NGwCTU880nI(Lio/flutter/plugins/camerax/PigeonApiResolutionStrategy;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lio/flutter/plugins/camerax/PigeonApiResolutionStrategy$Companion;->setUpMessageHandlers$lambda$2$0(Lio/flutter/plugins/camerax/PigeonApiResolutionStrategy;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V

    return-void
.end method

.method public static synthetic $r8$lambda$VbWjHlRPPLes-8ngRiwp1sbnNjo(Lio/flutter/plugins/camerax/PigeonApiResolutionStrategy;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lio/flutter/plugins/camerax/PigeonApiResolutionStrategy$Companion;->setUpMessageHandlers$lambda$3$0(Lio/flutter/plugins/camerax/PigeonApiResolutionStrategy;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V

    return-void
.end method

.method public static synthetic $r8$lambda$ap1EzvFAQJcdVURGElEjGHIXWfk(Lio/flutter/plugins/camerax/PigeonApiResolutionStrategy;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lio/flutter/plugins/camerax/PigeonApiResolutionStrategy$Companion;->setUpMessageHandlers$lambda$1$0(Lio/flutter/plugins/camerax/PigeonApiResolutionStrategy;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 4456
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0}, Lio/flutter/plugins/camerax/PigeonApiResolutionStrategy$Companion;-><init>()V

    return-void
.end method

.method private static final setUpMessageHandlers$lambda$0$0(Lio/flutter/plugins/camerax/PigeonApiResolutionStrategy;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V
    .locals 7
    .param p0, "$api"    # Lio/flutter/plugins/camerax/PigeonApiResolutionStrategy;
    .param p1, "message"    # Ljava/lang/Object;
    .param p2, "reply"    # Lio/flutter/plugin/common/BasicMessageChannel$Reply;

    const-string v0, "reply"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4468
    const-string v0, "null cannot be cast to non-null type kotlin.collections.List<kotlin.Any?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v0, p1

    check-cast v0, Ljava/util/List;

    .line 4469
    .local v0, "args":Ljava/util/List;
    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type kotlin.Long"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    .line 4470
    .local v1, "pigeon_identifierArg":J
    const/4 v3, 0x1

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    const-string v4, "null cannot be cast to non-null type android.util.Size"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Landroid/util/Size;

    .line 4471
    .local v3, "boundSizeArg":Landroid/util/Size;
    const/4 v4, 0x2

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    const-string v5, "null cannot be cast to non-null type io.flutter.plugins.camerax.ResolutionStrategyFallbackRule"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v4, Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;

    .line 4473
    .local v4, "fallbackRuleArg":Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;
    nop

    .line 4474
    :try_start_0
    invoke-virtual {p0}, Lio/flutter/plugins/camerax/PigeonApiResolutionStrategy;->getPigeonRegistrar()Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;

    move-result-object v5

    invoke-virtual {v5}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;->getInstanceManager()Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;

    move-result-object v5

    .line 4475
    invoke-virtual {p0, v3, v4}, Lio/flutter/plugins/camerax/PigeonApiResolutionStrategy;->pigeon_defaultConstructor(Landroid/util/Size;Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;)Landroidx/camera/core/resolutionselector/ResolutionStrategy;

    move-result-object v6

    .line 4476
    nop

    .line 4474
    invoke-virtual {v5, v6, v1, v2}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;->addDartCreatedInstance(Ljava/lang/Object;J)V

    .line 4477
    const/4 v5, 0x0

    invoke-static {v5}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 4478
    :catchall_0
    move-exception v5

    .line 4479
    .local v5, "exception":Ljava/lang/Throwable;
    sget-object v6, Lio/flutter/plugins/camerax/CameraXLibraryPigeonUtils;->INSTANCE:Lio/flutter/plugins/camerax/CameraXLibraryPigeonUtils;

    invoke-virtual {v6, v5}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonUtils;->wrapError(Ljava/lang/Throwable;)Ljava/util/List;

    move-result-object v6

    move-object v5, v6

    .line 4473
    .end local v5    # "exception":Ljava/lang/Throwable;
    :goto_0
    nop

    .line 4472
    nop

    .line 4481
    .local v5, "wrapped":Ljava/util/List;
    invoke-interface {p2, v5}, Lio/flutter/plugin/common/BasicMessageChannel$Reply;->reply(Ljava/lang/Object;)V

    .line 4482
    return-void
.end method

.method private static final setUpMessageHandlers$lambda$1$0(Lio/flutter/plugins/camerax/PigeonApiResolutionStrategy;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V
    .locals 5
    .param p0, "$api"    # Lio/flutter/plugins/camerax/PigeonApiResolutionStrategy;
    .param p1, "message"    # Ljava/lang/Object;
    .param p2, "reply"    # Lio/flutter/plugin/common/BasicMessageChannel$Reply;

    const-string v0, "reply"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4495
    const-string v0, "null cannot be cast to non-null type kotlin.collections.List<kotlin.Any?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v0, p1

    check-cast v0, Ljava/util/List;

    .line 4496
    .local v0, "args":Ljava/util/List;
    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type kotlin.Long"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    .line 4498
    .local v1, "pigeon_identifierArg":J
    nop

    .line 4499
    :try_start_0
    invoke-virtual {p0}, Lio/flutter/plugins/camerax/PigeonApiResolutionStrategy;->getPigeonRegistrar()Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;

    move-result-object v3

    invoke-virtual {v3}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;->getInstanceManager()Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;

    move-result-object v3

    .line 4500
    invoke-virtual {p0}, Lio/flutter/plugins/camerax/PigeonApiResolutionStrategy;->highestAvailableStrategy()Landroidx/camera/core/resolutionselector/ResolutionStrategy;

    move-result-object v4

    .line 4499
    invoke-virtual {v3, v4, v1, v2}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;->addDartCreatedInstance(Ljava/lang/Object;J)V

    .line 4501
    const/4 v3, 0x0

    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 4502
    :catchall_0
    move-exception v3

    .line 4503
    .local v3, "exception":Ljava/lang/Throwable;
    sget-object v4, Lio/flutter/plugins/camerax/CameraXLibraryPigeonUtils;->INSTANCE:Lio/flutter/plugins/camerax/CameraXLibraryPigeonUtils;

    invoke-virtual {v4, v3}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonUtils;->wrapError(Ljava/lang/Throwable;)Ljava/util/List;

    move-result-object v4

    move-object v3, v4

    .line 4498
    .end local v3    # "exception":Ljava/lang/Throwable;
    :goto_0
    nop

    .line 4497
    nop

    .line 4505
    .local v3, "wrapped":Ljava/util/List;
    invoke-interface {p2, v3}, Lio/flutter/plugin/common/BasicMessageChannel$Reply;->reply(Ljava/lang/Object;)V

    .line 4506
    return-void
.end method

.method private static final setUpMessageHandlers$lambda$2$0(Lio/flutter/plugins/camerax/PigeonApiResolutionStrategy;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V
    .locals 4
    .param p0, "$api"    # Lio/flutter/plugins/camerax/PigeonApiResolutionStrategy;
    .param p1, "message"    # Ljava/lang/Object;
    .param p2, "reply"    # Lio/flutter/plugin/common/BasicMessageChannel$Reply;

    const-string v0, "reply"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4519
    const-string v0, "null cannot be cast to non-null type kotlin.collections.List<kotlin.Any?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v0, p1

    check-cast v0, Ljava/util/List;

    .line 4521
    .local v0, "args":Ljava/util/List;
    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type androidx.camera.core.resolutionselector.ResolutionStrategy"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Landroidx/camera/core/resolutionselector/ResolutionStrategy;

    .line 4520
    nop

    .line 4523
    .local v1, "pigeon_instanceArg":Landroidx/camera/core/resolutionselector/ResolutionStrategy;
    nop

    .line 4524
    :try_start_0
    invoke-virtual {p0, v1}, Lio/flutter/plugins/camerax/PigeonApiResolutionStrategy;->getBoundSize(Landroidx/camera/core/resolutionselector/ResolutionStrategy;)Landroid/util/Size;

    move-result-object v2

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 4525
    :catchall_0
    move-exception v2

    .line 4526
    .local v2, "exception":Ljava/lang/Throwable;
    sget-object v3, Lio/flutter/plugins/camerax/CameraXLibraryPigeonUtils;->INSTANCE:Lio/flutter/plugins/camerax/CameraXLibraryPigeonUtils;

    invoke-virtual {v3, v2}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonUtils;->wrapError(Ljava/lang/Throwable;)Ljava/util/List;

    move-result-object v3

    move-object v2, v3

    .line 4523
    .end local v2    # "exception":Ljava/lang/Throwable;
    :goto_0
    nop

    .line 4522
    nop

    .line 4528
    .local v2, "wrapped":Ljava/util/List;
    invoke-interface {p2, v2}, Lio/flutter/plugin/common/BasicMessageChannel$Reply;->reply(Ljava/lang/Object;)V

    .line 4529
    return-void
.end method

.method private static final setUpMessageHandlers$lambda$3$0(Lio/flutter/plugins/camerax/PigeonApiResolutionStrategy;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V
    .locals 4
    .param p0, "$api"    # Lio/flutter/plugins/camerax/PigeonApiResolutionStrategy;
    .param p1, "message"    # Ljava/lang/Object;
    .param p2, "reply"    # Lio/flutter/plugin/common/BasicMessageChannel$Reply;

    const-string v0, "reply"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4542
    const-string v0, "null cannot be cast to non-null type kotlin.collections.List<kotlin.Any?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v0, p1

    check-cast v0, Ljava/util/List;

    .line 4544
    .local v0, "args":Ljava/util/List;
    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type androidx.camera.core.resolutionselector.ResolutionStrategy"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Landroidx/camera/core/resolutionselector/ResolutionStrategy;

    .line 4543
    nop

    .line 4546
    .local v1, "pigeon_instanceArg":Landroidx/camera/core/resolutionselector/ResolutionStrategy;
    nop

    .line 4547
    :try_start_0
    invoke-virtual {p0, v1}, Lio/flutter/plugins/camerax/PigeonApiResolutionStrategy;->getFallbackRule(Landroidx/camera/core/resolutionselector/ResolutionStrategy;)Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;

    move-result-object v2

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 4548
    :catchall_0
    move-exception v2

    .line 4549
    .local v2, "exception":Ljava/lang/Throwable;
    sget-object v3, Lio/flutter/plugins/camerax/CameraXLibraryPigeonUtils;->INSTANCE:Lio/flutter/plugins/camerax/CameraXLibraryPigeonUtils;

    invoke-virtual {v3, v2}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonUtils;->wrapError(Ljava/lang/Throwable;)Ljava/util/List;

    move-result-object v3

    move-object v2, v3

    .line 4546
    .end local v2    # "exception":Ljava/lang/Throwable;
    :goto_0
    nop

    .line 4545
    nop

    .line 4551
    .local v2, "wrapped":Ljava/util/List;
    invoke-interface {p2, v2}, Lio/flutter/plugin/common/BasicMessageChannel$Reply;->reply(Ljava/lang/Object;)V

    .line 4552
    return-void
.end method


# virtual methods
.method public final setUpMessageHandlers(Lio/flutter/plugin/common/BinaryMessenger;Lio/flutter/plugins/camerax/PigeonApiResolutionStrategy;)V
    .locals 6
    .param p1, "binaryMessenger"    # Lio/flutter/plugin/common/BinaryMessenger;
    .param p2, "api"    # Lio/flutter/plugins/camerax/PigeonApiResolutionStrategy;

    const-string v0, "binaryMessenger"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4459
    if-eqz p2, :cond_0

    invoke-virtual {p2}, Lio/flutter/plugins/camerax/PigeonApiResolutionStrategy;->getPigeonRegistrar()Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;->getCodec()Lio/flutter/plugin/common/MessageCodec;

    move-result-object v0

    if-nez v0, :cond_1

    :cond_0
    new-instance v0, Lio/flutter/plugins/camerax/CameraXLibraryPigeonCodec;

    invoke-direct {v0}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonCodec;-><init>()V

    check-cast v0, Lio/flutter/plugin/common/MessageCodec;

    .line 4460
    .local v0, "codec":Lio/flutter/plugin/common/MessageCodec;
    :cond_1
    move-object v1, p0

    check-cast v1, Lio/flutter/plugins/camerax/PigeonApiResolutionStrategy$Companion;

    .local v1, "$this$setUpMessageHandlers_u24lambda_u240":Lio/flutter/plugins/camerax/PigeonApiResolutionStrategy$Companion;
    const/4 v2, 0x0

    .line 4462
    .local v2, "$i$a$-run-PigeonApiResolutionStrategy$Companion$setUpMessageHandlers$1":I
    new-instance v3, Lio/flutter/plugin/common/BasicMessageChannel;

    .line 4463
    nop

    .line 4464
    nop

    .line 4465
    nop

    .line 4462
    const-string v4, "dev.flutter.pigeon.camera_android_camerax.ResolutionStrategy.pigeon_defaultConstructor"

    invoke-direct {v3, p1, v4, v0}, Lio/flutter/plugin/common/BasicMessageChannel;-><init>(Lio/flutter/plugin/common/BinaryMessenger;Ljava/lang/String;Lio/flutter/plugin/common/MessageCodec;)V

    .line 4461
    nop

    .line 4466
    .local v3, "channel":Lio/flutter/plugin/common/BasicMessageChannel;
    const/4 v4, 0x0

    if-eqz p2, :cond_2

    .line 4467
    new-instance v5, Lio/flutter/plugins/camerax/PigeonApiResolutionStrategy$Companion$$ExternalSyntheticLambda0;

    invoke-direct {v5, p2}, Lio/flutter/plugins/camerax/PigeonApiResolutionStrategy$Companion$$ExternalSyntheticLambda0;-><init>(Lio/flutter/plugins/camerax/PigeonApiResolutionStrategy;)V

    invoke-virtual {v3, v5}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    goto :goto_0

    .line 4484
    :cond_2
    invoke-virtual {v3, v4}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    .line 4486
    :goto_0
    nop

    .line 4460
    .end local v1    # "$this$setUpMessageHandlers_u24lambda_u240":Lio/flutter/plugins/camerax/PigeonApiResolutionStrategy$Companion;
    .end local v2    # "$i$a$-run-PigeonApiResolutionStrategy$Companion$setUpMessageHandlers$1":I
    .end local v3    # "channel":Lio/flutter/plugin/common/BasicMessageChannel;
    nop

    .line 4487
    move-object v1, p0

    check-cast v1, Lio/flutter/plugins/camerax/PigeonApiResolutionStrategy$Companion;

    .local v1, "$this$setUpMessageHandlers_u24lambda_u241":Lio/flutter/plugins/camerax/PigeonApiResolutionStrategy$Companion;
    const/4 v2, 0x0

    .line 4489
    .local v2, "$i$a$-run-PigeonApiResolutionStrategy$Companion$setUpMessageHandlers$2":I
    new-instance v3, Lio/flutter/plugin/common/BasicMessageChannel;

    .line 4490
    nop

    .line 4491
    nop

    .line 4492
    nop

    .line 4489
    const-string v5, "dev.flutter.pigeon.camera_android_camerax.ResolutionStrategy.highestAvailableStrategy"

    invoke-direct {v3, p1, v5, v0}, Lio/flutter/plugin/common/BasicMessageChannel;-><init>(Lio/flutter/plugin/common/BinaryMessenger;Ljava/lang/String;Lio/flutter/plugin/common/MessageCodec;)V

    .line 4488
    nop

    .line 4493
    .restart local v3    # "channel":Lio/flutter/plugin/common/BasicMessageChannel;
    if-eqz p2, :cond_3

    .line 4494
    new-instance v5, Lio/flutter/plugins/camerax/PigeonApiResolutionStrategy$Companion$$ExternalSyntheticLambda1;

    invoke-direct {v5, p2}, Lio/flutter/plugins/camerax/PigeonApiResolutionStrategy$Companion$$ExternalSyntheticLambda1;-><init>(Lio/flutter/plugins/camerax/PigeonApiResolutionStrategy;)V

    invoke-virtual {v3, v5}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    goto :goto_1

    .line 4508
    :cond_3
    invoke-virtual {v3, v4}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    .line 4510
    :goto_1
    nop

    .line 4487
    .end local v1    # "$this$setUpMessageHandlers_u24lambda_u241":Lio/flutter/plugins/camerax/PigeonApiResolutionStrategy$Companion;
    .end local v2    # "$i$a$-run-PigeonApiResolutionStrategy$Companion$setUpMessageHandlers$2":I
    .end local v3    # "channel":Lio/flutter/plugin/common/BasicMessageChannel;
    nop

    .line 4511
    move-object v1, p0

    check-cast v1, Lio/flutter/plugins/camerax/PigeonApiResolutionStrategy$Companion;

    .local v1, "$this$setUpMessageHandlers_u24lambda_u242":Lio/flutter/plugins/camerax/PigeonApiResolutionStrategy$Companion;
    const/4 v2, 0x0

    .line 4513
    .local v2, "$i$a$-run-PigeonApiResolutionStrategy$Companion$setUpMessageHandlers$3":I
    new-instance v3, Lio/flutter/plugin/common/BasicMessageChannel;

    .line 4514
    nop

    .line 4515
    nop

    .line 4516
    nop

    .line 4513
    const-string v5, "dev.flutter.pigeon.camera_android_camerax.ResolutionStrategy.getBoundSize"

    invoke-direct {v3, p1, v5, v0}, Lio/flutter/plugin/common/BasicMessageChannel;-><init>(Lio/flutter/plugin/common/BinaryMessenger;Ljava/lang/String;Lio/flutter/plugin/common/MessageCodec;)V

    .line 4512
    nop

    .line 4517
    .restart local v3    # "channel":Lio/flutter/plugin/common/BasicMessageChannel;
    if-eqz p2, :cond_4

    .line 4518
    new-instance v5, Lio/flutter/plugins/camerax/PigeonApiResolutionStrategy$Companion$$ExternalSyntheticLambda2;

    invoke-direct {v5, p2}, Lio/flutter/plugins/camerax/PigeonApiResolutionStrategy$Companion$$ExternalSyntheticLambda2;-><init>(Lio/flutter/plugins/camerax/PigeonApiResolutionStrategy;)V

    invoke-virtual {v3, v5}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    goto :goto_2

    .line 4531
    :cond_4
    invoke-virtual {v3, v4}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    .line 4533
    :goto_2
    nop

    .line 4511
    .end local v1    # "$this$setUpMessageHandlers_u24lambda_u242":Lio/flutter/plugins/camerax/PigeonApiResolutionStrategy$Companion;
    .end local v2    # "$i$a$-run-PigeonApiResolutionStrategy$Companion$setUpMessageHandlers$3":I
    .end local v3    # "channel":Lio/flutter/plugin/common/BasicMessageChannel;
    nop

    .line 4534
    move-object v1, p0

    check-cast v1, Lio/flutter/plugins/camerax/PigeonApiResolutionStrategy$Companion;

    .local v1, "$this$setUpMessageHandlers_u24lambda_u243":Lio/flutter/plugins/camerax/PigeonApiResolutionStrategy$Companion;
    const/4 v2, 0x0

    .line 4536
    .local v2, "$i$a$-run-PigeonApiResolutionStrategy$Companion$setUpMessageHandlers$4":I
    new-instance v3, Lio/flutter/plugin/common/BasicMessageChannel;

    .line 4537
    nop

    .line 4538
    nop

    .line 4539
    nop

    .line 4536
    const-string v5, "dev.flutter.pigeon.camera_android_camerax.ResolutionStrategy.getFallbackRule"

    invoke-direct {v3, p1, v5, v0}, Lio/flutter/plugin/common/BasicMessageChannel;-><init>(Lio/flutter/plugin/common/BinaryMessenger;Ljava/lang/String;Lio/flutter/plugin/common/MessageCodec;)V

    .line 4535
    nop

    .line 4540
    .restart local v3    # "channel":Lio/flutter/plugin/common/BasicMessageChannel;
    if-eqz p2, :cond_5

    .line 4541
    new-instance v4, Lio/flutter/plugins/camerax/PigeonApiResolutionStrategy$Companion$$ExternalSyntheticLambda3;

    invoke-direct {v4, p2}, Lio/flutter/plugins/camerax/PigeonApiResolutionStrategy$Companion$$ExternalSyntheticLambda3;-><init>(Lio/flutter/plugins/camerax/PigeonApiResolutionStrategy;)V

    invoke-virtual {v3, v4}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    goto :goto_3

    .line 4554
    :cond_5
    invoke-virtual {v3, v4}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    .line 4556
    :goto_3
    nop

    .line 4534
    .end local v1    # "$this$setUpMessageHandlers_u24lambda_u243":Lio/flutter/plugins/camerax/PigeonApiResolutionStrategy$Companion;
    .end local v2    # "$i$a$-run-PigeonApiResolutionStrategy$Companion$setUpMessageHandlers$4":I
    .end local v3    # "channel":Lio/flutter/plugin/common/BasicMessageChannel;
    nop

    .line 4557
    return-void
.end method
