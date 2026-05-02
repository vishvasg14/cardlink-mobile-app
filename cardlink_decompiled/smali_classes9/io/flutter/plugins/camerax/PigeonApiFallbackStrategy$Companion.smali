.class public final Lio/flutter/plugins/camerax/PigeonApiFallbackStrategy$Companion;
.super Ljava/lang/Object;
.source "CameraXLibrary.g.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/flutter/plugins/camerax/PigeonApiFallbackStrategy;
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
        "Lio/flutter/plugins/camerax/PigeonApiFallbackStrategy$Companion;",
        "",
        "<init>",
        "()V",
        "setUpMessageHandlers",
        "",
        "binaryMessenger",
        "Lio/flutter/plugin/common/BinaryMessenger;",
        "api",
        "Lio/flutter/plugins/camerax/PigeonApiFallbackStrategy;",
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
.method public static synthetic $r8$lambda$4JMrgIMQIlzjMkFHDn5BpOnT8ZA(Lio/flutter/plugins/camerax/PigeonApiFallbackStrategy;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lio/flutter/plugins/camerax/PigeonApiFallbackStrategy$Companion;->setUpMessageHandlers$lambda$1$0(Lio/flutter/plugins/camerax/PigeonApiFallbackStrategy;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Hi-lDtse-nyexHt6UjioMA9UHFk(Lio/flutter/plugins/camerax/PigeonApiFallbackStrategy;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lio/flutter/plugins/camerax/PigeonApiFallbackStrategy$Companion;->setUpMessageHandlers$lambda$3$0(Lio/flutter/plugins/camerax/PigeonApiFallbackStrategy;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V

    return-void
.end method

.method public static synthetic $r8$lambda$kzfd6CImjKR2Db40chpw_5CdPFc(Lio/flutter/plugins/camerax/PigeonApiFallbackStrategy;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lio/flutter/plugins/camerax/PigeonApiFallbackStrategy$Companion;->setUpMessageHandlers$lambda$2$0(Lio/flutter/plugins/camerax/PigeonApiFallbackStrategy;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V

    return-void
.end method

.method public static synthetic $r8$lambda$p2yl73eG0oE_DCqenLz2M5uKUQw(Lio/flutter/plugins/camerax/PigeonApiFallbackStrategy;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lio/flutter/plugins/camerax/PigeonApiFallbackStrategy$Companion;->setUpMessageHandlers$lambda$0$0(Lio/flutter/plugins/camerax/PigeonApiFallbackStrategy;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 6005
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0}, Lio/flutter/plugins/camerax/PigeonApiFallbackStrategy$Companion;-><init>()V

    return-void
.end method

.method private static final setUpMessageHandlers$lambda$0$0(Lio/flutter/plugins/camerax/PigeonApiFallbackStrategy;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V
    .locals 6
    .param p0, "$api"    # Lio/flutter/plugins/camerax/PigeonApiFallbackStrategy;
    .param p1, "message"    # Ljava/lang/Object;
    .param p2, "reply"    # Lio/flutter/plugin/common/BasicMessageChannel$Reply;

    const-string v0, "reply"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 6017
    const-string v0, "null cannot be cast to non-null type kotlin.collections.List<kotlin.Any?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v0, p1

    check-cast v0, Ljava/util/List;

    .line 6018
    .local v0, "args":Ljava/util/List;
    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type kotlin.Long"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    .line 6019
    .local v1, "pigeon_identifierArg":J
    const/4 v3, 0x1

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    const-string v4, "null cannot be cast to non-null type io.flutter.plugins.camerax.VideoQuality"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Lio/flutter/plugins/camerax/VideoQuality;

    .line 6021
    .local v3, "qualityArg":Lio/flutter/plugins/camerax/VideoQuality;
    nop

    .line 6022
    :try_start_0
    invoke-virtual {p0}, Lio/flutter/plugins/camerax/PigeonApiFallbackStrategy;->getPigeonRegistrar()Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;

    move-result-object v4

    invoke-virtual {v4}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;->getInstanceManager()Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;

    move-result-object v4

    .line 6023
    invoke-virtual {p0, v3}, Lio/flutter/plugins/camerax/PigeonApiFallbackStrategy;->higherQualityOrLowerThan(Lio/flutter/plugins/camerax/VideoQuality;)Landroidx/camera/video/FallbackStrategy;

    move-result-object v5

    .line 6022
    invoke-virtual {v4, v5, v1, v2}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;->addDartCreatedInstance(Ljava/lang/Object;J)V

    .line 6024
    const/4 v4, 0x0

    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 6025
    :catchall_0
    move-exception v4

    .line 6026
    .local v4, "exception":Ljava/lang/Throwable;
    sget-object v5, Lio/flutter/plugins/camerax/CameraXLibraryPigeonUtils;->INSTANCE:Lio/flutter/plugins/camerax/CameraXLibraryPigeonUtils;

    invoke-virtual {v5, v4}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonUtils;->wrapError(Ljava/lang/Throwable;)Ljava/util/List;

    move-result-object v5

    move-object v4, v5

    .line 6021
    .end local v4    # "exception":Ljava/lang/Throwable;
    :goto_0
    nop

    .line 6020
    nop

    .line 6028
    .local v4, "wrapped":Ljava/util/List;
    invoke-interface {p2, v4}, Lio/flutter/plugin/common/BasicMessageChannel$Reply;->reply(Ljava/lang/Object;)V

    .line 6029
    return-void
.end method

.method private static final setUpMessageHandlers$lambda$1$0(Lio/flutter/plugins/camerax/PigeonApiFallbackStrategy;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V
    .locals 6
    .param p0, "$api"    # Lio/flutter/plugins/camerax/PigeonApiFallbackStrategy;
    .param p1, "message"    # Ljava/lang/Object;
    .param p2, "reply"    # Lio/flutter/plugin/common/BasicMessageChannel$Reply;

    const-string v0, "reply"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 6042
    const-string v0, "null cannot be cast to non-null type kotlin.collections.List<kotlin.Any?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v0, p1

    check-cast v0, Ljava/util/List;

    .line 6043
    .local v0, "args":Ljava/util/List;
    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type kotlin.Long"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    .line 6044
    .local v1, "pigeon_identifierArg":J
    const/4 v3, 0x1

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    const-string v4, "null cannot be cast to non-null type io.flutter.plugins.camerax.VideoQuality"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Lio/flutter/plugins/camerax/VideoQuality;

    .line 6046
    .local v3, "qualityArg":Lio/flutter/plugins/camerax/VideoQuality;
    nop

    .line 6047
    :try_start_0
    invoke-virtual {p0}, Lio/flutter/plugins/camerax/PigeonApiFallbackStrategy;->getPigeonRegistrar()Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;

    move-result-object v4

    invoke-virtual {v4}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;->getInstanceManager()Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;

    move-result-object v4

    .line 6048
    invoke-virtual {p0, v3}, Lio/flutter/plugins/camerax/PigeonApiFallbackStrategy;->higherQualityThan(Lio/flutter/plugins/camerax/VideoQuality;)Landroidx/camera/video/FallbackStrategy;

    move-result-object v5

    .line 6047
    invoke-virtual {v4, v5, v1, v2}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;->addDartCreatedInstance(Ljava/lang/Object;J)V

    .line 6049
    const/4 v4, 0x0

    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 6050
    :catchall_0
    move-exception v4

    .line 6051
    .local v4, "exception":Ljava/lang/Throwable;
    sget-object v5, Lio/flutter/plugins/camerax/CameraXLibraryPigeonUtils;->INSTANCE:Lio/flutter/plugins/camerax/CameraXLibraryPigeonUtils;

    invoke-virtual {v5, v4}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonUtils;->wrapError(Ljava/lang/Throwable;)Ljava/util/List;

    move-result-object v5

    move-object v4, v5

    .line 6046
    .end local v4    # "exception":Ljava/lang/Throwable;
    :goto_0
    nop

    .line 6045
    nop

    .line 6053
    .local v4, "wrapped":Ljava/util/List;
    invoke-interface {p2, v4}, Lio/flutter/plugin/common/BasicMessageChannel$Reply;->reply(Ljava/lang/Object;)V

    .line 6054
    return-void
.end method

.method private static final setUpMessageHandlers$lambda$2$0(Lio/flutter/plugins/camerax/PigeonApiFallbackStrategy;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V
    .locals 6
    .param p0, "$api"    # Lio/flutter/plugins/camerax/PigeonApiFallbackStrategy;
    .param p1, "message"    # Ljava/lang/Object;
    .param p2, "reply"    # Lio/flutter/plugin/common/BasicMessageChannel$Reply;

    const-string v0, "reply"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 6067
    const-string v0, "null cannot be cast to non-null type kotlin.collections.List<kotlin.Any?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v0, p1

    check-cast v0, Ljava/util/List;

    .line 6068
    .local v0, "args":Ljava/util/List;
    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type kotlin.Long"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    .line 6069
    .local v1, "pigeon_identifierArg":J
    const/4 v3, 0x1

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    const-string v4, "null cannot be cast to non-null type io.flutter.plugins.camerax.VideoQuality"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Lio/flutter/plugins/camerax/VideoQuality;

    .line 6071
    .local v3, "qualityArg":Lio/flutter/plugins/camerax/VideoQuality;
    nop

    .line 6072
    :try_start_0
    invoke-virtual {p0}, Lio/flutter/plugins/camerax/PigeonApiFallbackStrategy;->getPigeonRegistrar()Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;

    move-result-object v4

    invoke-virtual {v4}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;->getInstanceManager()Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;

    move-result-object v4

    .line 6073
    invoke-virtual {p0, v3}, Lio/flutter/plugins/camerax/PigeonApiFallbackStrategy;->lowerQualityOrHigherThan(Lio/flutter/plugins/camerax/VideoQuality;)Landroidx/camera/video/FallbackStrategy;

    move-result-object v5

    .line 6072
    invoke-virtual {v4, v5, v1, v2}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;->addDartCreatedInstance(Ljava/lang/Object;J)V

    .line 6074
    const/4 v4, 0x0

    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 6075
    :catchall_0
    move-exception v4

    .line 6076
    .local v4, "exception":Ljava/lang/Throwable;
    sget-object v5, Lio/flutter/plugins/camerax/CameraXLibraryPigeonUtils;->INSTANCE:Lio/flutter/plugins/camerax/CameraXLibraryPigeonUtils;

    invoke-virtual {v5, v4}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonUtils;->wrapError(Ljava/lang/Throwable;)Ljava/util/List;

    move-result-object v5

    move-object v4, v5

    .line 6071
    .end local v4    # "exception":Ljava/lang/Throwable;
    :goto_0
    nop

    .line 6070
    nop

    .line 6078
    .local v4, "wrapped":Ljava/util/List;
    invoke-interface {p2, v4}, Lio/flutter/plugin/common/BasicMessageChannel$Reply;->reply(Ljava/lang/Object;)V

    .line 6079
    return-void
.end method

.method private static final setUpMessageHandlers$lambda$3$0(Lio/flutter/plugins/camerax/PigeonApiFallbackStrategy;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V
    .locals 6
    .param p0, "$api"    # Lio/flutter/plugins/camerax/PigeonApiFallbackStrategy;
    .param p1, "message"    # Ljava/lang/Object;
    .param p2, "reply"    # Lio/flutter/plugin/common/BasicMessageChannel$Reply;

    const-string v0, "reply"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 6092
    const-string v0, "null cannot be cast to non-null type kotlin.collections.List<kotlin.Any?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v0, p1

    check-cast v0, Ljava/util/List;

    .line 6093
    .local v0, "args":Ljava/util/List;
    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type kotlin.Long"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    .line 6094
    .local v1, "pigeon_identifierArg":J
    const/4 v3, 0x1

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    const-string v4, "null cannot be cast to non-null type io.flutter.plugins.camerax.VideoQuality"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Lio/flutter/plugins/camerax/VideoQuality;

    .line 6096
    .local v3, "qualityArg":Lio/flutter/plugins/camerax/VideoQuality;
    nop

    .line 6097
    :try_start_0
    invoke-virtual {p0}, Lio/flutter/plugins/camerax/PigeonApiFallbackStrategy;->getPigeonRegistrar()Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;

    move-result-object v4

    invoke-virtual {v4}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;->getInstanceManager()Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;

    move-result-object v4

    .line 6098
    invoke-virtual {p0, v3}, Lio/flutter/plugins/camerax/PigeonApiFallbackStrategy;->lowerQualityThan(Lio/flutter/plugins/camerax/VideoQuality;)Landroidx/camera/video/FallbackStrategy;

    move-result-object v5

    .line 6097
    invoke-virtual {v4, v5, v1, v2}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;->addDartCreatedInstance(Ljava/lang/Object;J)V

    .line 6099
    const/4 v4, 0x0

    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 6100
    :catchall_0
    move-exception v4

    .line 6101
    .local v4, "exception":Ljava/lang/Throwable;
    sget-object v5, Lio/flutter/plugins/camerax/CameraXLibraryPigeonUtils;->INSTANCE:Lio/flutter/plugins/camerax/CameraXLibraryPigeonUtils;

    invoke-virtual {v5, v4}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonUtils;->wrapError(Ljava/lang/Throwable;)Ljava/util/List;

    move-result-object v5

    move-object v4, v5

    .line 6096
    .end local v4    # "exception":Ljava/lang/Throwable;
    :goto_0
    nop

    .line 6095
    nop

    .line 6103
    .local v4, "wrapped":Ljava/util/List;
    invoke-interface {p2, v4}, Lio/flutter/plugin/common/BasicMessageChannel$Reply;->reply(Ljava/lang/Object;)V

    .line 6104
    return-void
.end method


# virtual methods
.method public final setUpMessageHandlers(Lio/flutter/plugin/common/BinaryMessenger;Lio/flutter/plugins/camerax/PigeonApiFallbackStrategy;)V
    .locals 6
    .param p1, "binaryMessenger"    # Lio/flutter/plugin/common/BinaryMessenger;
    .param p2, "api"    # Lio/flutter/plugins/camerax/PigeonApiFallbackStrategy;

    const-string v0, "binaryMessenger"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 6008
    if-eqz p2, :cond_0

    invoke-virtual {p2}, Lio/flutter/plugins/camerax/PigeonApiFallbackStrategy;->getPigeonRegistrar()Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;->getCodec()Lio/flutter/plugin/common/MessageCodec;

    move-result-object v0

    if-nez v0, :cond_1

    :cond_0
    new-instance v0, Lio/flutter/plugins/camerax/CameraXLibraryPigeonCodec;

    invoke-direct {v0}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonCodec;-><init>()V

    check-cast v0, Lio/flutter/plugin/common/MessageCodec;

    .line 6009
    .local v0, "codec":Lio/flutter/plugin/common/MessageCodec;
    :cond_1
    move-object v1, p0

    check-cast v1, Lio/flutter/plugins/camerax/PigeonApiFallbackStrategy$Companion;

    .local v1, "$this$setUpMessageHandlers_u24lambda_u240":Lio/flutter/plugins/camerax/PigeonApiFallbackStrategy$Companion;
    const/4 v2, 0x0

    .line 6011
    .local v2, "$i$a$-run-PigeonApiFallbackStrategy$Companion$setUpMessageHandlers$1":I
    new-instance v3, Lio/flutter/plugin/common/BasicMessageChannel;

    .line 6012
    nop

    .line 6013
    nop

    .line 6014
    nop

    .line 6011
    const-string v4, "dev.flutter.pigeon.camera_android_camerax.FallbackStrategy.higherQualityOrLowerThan"

    invoke-direct {v3, p1, v4, v0}, Lio/flutter/plugin/common/BasicMessageChannel;-><init>(Lio/flutter/plugin/common/BinaryMessenger;Ljava/lang/String;Lio/flutter/plugin/common/MessageCodec;)V

    .line 6010
    nop

    .line 6015
    .local v3, "channel":Lio/flutter/plugin/common/BasicMessageChannel;
    const/4 v4, 0x0

    if-eqz p2, :cond_2

    .line 6016
    new-instance v5, Lio/flutter/plugins/camerax/PigeonApiFallbackStrategy$Companion$$ExternalSyntheticLambda0;

    invoke-direct {v5, p2}, Lio/flutter/plugins/camerax/PigeonApiFallbackStrategy$Companion$$ExternalSyntheticLambda0;-><init>(Lio/flutter/plugins/camerax/PigeonApiFallbackStrategy;)V

    invoke-virtual {v3, v5}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    goto :goto_0

    .line 6031
    :cond_2
    invoke-virtual {v3, v4}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    .line 6033
    :goto_0
    nop

    .line 6009
    .end local v1    # "$this$setUpMessageHandlers_u24lambda_u240":Lio/flutter/plugins/camerax/PigeonApiFallbackStrategy$Companion;
    .end local v2    # "$i$a$-run-PigeonApiFallbackStrategy$Companion$setUpMessageHandlers$1":I
    .end local v3    # "channel":Lio/flutter/plugin/common/BasicMessageChannel;
    nop

    .line 6034
    move-object v1, p0

    check-cast v1, Lio/flutter/plugins/camerax/PigeonApiFallbackStrategy$Companion;

    .local v1, "$this$setUpMessageHandlers_u24lambda_u241":Lio/flutter/plugins/camerax/PigeonApiFallbackStrategy$Companion;
    const/4 v2, 0x0

    .line 6036
    .local v2, "$i$a$-run-PigeonApiFallbackStrategy$Companion$setUpMessageHandlers$2":I
    new-instance v3, Lio/flutter/plugin/common/BasicMessageChannel;

    .line 6037
    nop

    .line 6038
    nop

    .line 6039
    nop

    .line 6036
    const-string v5, "dev.flutter.pigeon.camera_android_camerax.FallbackStrategy.higherQualityThan"

    invoke-direct {v3, p1, v5, v0}, Lio/flutter/plugin/common/BasicMessageChannel;-><init>(Lio/flutter/plugin/common/BinaryMessenger;Ljava/lang/String;Lio/flutter/plugin/common/MessageCodec;)V

    .line 6035
    nop

    .line 6040
    .restart local v3    # "channel":Lio/flutter/plugin/common/BasicMessageChannel;
    if-eqz p2, :cond_3

    .line 6041
    new-instance v5, Lio/flutter/plugins/camerax/PigeonApiFallbackStrategy$Companion$$ExternalSyntheticLambda1;

    invoke-direct {v5, p2}, Lio/flutter/plugins/camerax/PigeonApiFallbackStrategy$Companion$$ExternalSyntheticLambda1;-><init>(Lio/flutter/plugins/camerax/PigeonApiFallbackStrategy;)V

    invoke-virtual {v3, v5}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    goto :goto_1

    .line 6056
    :cond_3
    invoke-virtual {v3, v4}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    .line 6058
    :goto_1
    nop

    .line 6034
    .end local v1    # "$this$setUpMessageHandlers_u24lambda_u241":Lio/flutter/plugins/camerax/PigeonApiFallbackStrategy$Companion;
    .end local v2    # "$i$a$-run-PigeonApiFallbackStrategy$Companion$setUpMessageHandlers$2":I
    .end local v3    # "channel":Lio/flutter/plugin/common/BasicMessageChannel;
    nop

    .line 6059
    move-object v1, p0

    check-cast v1, Lio/flutter/plugins/camerax/PigeonApiFallbackStrategy$Companion;

    .local v1, "$this$setUpMessageHandlers_u24lambda_u242":Lio/flutter/plugins/camerax/PigeonApiFallbackStrategy$Companion;
    const/4 v2, 0x0

    .line 6061
    .local v2, "$i$a$-run-PigeonApiFallbackStrategy$Companion$setUpMessageHandlers$3":I
    new-instance v3, Lio/flutter/plugin/common/BasicMessageChannel;

    .line 6062
    nop

    .line 6063
    nop

    .line 6064
    nop

    .line 6061
    const-string v5, "dev.flutter.pigeon.camera_android_camerax.FallbackStrategy.lowerQualityOrHigherThan"

    invoke-direct {v3, p1, v5, v0}, Lio/flutter/plugin/common/BasicMessageChannel;-><init>(Lio/flutter/plugin/common/BinaryMessenger;Ljava/lang/String;Lio/flutter/plugin/common/MessageCodec;)V

    .line 6060
    nop

    .line 6065
    .restart local v3    # "channel":Lio/flutter/plugin/common/BasicMessageChannel;
    if-eqz p2, :cond_4

    .line 6066
    new-instance v5, Lio/flutter/plugins/camerax/PigeonApiFallbackStrategy$Companion$$ExternalSyntheticLambda2;

    invoke-direct {v5, p2}, Lio/flutter/plugins/camerax/PigeonApiFallbackStrategy$Companion$$ExternalSyntheticLambda2;-><init>(Lio/flutter/plugins/camerax/PigeonApiFallbackStrategy;)V

    invoke-virtual {v3, v5}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    goto :goto_2

    .line 6081
    :cond_4
    invoke-virtual {v3, v4}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    .line 6083
    :goto_2
    nop

    .line 6059
    .end local v1    # "$this$setUpMessageHandlers_u24lambda_u242":Lio/flutter/plugins/camerax/PigeonApiFallbackStrategy$Companion;
    .end local v2    # "$i$a$-run-PigeonApiFallbackStrategy$Companion$setUpMessageHandlers$3":I
    .end local v3    # "channel":Lio/flutter/plugin/common/BasicMessageChannel;
    nop

    .line 6084
    move-object v1, p0

    check-cast v1, Lio/flutter/plugins/camerax/PigeonApiFallbackStrategy$Companion;

    .local v1, "$this$setUpMessageHandlers_u24lambda_u243":Lio/flutter/plugins/camerax/PigeonApiFallbackStrategy$Companion;
    const/4 v2, 0x0

    .line 6086
    .local v2, "$i$a$-run-PigeonApiFallbackStrategy$Companion$setUpMessageHandlers$4":I
    new-instance v3, Lio/flutter/plugin/common/BasicMessageChannel;

    .line 6087
    nop

    .line 6088
    nop

    .line 6089
    nop

    .line 6086
    const-string v5, "dev.flutter.pigeon.camera_android_camerax.FallbackStrategy.lowerQualityThan"

    invoke-direct {v3, p1, v5, v0}, Lio/flutter/plugin/common/BasicMessageChannel;-><init>(Lio/flutter/plugin/common/BinaryMessenger;Ljava/lang/String;Lio/flutter/plugin/common/MessageCodec;)V

    .line 6085
    nop

    .line 6090
    .restart local v3    # "channel":Lio/flutter/plugin/common/BasicMessageChannel;
    if-eqz p2, :cond_5

    .line 6091
    new-instance v4, Lio/flutter/plugins/camerax/PigeonApiFallbackStrategy$Companion$$ExternalSyntheticLambda3;

    invoke-direct {v4, p2}, Lio/flutter/plugins/camerax/PigeonApiFallbackStrategy$Companion$$ExternalSyntheticLambda3;-><init>(Lio/flutter/plugins/camerax/PigeonApiFallbackStrategy;)V

    invoke-virtual {v3, v4}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    goto :goto_3

    .line 6106
    :cond_5
    invoke-virtual {v3, v4}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    .line 6108
    :goto_3
    nop

    .line 6084
    .end local v1    # "$this$setUpMessageHandlers_u24lambda_u243":Lio/flutter/plugins/camerax/PigeonApiFallbackStrategy$Companion;
    .end local v2    # "$i$a$-run-PigeonApiFallbackStrategy$Companion$setUpMessageHandlers$4":I
    .end local v3    # "channel":Lio/flutter/plugin/common/BasicMessageChannel;
    nop

    .line 6109
    return-void
.end method
