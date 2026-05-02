.class public final Lio/flutter/plugins/camerax/PigeonApiQualitySelector$Companion;
.super Ljava/lang/Object;
.source "CameraXLibrary.g.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/flutter/plugins/camerax/PigeonApiQualitySelector;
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
        "Lio/flutter/plugins/camerax/PigeonApiQualitySelector$Companion;",
        "",
        "<init>",
        "()V",
        "setUpMessageHandlers",
        "",
        "binaryMessenger",
        "Lio/flutter/plugin/common/BinaryMessenger;",
        "api",
        "Lio/flutter/plugins/camerax/PigeonApiQualitySelector;",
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
.method public static synthetic $r8$lambda$OOyg5A0INkYil5d3lTqi6rcUn9s(Lio/flutter/plugins/camerax/PigeonApiQualitySelector;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lio/flutter/plugins/camerax/PigeonApiQualitySelector$Companion;->setUpMessageHandlers$lambda$2$0(Lio/flutter/plugins/camerax/PigeonApiQualitySelector;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V

    return-void
.end method

.method public static synthetic $r8$lambda$j33z_vY56TXXloTegyR9b79eefs(Lio/flutter/plugins/camerax/PigeonApiQualitySelector;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lio/flutter/plugins/camerax/PigeonApiQualitySelector$Companion;->setUpMessageHandlers$lambda$1$0(Lio/flutter/plugins/camerax/PigeonApiQualitySelector;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V

    return-void
.end method

.method public static synthetic $r8$lambda$lgOqhfIxQ28KUv_9ABeVKM_-JnI(Lio/flutter/plugins/camerax/PigeonApiQualitySelector;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lio/flutter/plugins/camerax/PigeonApiQualitySelector$Companion;->setUpMessageHandlers$lambda$0$0(Lio/flutter/plugins/camerax/PigeonApiQualitySelector;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 5850
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0}, Lio/flutter/plugins/camerax/PigeonApiQualitySelector$Companion;-><init>()V

    return-void
.end method

.method private static final setUpMessageHandlers$lambda$0$0(Lio/flutter/plugins/camerax/PigeonApiQualitySelector;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V
    .locals 7
    .param p0, "$api"    # Lio/flutter/plugins/camerax/PigeonApiQualitySelector;
    .param p1, "message"    # Ljava/lang/Object;
    .param p2, "reply"    # Lio/flutter/plugin/common/BasicMessageChannel$Reply;

    const-string v0, "reply"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 5862
    const-string v0, "null cannot be cast to non-null type kotlin.collections.List<kotlin.Any?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v0, p1

    check-cast v0, Ljava/util/List;

    .line 5863
    .local v0, "args":Ljava/util/List;
    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type kotlin.Long"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    .line 5864
    .local v1, "pigeon_identifierArg":J
    const/4 v3, 0x1

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    const-string v4, "null cannot be cast to non-null type io.flutter.plugins.camerax.VideoQuality"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Lio/flutter/plugins/camerax/VideoQuality;

    .line 5865
    .local v3, "qualityArg":Lio/flutter/plugins/camerax/VideoQuality;
    const/4 v4, 0x2

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroidx/camera/video/FallbackStrategy;

    .line 5867
    .local v4, "fallbackStrategyArg":Landroidx/camera/video/FallbackStrategy;
    nop

    .line 5868
    :try_start_0
    invoke-virtual {p0}, Lio/flutter/plugins/camerax/PigeonApiQualitySelector;->getPigeonRegistrar()Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;

    move-result-object v5

    invoke-virtual {v5}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;->getInstanceManager()Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;

    move-result-object v5

    .line 5869
    invoke-virtual {p0, v3, v4}, Lio/flutter/plugins/camerax/PigeonApiQualitySelector;->from(Lio/flutter/plugins/camerax/VideoQuality;Landroidx/camera/video/FallbackStrategy;)Landroidx/camera/video/QualitySelector;

    move-result-object v6

    .line 5868
    invoke-virtual {v5, v6, v1, v2}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;->addDartCreatedInstance(Ljava/lang/Object;J)V

    .line 5870
    const/4 v5, 0x0

    invoke-static {v5}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 5871
    :catchall_0
    move-exception v5

    .line 5872
    .local v5, "exception":Ljava/lang/Throwable;
    sget-object v6, Lio/flutter/plugins/camerax/CameraXLibraryPigeonUtils;->INSTANCE:Lio/flutter/plugins/camerax/CameraXLibraryPigeonUtils;

    invoke-virtual {v6, v5}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonUtils;->wrapError(Ljava/lang/Throwable;)Ljava/util/List;

    move-result-object v6

    move-object v5, v6

    .line 5867
    .end local v5    # "exception":Ljava/lang/Throwable;
    :goto_0
    nop

    .line 5866
    nop

    .line 5874
    .local v5, "wrapped":Ljava/util/List;
    invoke-interface {p2, v5}, Lio/flutter/plugin/common/BasicMessageChannel$Reply;->reply(Ljava/lang/Object;)V

    .line 5875
    return-void
.end method

.method private static final setUpMessageHandlers$lambda$1$0(Lio/flutter/plugins/camerax/PigeonApiQualitySelector;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V
    .locals 7
    .param p0, "$api"    # Lio/flutter/plugins/camerax/PigeonApiQualitySelector;
    .param p1, "message"    # Ljava/lang/Object;
    .param p2, "reply"    # Lio/flutter/plugin/common/BasicMessageChannel$Reply;

    const-string v0, "reply"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 5888
    const-string v0, "null cannot be cast to non-null type kotlin.collections.List<kotlin.Any?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v0, p1

    check-cast v0, Ljava/util/List;

    .line 5889
    .local v0, "args":Ljava/util/List;
    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type kotlin.Long"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    .line 5890
    .local v1, "pigeon_identifierArg":J
    const/4 v3, 0x1

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    const-string v4, "null cannot be cast to non-null type kotlin.collections.List<io.flutter.plugins.camerax.VideoQuality>"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Ljava/util/List;

    .line 5891
    .local v3, "qualitiesArg":Ljava/util/List;
    const/4 v4, 0x2

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroidx/camera/video/FallbackStrategy;

    .line 5893
    .local v4, "fallbackStrategyArg":Landroidx/camera/video/FallbackStrategy;
    nop

    .line 5894
    :try_start_0
    invoke-virtual {p0}, Lio/flutter/plugins/camerax/PigeonApiQualitySelector;->getPigeonRegistrar()Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;

    move-result-object v5

    invoke-virtual {v5}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;->getInstanceManager()Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;

    move-result-object v5

    .line 5895
    invoke-virtual {p0, v3, v4}, Lio/flutter/plugins/camerax/PigeonApiQualitySelector;->fromOrderedList(Ljava/util/List;Landroidx/camera/video/FallbackStrategy;)Landroidx/camera/video/QualitySelector;

    move-result-object v6

    .line 5894
    invoke-virtual {v5, v6, v1, v2}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;->addDartCreatedInstance(Ljava/lang/Object;J)V

    .line 5896
    const/4 v5, 0x0

    invoke-static {v5}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 5897
    :catchall_0
    move-exception v5

    .line 5898
    .local v5, "exception":Ljava/lang/Throwable;
    sget-object v6, Lio/flutter/plugins/camerax/CameraXLibraryPigeonUtils;->INSTANCE:Lio/flutter/plugins/camerax/CameraXLibraryPigeonUtils;

    invoke-virtual {v6, v5}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonUtils;->wrapError(Ljava/lang/Throwable;)Ljava/util/List;

    move-result-object v6

    move-object v5, v6

    .line 5893
    .end local v5    # "exception":Ljava/lang/Throwable;
    :goto_0
    nop

    .line 5892
    nop

    .line 5900
    .local v5, "wrapped":Ljava/util/List;
    invoke-interface {p2, v5}, Lio/flutter/plugin/common/BasicMessageChannel$Reply;->reply(Ljava/lang/Object;)V

    .line 5901
    return-void
.end method

.method private static final setUpMessageHandlers$lambda$2$0(Lio/flutter/plugins/camerax/PigeonApiQualitySelector;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V
    .locals 5
    .param p0, "$api"    # Lio/flutter/plugins/camerax/PigeonApiQualitySelector;
    .param p1, "message"    # Ljava/lang/Object;
    .param p2, "reply"    # Lio/flutter/plugin/common/BasicMessageChannel$Reply;

    const-string v0, "reply"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 5914
    const-string v0, "null cannot be cast to non-null type kotlin.collections.List<kotlin.Any?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v0, p1

    check-cast v0, Ljava/util/List;

    .line 5915
    .local v0, "args":Ljava/util/List;
    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type androidx.camera.core.CameraInfo"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Landroidx/camera/core/CameraInfo;

    .line 5916
    .local v1, "cameraInfoArg":Landroidx/camera/core/CameraInfo;
    const/4 v2, 0x1

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    const-string v3, "null cannot be cast to non-null type io.flutter.plugins.camerax.VideoQuality"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Lio/flutter/plugins/camerax/VideoQuality;

    .line 5918
    .local v2, "qualityArg":Lio/flutter/plugins/camerax/VideoQuality;
    nop

    .line 5919
    :try_start_0
    invoke-virtual {p0, v1, v2}, Lio/flutter/plugins/camerax/PigeonApiQualitySelector;->getResolution(Landroidx/camera/core/CameraInfo;Lio/flutter/plugins/camerax/VideoQuality;)Landroid/util/Size;

    move-result-object v3

    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 5920
    :catchall_0
    move-exception v3

    .line 5921
    .local v3, "exception":Ljava/lang/Throwable;
    sget-object v4, Lio/flutter/plugins/camerax/CameraXLibraryPigeonUtils;->INSTANCE:Lio/flutter/plugins/camerax/CameraXLibraryPigeonUtils;

    invoke-virtual {v4, v3}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonUtils;->wrapError(Ljava/lang/Throwable;)Ljava/util/List;

    move-result-object v4

    move-object v3, v4

    .line 5918
    .end local v3    # "exception":Ljava/lang/Throwable;
    :goto_0
    nop

    .line 5917
    nop

    .line 5923
    .local v3, "wrapped":Ljava/util/List;
    invoke-interface {p2, v3}, Lio/flutter/plugin/common/BasicMessageChannel$Reply;->reply(Ljava/lang/Object;)V

    .line 5924
    return-void
.end method


# virtual methods
.method public final setUpMessageHandlers(Lio/flutter/plugin/common/BinaryMessenger;Lio/flutter/plugins/camerax/PigeonApiQualitySelector;)V
    .locals 6
    .param p1, "binaryMessenger"    # Lio/flutter/plugin/common/BinaryMessenger;
    .param p2, "api"    # Lio/flutter/plugins/camerax/PigeonApiQualitySelector;

    const-string v0, "binaryMessenger"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 5853
    if-eqz p2, :cond_0

    invoke-virtual {p2}, Lio/flutter/plugins/camerax/PigeonApiQualitySelector;->getPigeonRegistrar()Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;->getCodec()Lio/flutter/plugin/common/MessageCodec;

    move-result-object v0

    if-nez v0, :cond_1

    :cond_0
    new-instance v0, Lio/flutter/plugins/camerax/CameraXLibraryPigeonCodec;

    invoke-direct {v0}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonCodec;-><init>()V

    check-cast v0, Lio/flutter/plugin/common/MessageCodec;

    .line 5854
    .local v0, "codec":Lio/flutter/plugin/common/MessageCodec;
    :cond_1
    move-object v1, p0

    check-cast v1, Lio/flutter/plugins/camerax/PigeonApiQualitySelector$Companion;

    .local v1, "$this$setUpMessageHandlers_u24lambda_u240":Lio/flutter/plugins/camerax/PigeonApiQualitySelector$Companion;
    const/4 v2, 0x0

    .line 5856
    .local v2, "$i$a$-run-PigeonApiQualitySelector$Companion$setUpMessageHandlers$1":I
    new-instance v3, Lio/flutter/plugin/common/BasicMessageChannel;

    .line 5857
    nop

    .line 5858
    nop

    .line 5859
    nop

    .line 5856
    const-string v4, "dev.flutter.pigeon.camera_android_camerax.QualitySelector.from"

    invoke-direct {v3, p1, v4, v0}, Lio/flutter/plugin/common/BasicMessageChannel;-><init>(Lio/flutter/plugin/common/BinaryMessenger;Ljava/lang/String;Lio/flutter/plugin/common/MessageCodec;)V

    .line 5855
    nop

    .line 5860
    .local v3, "channel":Lio/flutter/plugin/common/BasicMessageChannel;
    const/4 v4, 0x0

    if-eqz p2, :cond_2

    .line 5861
    new-instance v5, Lio/flutter/plugins/camerax/PigeonApiQualitySelector$Companion$$ExternalSyntheticLambda0;

    invoke-direct {v5, p2}, Lio/flutter/plugins/camerax/PigeonApiQualitySelector$Companion$$ExternalSyntheticLambda0;-><init>(Lio/flutter/plugins/camerax/PigeonApiQualitySelector;)V

    invoke-virtual {v3, v5}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    goto :goto_0

    .line 5877
    :cond_2
    invoke-virtual {v3, v4}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    .line 5879
    :goto_0
    nop

    .line 5854
    .end local v1    # "$this$setUpMessageHandlers_u24lambda_u240":Lio/flutter/plugins/camerax/PigeonApiQualitySelector$Companion;
    .end local v2    # "$i$a$-run-PigeonApiQualitySelector$Companion$setUpMessageHandlers$1":I
    .end local v3    # "channel":Lio/flutter/plugin/common/BasicMessageChannel;
    nop

    .line 5880
    move-object v1, p0

    check-cast v1, Lio/flutter/plugins/camerax/PigeonApiQualitySelector$Companion;

    .local v1, "$this$setUpMessageHandlers_u24lambda_u241":Lio/flutter/plugins/camerax/PigeonApiQualitySelector$Companion;
    const/4 v2, 0x0

    .line 5882
    .local v2, "$i$a$-run-PigeonApiQualitySelector$Companion$setUpMessageHandlers$2":I
    new-instance v3, Lio/flutter/plugin/common/BasicMessageChannel;

    .line 5883
    nop

    .line 5884
    nop

    .line 5885
    nop

    .line 5882
    const-string v5, "dev.flutter.pigeon.camera_android_camerax.QualitySelector.fromOrderedList"

    invoke-direct {v3, p1, v5, v0}, Lio/flutter/plugin/common/BasicMessageChannel;-><init>(Lio/flutter/plugin/common/BinaryMessenger;Ljava/lang/String;Lio/flutter/plugin/common/MessageCodec;)V

    .line 5881
    nop

    .line 5886
    .restart local v3    # "channel":Lio/flutter/plugin/common/BasicMessageChannel;
    if-eqz p2, :cond_3

    .line 5887
    new-instance v5, Lio/flutter/plugins/camerax/PigeonApiQualitySelector$Companion$$ExternalSyntheticLambda1;

    invoke-direct {v5, p2}, Lio/flutter/plugins/camerax/PigeonApiQualitySelector$Companion$$ExternalSyntheticLambda1;-><init>(Lio/flutter/plugins/camerax/PigeonApiQualitySelector;)V

    invoke-virtual {v3, v5}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    goto :goto_1

    .line 5903
    :cond_3
    invoke-virtual {v3, v4}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    .line 5905
    :goto_1
    nop

    .line 5880
    .end local v1    # "$this$setUpMessageHandlers_u24lambda_u241":Lio/flutter/plugins/camerax/PigeonApiQualitySelector$Companion;
    .end local v2    # "$i$a$-run-PigeonApiQualitySelector$Companion$setUpMessageHandlers$2":I
    .end local v3    # "channel":Lio/flutter/plugin/common/BasicMessageChannel;
    nop

    .line 5906
    move-object v1, p0

    check-cast v1, Lio/flutter/plugins/camerax/PigeonApiQualitySelector$Companion;

    .local v1, "$this$setUpMessageHandlers_u24lambda_u242":Lio/flutter/plugins/camerax/PigeonApiQualitySelector$Companion;
    const/4 v2, 0x0

    .line 5908
    .local v2, "$i$a$-run-PigeonApiQualitySelector$Companion$setUpMessageHandlers$3":I
    new-instance v3, Lio/flutter/plugin/common/BasicMessageChannel;

    .line 5909
    nop

    .line 5910
    nop

    .line 5911
    nop

    .line 5908
    const-string v5, "dev.flutter.pigeon.camera_android_camerax.QualitySelector.getResolution"

    invoke-direct {v3, p1, v5, v0}, Lio/flutter/plugin/common/BasicMessageChannel;-><init>(Lio/flutter/plugin/common/BinaryMessenger;Ljava/lang/String;Lio/flutter/plugin/common/MessageCodec;)V

    .line 5907
    nop

    .line 5912
    .restart local v3    # "channel":Lio/flutter/plugin/common/BasicMessageChannel;
    if-eqz p2, :cond_4

    .line 5913
    new-instance v4, Lio/flutter/plugins/camerax/PigeonApiQualitySelector$Companion$$ExternalSyntheticLambda2;

    invoke-direct {v4, p2}, Lio/flutter/plugins/camerax/PigeonApiQualitySelector$Companion$$ExternalSyntheticLambda2;-><init>(Lio/flutter/plugins/camerax/PigeonApiQualitySelector;)V

    invoke-virtual {v3, v4}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    goto :goto_2

    .line 5926
    :cond_4
    invoke-virtual {v3, v4}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    .line 5928
    :goto_2
    nop

    .line 5906
    .end local v1    # "$this$setUpMessageHandlers_u24lambda_u242":Lio/flutter/plugins/camerax/PigeonApiQualitySelector$Companion;
    .end local v2    # "$i$a$-run-PigeonApiQualitySelector$Companion$setUpMessageHandlers$3":I
    .end local v3    # "channel":Lio/flutter/plugin/common/BasicMessageChannel;
    nop

    .line 5929
    return-void
.end method
