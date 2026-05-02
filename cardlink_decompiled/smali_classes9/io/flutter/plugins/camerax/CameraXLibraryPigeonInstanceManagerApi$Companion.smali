.class public final Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManagerApi$Companion;
.super Ljava/lang/Object;
.source "CameraXLibrary.g.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManagerApi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0018\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\r2\u0008\u0010\u000e\u001a\u0004\u0018\u00010\u000fR#\u0010\u0004\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\u00010\u00058FX\u0086\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u0008\u0010\t\u001a\u0004\u0008\u0006\u0010\u0007\u00a8\u0006\u0010"
    }
    d2 = {
        "Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManagerApi$Companion;",
        "",
        "<init>",
        "()V",
        "codec",
        "Lio/flutter/plugin/common/MessageCodec;",
        "getCodec",
        "()Lio/flutter/plugin/common/MessageCodec;",
        "codec$delegate",
        "Lkotlin/Lazy;",
        "setUpMessageHandlers",
        "",
        "binaryMessenger",
        "Lio/flutter/plugin/common/BinaryMessenger;",
        "instanceManager",
        "Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;",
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
.method public static synthetic $r8$lambda$--GHtZruUDmwHgL-m7SJOCHhEDs(Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManagerApi$Companion;->setUpMessageHandlers$lambda$1$0(Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V

    return-void
.end method

.method public static synthetic $r8$lambda$UoR2OOtaIWMGj0Z30r9FBYUgwyA(Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManagerApi$Companion;->setUpMessageHandlers$lambda$0$0(Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 301
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManagerApi$Companion;-><init>()V

    return-void
.end method

.method private static final setUpMessageHandlers$lambda$0$0(Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V
    .locals 5
    .param p0, "$instanceManager"    # Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;
    .param p1, "message"    # Ljava/lang/Object;
    .param p2, "reply"    # Lio/flutter/plugin/common/BasicMessageChannel$Reply;

    const-string v0, "reply"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 321
    const-string v0, "null cannot be cast to non-null type kotlin.collections.List<kotlin.Any?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v0, p1

    check-cast v0, Ljava/util/List;

    .line 322
    .local v0, "args":Ljava/util/List;
    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type kotlin.Long"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    .line 324
    .local v1, "identifierArg":J
    nop

    .line 325
    :try_start_0
    invoke-virtual {p0, v1, v2}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;->remove(J)Ljava/lang/Object;

    .line 326
    const/4 v3, 0x0

    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 327
    :catchall_0
    move-exception v3

    .line 328
    .local v3, "exception":Ljava/lang/Throwable;
    sget-object v4, Lio/flutter/plugins/camerax/CameraXLibraryPigeonUtils;->INSTANCE:Lio/flutter/plugins/camerax/CameraXLibraryPigeonUtils;

    invoke-virtual {v4, v3}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonUtils;->wrapError(Ljava/lang/Throwable;)Ljava/util/List;

    move-result-object v4

    move-object v3, v4

    .line 324
    .end local v3    # "exception":Ljava/lang/Throwable;
    :goto_0
    nop

    .line 323
    nop

    .line 330
    .local v3, "wrapped":Ljava/util/List;
    invoke-interface {p2, v3}, Lio/flutter/plugin/common/BasicMessageChannel$Reply;->reply(Ljava/lang/Object;)V

    .line 331
    return-void
.end method

.method private static final setUpMessageHandlers$lambda$1$0(Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V
    .locals 1
    .param p0, "$instanceManager"    # Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;
    .param p2, "reply"    # Lio/flutter/plugin/common/BasicMessageChannel$Reply;

    const-string p1, "reply"

    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 345
    nop

    .line 346
    :try_start_0
    invoke-virtual {p0}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;->clear()V

    .line 347
    const/4 p1, 0x0

    invoke-static {p1}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 348
    :catchall_0
    move-exception p1

    .line 349
    .local p1, "exception":Ljava/lang/Throwable;
    sget-object v0, Lio/flutter/plugins/camerax/CameraXLibraryPigeonUtils;->INSTANCE:Lio/flutter/plugins/camerax/CameraXLibraryPigeonUtils;

    invoke-virtual {v0, p1}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonUtils;->wrapError(Ljava/lang/Throwable;)Ljava/util/List;

    move-result-object v0

    move-object p1, v0

    .line 345
    .end local p1    # "exception":Ljava/lang/Throwable;
    :goto_0
    nop

    .line 344
    nop

    .line 351
    .local p1, "wrapped":Ljava/util/List;
    invoke-interface {p2, p1}, Lio/flutter/plugin/common/BasicMessageChannel$Reply;->reply(Ljava/lang/Object;)V

    .line 352
    return-void
.end method


# virtual methods
.method public final getCodec()Lio/flutter/plugin/common/MessageCodec;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/flutter/plugin/common/MessageCodec<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 303
    invoke-static {}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManagerApi;->access$getCodec$delegate$cp()Lkotlin/Lazy;

    move-result-object v0

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/flutter/plugin/common/MessageCodec;

    return-object v0
.end method

.method public final setUpMessageHandlers(Lio/flutter/plugin/common/BinaryMessenger;Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;)V
    .locals 6
    .param p1, "binaryMessenger"    # Lio/flutter/plugin/common/BinaryMessenger;
    .param p2, "instanceManager"    # Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;

    const-string v0, "binaryMessenger"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 313
    move-object v0, p0

    check-cast v0, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManagerApi$Companion;

    .local v0, "$this$setUpMessageHandlers_u24lambda_u240":Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManagerApi$Companion;
    const/4 v1, 0x0

    .line 315
    .local v1, "$i$a$-run-CameraXLibraryPigeonInstanceManagerApi$Companion$setUpMessageHandlers$1":I
    new-instance v2, Lio/flutter/plugin/common/BasicMessageChannel;

    .line 316
    nop

    .line 317
    nop

    .line 318
    invoke-virtual {v0}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManagerApi$Companion;->getCodec()Lio/flutter/plugin/common/MessageCodec;

    move-result-object v3

    .line 315
    const-string v4, "dev.flutter.pigeon.camera_android_camerax.PigeonInternalInstanceManager.removeStrongReference"

    invoke-direct {v2, p1, v4, v3}, Lio/flutter/plugin/common/BasicMessageChannel;-><init>(Lio/flutter/plugin/common/BinaryMessenger;Ljava/lang/String;Lio/flutter/plugin/common/MessageCodec;)V

    .line 314
    nop

    .line 319
    .local v2, "channel":Lio/flutter/plugin/common/BasicMessageChannel;
    const/4 v3, 0x0

    if-eqz p2, :cond_0

    .line 320
    new-instance v4, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManagerApi$Companion$$ExternalSyntheticLambda0;

    invoke-direct {v4, p2}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManagerApi$Companion$$ExternalSyntheticLambda0;-><init>(Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;)V

    invoke-virtual {v2, v4}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    goto :goto_0

    .line 333
    :cond_0
    invoke-virtual {v2, v3}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    .line 335
    :goto_0
    nop

    .line 313
    .end local v0    # "$this$setUpMessageHandlers_u24lambda_u240":Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManagerApi$Companion;
    .end local v1    # "$i$a$-run-CameraXLibraryPigeonInstanceManagerApi$Companion$setUpMessageHandlers$1":I
    .end local v2    # "channel":Lio/flutter/plugin/common/BasicMessageChannel;
    nop

    .line 336
    move-object v0, p0

    check-cast v0, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManagerApi$Companion;

    .local v0, "$this$setUpMessageHandlers_u24lambda_u241":Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManagerApi$Companion;
    const/4 v1, 0x0

    .line 338
    .local v1, "$i$a$-run-CameraXLibraryPigeonInstanceManagerApi$Companion$setUpMessageHandlers$2":I
    new-instance v2, Lio/flutter/plugin/common/BasicMessageChannel;

    .line 339
    nop

    .line 340
    nop

    .line 341
    invoke-virtual {v0}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManagerApi$Companion;->getCodec()Lio/flutter/plugin/common/MessageCodec;

    move-result-object v4

    .line 338
    const-string v5, "dev.flutter.pigeon.camera_android_camerax.PigeonInternalInstanceManager.clear"

    invoke-direct {v2, p1, v5, v4}, Lio/flutter/plugin/common/BasicMessageChannel;-><init>(Lio/flutter/plugin/common/BinaryMessenger;Ljava/lang/String;Lio/flutter/plugin/common/MessageCodec;)V

    .line 337
    nop

    .line 342
    .restart local v2    # "channel":Lio/flutter/plugin/common/BasicMessageChannel;
    if-eqz p2, :cond_1

    .line 343
    new-instance v3, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManagerApi$Companion$$ExternalSyntheticLambda1;

    invoke-direct {v3, p2}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManagerApi$Companion$$ExternalSyntheticLambda1;-><init>(Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;)V

    invoke-virtual {v2, v3}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    goto :goto_1

    .line 354
    :cond_1
    invoke-virtual {v2, v3}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    .line 356
    :goto_1
    nop

    .line 336
    .end local v0    # "$this$setUpMessageHandlers_u24lambda_u241":Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManagerApi$Companion;
    .end local v1    # "$i$a$-run-CameraXLibraryPigeonInstanceManagerApi$Companion$setUpMessageHandlers$2":I
    .end local v2    # "channel":Lio/flutter/plugin/common/BasicMessageChannel;
    nop

    .line 357
    return-void
.end method
