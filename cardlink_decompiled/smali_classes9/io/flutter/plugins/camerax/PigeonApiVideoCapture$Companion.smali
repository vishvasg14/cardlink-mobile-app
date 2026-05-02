.class public final Lio/flutter/plugins/camerax/PigeonApiVideoCapture$Companion;
.super Ljava/lang/Object;
.source "CameraXLibrary.g.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/flutter/plugins/camerax/PigeonApiVideoCapture;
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
        "Lio/flutter/plugins/camerax/PigeonApiVideoCapture$Companion;",
        "",
        "<init>",
        "()V",
        "setUpMessageHandlers",
        "",
        "binaryMessenger",
        "Lio/flutter/plugin/common/BinaryMessenger;",
        "api",
        "Lio/flutter/plugins/camerax/PigeonApiVideoCapture;",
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
.method public static synthetic $r8$lambda$8_8l6rbiDFFSEoyX068uR5LOpZo(Lio/flutter/plugins/camerax/PigeonApiVideoCapture;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lio/flutter/plugins/camerax/PigeonApiVideoCapture$Companion;->setUpMessageHandlers$lambda$2$0(Lio/flutter/plugins/camerax/PigeonApiVideoCapture;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V

    return-void
.end method

.method public static synthetic $r8$lambda$BR8XzxyF9dGpma6ydyQaPmtia5Q(Lio/flutter/plugins/camerax/PigeonApiVideoCapture;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lio/flutter/plugins/camerax/PigeonApiVideoCapture$Companion;->setUpMessageHandlers$lambda$0$0(Lio/flutter/plugins/camerax/PigeonApiVideoCapture;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V

    return-void
.end method

.method public static synthetic $r8$lambda$wVnnmBBDvsJq6TaFvTUsjD4ByBs(Lio/flutter/plugins/camerax/PigeonApiVideoCapture;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lio/flutter/plugins/camerax/PigeonApiVideoCapture$Companion;->setUpMessageHandlers$lambda$1$0(Lio/flutter/plugins/camerax/PigeonApiVideoCapture;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 3484
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0}, Lio/flutter/plugins/camerax/PigeonApiVideoCapture$Companion;-><init>()V

    return-void
.end method

.method private static final setUpMessageHandlers$lambda$0$0(Lio/flutter/plugins/camerax/PigeonApiVideoCapture;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V
    .locals 7
    .param p0, "$api"    # Lio/flutter/plugins/camerax/PigeonApiVideoCapture;
    .param p1, "message"    # Ljava/lang/Object;
    .param p2, "reply"    # Lio/flutter/plugin/common/BasicMessageChannel$Reply;

    const-string v0, "reply"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 3496
    const-string v0, "null cannot be cast to non-null type kotlin.collections.List<kotlin.Any?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v0, p1

    check-cast v0, Ljava/util/List;

    .line 3497
    .local v0, "args":Ljava/util/List;
    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type kotlin.Long"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    .line 3498
    .local v1, "pigeon_identifierArg":J
    const/4 v3, 0x1

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    const-string v4, "null cannot be cast to non-null type androidx.camera.video.VideoOutput"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Landroidx/camera/video/VideoOutput;

    .line 3499
    .local v3, "videoOutputArg":Landroidx/camera/video/VideoOutput;
    const/4 v4, 0x2

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/util/Range;

    .line 3501
    .local v4, "targetFpsRangeArg":Landroid/util/Range;
    nop

    .line 3502
    :try_start_0
    invoke-virtual {p0}, Lio/flutter/plugins/camerax/PigeonApiVideoCapture;->getPigeonRegistrar()Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;

    move-result-object v5

    invoke-virtual {v5}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;->getInstanceManager()Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;

    move-result-object v5

    .line 3503
    invoke-virtual {p0, v3, v4}, Lio/flutter/plugins/camerax/PigeonApiVideoCapture;->withOutput(Landroidx/camera/video/VideoOutput;Landroid/util/Range;)Landroidx/camera/video/VideoCapture;

    move-result-object v6

    .line 3502
    invoke-virtual {v5, v6, v1, v2}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;->addDartCreatedInstance(Ljava/lang/Object;J)V

    .line 3504
    const/4 v5, 0x0

    invoke-static {v5}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 3505
    :catchall_0
    move-exception v5

    .line 3506
    .local v5, "exception":Ljava/lang/Throwable;
    sget-object v6, Lio/flutter/plugins/camerax/CameraXLibraryPigeonUtils;->INSTANCE:Lio/flutter/plugins/camerax/CameraXLibraryPigeonUtils;

    invoke-virtual {v6, v5}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonUtils;->wrapError(Ljava/lang/Throwable;)Ljava/util/List;

    move-result-object v6

    move-object v5, v6

    .line 3501
    .end local v5    # "exception":Ljava/lang/Throwable;
    :goto_0
    nop

    .line 3500
    nop

    .line 3508
    .local v5, "wrapped":Ljava/util/List;
    invoke-interface {p2, v5}, Lio/flutter/plugin/common/BasicMessageChannel$Reply;->reply(Ljava/lang/Object;)V

    .line 3509
    return-void
.end method

.method private static final setUpMessageHandlers$lambda$1$0(Lio/flutter/plugins/camerax/PigeonApiVideoCapture;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V
    .locals 4
    .param p0, "$api"    # Lio/flutter/plugins/camerax/PigeonApiVideoCapture;
    .param p1, "message"    # Ljava/lang/Object;
    .param p2, "reply"    # Lio/flutter/plugin/common/BasicMessageChannel$Reply;

    const-string v0, "reply"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 3522
    const-string v0, "null cannot be cast to non-null type kotlin.collections.List<kotlin.Any?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v0, p1

    check-cast v0, Ljava/util/List;

    .line 3523
    .local v0, "args":Ljava/util/List;
    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type androidx.camera.video.VideoCapture<*>"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Landroidx/camera/video/VideoCapture;

    .line 3525
    .local v1, "pigeon_instanceArg":Landroidx/camera/video/VideoCapture;
    nop

    .line 3526
    :try_start_0
    invoke-virtual {p0, v1}, Lio/flutter/plugins/camerax/PigeonApiVideoCapture;->getOutput(Landroidx/camera/video/VideoCapture;)Landroidx/camera/video/VideoOutput;

    move-result-object v2

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 3527
    :catchall_0
    move-exception v2

    .line 3528
    .local v2, "exception":Ljava/lang/Throwable;
    sget-object v3, Lio/flutter/plugins/camerax/CameraXLibraryPigeonUtils;->INSTANCE:Lio/flutter/plugins/camerax/CameraXLibraryPigeonUtils;

    invoke-virtual {v3, v2}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonUtils;->wrapError(Ljava/lang/Throwable;)Ljava/util/List;

    move-result-object v3

    move-object v2, v3

    .line 3525
    .end local v2    # "exception":Ljava/lang/Throwable;
    :goto_0
    nop

    .line 3524
    nop

    .line 3530
    .local v2, "wrapped":Ljava/util/List;
    invoke-interface {p2, v2}, Lio/flutter/plugin/common/BasicMessageChannel$Reply;->reply(Ljava/lang/Object;)V

    .line 3531
    return-void
.end method

.method private static final setUpMessageHandlers$lambda$2$0(Lio/flutter/plugins/camerax/PigeonApiVideoCapture;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V
    .locals 6
    .param p0, "$api"    # Lio/flutter/plugins/camerax/PigeonApiVideoCapture;
    .param p1, "message"    # Ljava/lang/Object;
    .param p2, "reply"    # Lio/flutter/plugin/common/BasicMessageChannel$Reply;

    const-string v0, "reply"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 3544
    const-string v0, "null cannot be cast to non-null type kotlin.collections.List<kotlin.Any?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v0, p1

    check-cast v0, Ljava/util/List;

    .line 3545
    .local v0, "args":Ljava/util/List;
    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type androidx.camera.video.VideoCapture<*>"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Landroidx/camera/video/VideoCapture;

    .line 3546
    .local v1, "pigeon_instanceArg":Landroidx/camera/video/VideoCapture;
    const/4 v2, 0x1

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    const-string v3, "null cannot be cast to non-null type kotlin.Long"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    .line 3548
    .local v2, "rotationArg":J
    nop

    .line 3549
    :try_start_0
    invoke-virtual {p0, v1, v2, v3}, Lio/flutter/plugins/camerax/PigeonApiVideoCapture;->setTargetRotation(Landroidx/camera/video/VideoCapture;J)V

    .line 3550
    const/4 v4, 0x0

    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 3551
    :catchall_0
    move-exception v4

    .line 3552
    .local v4, "exception":Ljava/lang/Throwable;
    sget-object v5, Lio/flutter/plugins/camerax/CameraXLibraryPigeonUtils;->INSTANCE:Lio/flutter/plugins/camerax/CameraXLibraryPigeonUtils;

    invoke-virtual {v5, v4}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonUtils;->wrapError(Ljava/lang/Throwable;)Ljava/util/List;

    move-result-object v5

    move-object v4, v5

    .line 3548
    .end local v4    # "exception":Ljava/lang/Throwable;
    :goto_0
    nop

    .line 3547
    nop

    .line 3554
    .local v4, "wrapped":Ljava/util/List;
    invoke-interface {p2, v4}, Lio/flutter/plugin/common/BasicMessageChannel$Reply;->reply(Ljava/lang/Object;)V

    .line 3555
    return-void
.end method


# virtual methods
.method public final setUpMessageHandlers(Lio/flutter/plugin/common/BinaryMessenger;Lio/flutter/plugins/camerax/PigeonApiVideoCapture;)V
    .locals 6
    .param p1, "binaryMessenger"    # Lio/flutter/plugin/common/BinaryMessenger;
    .param p2, "api"    # Lio/flutter/plugins/camerax/PigeonApiVideoCapture;

    const-string v0, "binaryMessenger"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 3487
    if-eqz p2, :cond_0

    invoke-virtual {p2}, Lio/flutter/plugins/camerax/PigeonApiVideoCapture;->getPigeonRegistrar()Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;->getCodec()Lio/flutter/plugin/common/MessageCodec;

    move-result-object v0

    if-nez v0, :cond_1

    :cond_0
    new-instance v0, Lio/flutter/plugins/camerax/CameraXLibraryPigeonCodec;

    invoke-direct {v0}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonCodec;-><init>()V

    check-cast v0, Lio/flutter/plugin/common/MessageCodec;

    .line 3488
    .local v0, "codec":Lio/flutter/plugin/common/MessageCodec;
    :cond_1
    move-object v1, p0

    check-cast v1, Lio/flutter/plugins/camerax/PigeonApiVideoCapture$Companion;

    .local v1, "$this$setUpMessageHandlers_u24lambda_u240":Lio/flutter/plugins/camerax/PigeonApiVideoCapture$Companion;
    const/4 v2, 0x0

    .line 3490
    .local v2, "$i$a$-run-PigeonApiVideoCapture$Companion$setUpMessageHandlers$1":I
    new-instance v3, Lio/flutter/plugin/common/BasicMessageChannel;

    .line 3491
    nop

    .line 3492
    nop

    .line 3493
    nop

    .line 3490
    const-string v4, "dev.flutter.pigeon.camera_android_camerax.VideoCapture.withOutput"

    invoke-direct {v3, p1, v4, v0}, Lio/flutter/plugin/common/BasicMessageChannel;-><init>(Lio/flutter/plugin/common/BinaryMessenger;Ljava/lang/String;Lio/flutter/plugin/common/MessageCodec;)V

    .line 3489
    nop

    .line 3494
    .local v3, "channel":Lio/flutter/plugin/common/BasicMessageChannel;
    const/4 v4, 0x0

    if-eqz p2, :cond_2

    .line 3495
    new-instance v5, Lio/flutter/plugins/camerax/PigeonApiVideoCapture$Companion$$ExternalSyntheticLambda0;

    invoke-direct {v5, p2}, Lio/flutter/plugins/camerax/PigeonApiVideoCapture$Companion$$ExternalSyntheticLambda0;-><init>(Lio/flutter/plugins/camerax/PigeonApiVideoCapture;)V

    invoke-virtual {v3, v5}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    goto :goto_0

    .line 3511
    :cond_2
    invoke-virtual {v3, v4}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    .line 3513
    :goto_0
    nop

    .line 3488
    .end local v1    # "$this$setUpMessageHandlers_u24lambda_u240":Lio/flutter/plugins/camerax/PigeonApiVideoCapture$Companion;
    .end local v2    # "$i$a$-run-PigeonApiVideoCapture$Companion$setUpMessageHandlers$1":I
    .end local v3    # "channel":Lio/flutter/plugin/common/BasicMessageChannel;
    nop

    .line 3514
    move-object v1, p0

    check-cast v1, Lio/flutter/plugins/camerax/PigeonApiVideoCapture$Companion;

    .local v1, "$this$setUpMessageHandlers_u24lambda_u241":Lio/flutter/plugins/camerax/PigeonApiVideoCapture$Companion;
    const/4 v2, 0x0

    .line 3516
    .local v2, "$i$a$-run-PigeonApiVideoCapture$Companion$setUpMessageHandlers$2":I
    new-instance v3, Lio/flutter/plugin/common/BasicMessageChannel;

    .line 3517
    nop

    .line 3518
    nop

    .line 3519
    nop

    .line 3516
    const-string v5, "dev.flutter.pigeon.camera_android_camerax.VideoCapture.getOutput"

    invoke-direct {v3, p1, v5, v0}, Lio/flutter/plugin/common/BasicMessageChannel;-><init>(Lio/flutter/plugin/common/BinaryMessenger;Ljava/lang/String;Lio/flutter/plugin/common/MessageCodec;)V

    .line 3515
    nop

    .line 3520
    .restart local v3    # "channel":Lio/flutter/plugin/common/BasicMessageChannel;
    if-eqz p2, :cond_3

    .line 3521
    new-instance v5, Lio/flutter/plugins/camerax/PigeonApiVideoCapture$Companion$$ExternalSyntheticLambda1;

    invoke-direct {v5, p2}, Lio/flutter/plugins/camerax/PigeonApiVideoCapture$Companion$$ExternalSyntheticLambda1;-><init>(Lio/flutter/plugins/camerax/PigeonApiVideoCapture;)V

    invoke-virtual {v3, v5}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    goto :goto_1

    .line 3533
    :cond_3
    invoke-virtual {v3, v4}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    .line 3535
    :goto_1
    nop

    .line 3514
    .end local v1    # "$this$setUpMessageHandlers_u24lambda_u241":Lio/flutter/plugins/camerax/PigeonApiVideoCapture$Companion;
    .end local v2    # "$i$a$-run-PigeonApiVideoCapture$Companion$setUpMessageHandlers$2":I
    .end local v3    # "channel":Lio/flutter/plugin/common/BasicMessageChannel;
    nop

    .line 3536
    move-object v1, p0

    check-cast v1, Lio/flutter/plugins/camerax/PigeonApiVideoCapture$Companion;

    .local v1, "$this$setUpMessageHandlers_u24lambda_u242":Lio/flutter/plugins/camerax/PigeonApiVideoCapture$Companion;
    const/4 v2, 0x0

    .line 3538
    .local v2, "$i$a$-run-PigeonApiVideoCapture$Companion$setUpMessageHandlers$3":I
    new-instance v3, Lio/flutter/plugin/common/BasicMessageChannel;

    .line 3539
    nop

    .line 3540
    nop

    .line 3541
    nop

    .line 3538
    const-string v5, "dev.flutter.pigeon.camera_android_camerax.VideoCapture.setTargetRotation"

    invoke-direct {v3, p1, v5, v0}, Lio/flutter/plugin/common/BasicMessageChannel;-><init>(Lio/flutter/plugin/common/BinaryMessenger;Ljava/lang/String;Lio/flutter/plugin/common/MessageCodec;)V

    .line 3537
    nop

    .line 3542
    .restart local v3    # "channel":Lio/flutter/plugin/common/BasicMessageChannel;
    if-eqz p2, :cond_4

    .line 3543
    new-instance v4, Lio/flutter/plugins/camerax/PigeonApiVideoCapture$Companion$$ExternalSyntheticLambda2;

    invoke-direct {v4, p2}, Lio/flutter/plugins/camerax/PigeonApiVideoCapture$Companion$$ExternalSyntheticLambda2;-><init>(Lio/flutter/plugins/camerax/PigeonApiVideoCapture;)V

    invoke-virtual {v3, v4}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    goto :goto_2

    .line 3557
    :cond_4
    invoke-virtual {v3, v4}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    .line 3559
    :goto_2
    nop

    .line 3536
    .end local v1    # "$this$setUpMessageHandlers_u24lambda_u242":Lio/flutter/plugins/camerax/PigeonApiVideoCapture$Companion;
    .end local v2    # "$i$a$-run-PigeonApiVideoCapture$Companion$setUpMessageHandlers$3":I
    .end local v3    # "channel":Lio/flutter/plugin/common/BasicMessageChannel;
    nop

    .line 3560
    return-void
.end method
