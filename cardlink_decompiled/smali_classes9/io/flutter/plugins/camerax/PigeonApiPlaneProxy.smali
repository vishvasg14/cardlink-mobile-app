.class public abstract Lio/flutter/plugins/camerax/PigeonApiPlaneProxy;
.super Ljava/lang/Object;
.source "CameraXLibrary.g.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00008\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u0012\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\u0008&\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0010\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u000bH&J\u0010\u0010\u000c\u001a\u00020\r2\u0006\u0010\n\u001a\u00020\u000bH&J\u0010\u0010\u000e\u001a\u00020\r2\u0006\u0010\n\u001a\u00020\u000bH&J(\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u000b2\u0018\u0010\u0012\u001a\u0014\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u00100\u0014\u0012\u0004\u0012\u00020\u00100\u0013R\u0014\u0010\u0002\u001a\u00020\u0003X\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007\u00a8\u0006\u0015"
    }
    d2 = {
        "Lio/flutter/plugins/camerax/PigeonApiPlaneProxy;",
        "",
        "pigeonRegistrar",
        "Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;",
        "<init>",
        "(Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;)V",
        "getPigeonRegistrar",
        "()Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;",
        "buffer",
        "",
        "pigeon_instance",
        "Landroidx/camera/core/ImageProxy$PlaneProxy;",
        "pixelStride",
        "",
        "rowStride",
        "pigeon_newInstance",
        "",
        "pigeon_instanceArg",
        "callback",
        "Lkotlin/Function1;",
        "Lkotlin/Result;",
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


# instance fields
.field private final pigeonRegistrar:Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;


# direct methods
.method public static synthetic $r8$lambda$ByCdojSJQd1v_jjYyxzIsRxIjcE(Lkotlin/jvm/functions/Function1;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lio/flutter/plugins/camerax/PigeonApiPlaneProxy;->pigeon_newInstance$lambda$0(Lkotlin/jvm/functions/Function1;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public constructor <init>(Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;)V
    .locals 1
    .param p1, "pigeonRegistrar"    # Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;

    const-string v0, "pigeonRegistrar"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 5772
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5774
    iput-object p1, p0, Lio/flutter/plugins/camerax/PigeonApiPlaneProxy;->pigeonRegistrar:Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;

    .line 5773
    return-void
.end method

.method private static final pigeon_newInstance$lambda$0(Lkotlin/jvm/functions/Function1;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 5
    .param p0, "$callback"    # Lkotlin/jvm/functions/Function1;
    .param p1, "$channelName"    # Ljava/lang/String;
    .param p2, "it"    # Ljava/lang/Object;

    .line 5808
    instance-of v0, p2, Ljava/util/List;

    if-eqz v0, :cond_1

    .line 5809
    move-object v0, p2

    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    .line 5810
    nop

    .line 5811
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    new-instance v0, Lio/flutter/plugins/camerax/CameraXError;

    move-object v2, p2

    check-cast v2, Ljava/util/List;

    const/4 v3, 0x0

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    const-string v3, "null cannot be cast to non-null type kotlin.String"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Ljava/lang/String;

    move-object v4, p2

    check-cast v4, Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/String;

    move-object v3, p2

    check-cast v3, Ljava/util/List;

    const/4 v4, 0x2

    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-direct {v0, v2, v1, v3}, Lio/flutter/plugins/camerax/CameraXError;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    check-cast v0, Ljava/lang/Throwable;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->box-impl(Ljava/lang/Object;)Lkotlin/Result;

    move-result-object v0

    .line 5810
    invoke-interface {p0, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 5813
    :cond_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->box-impl(Ljava/lang/Object;)Lkotlin/Result;

    move-result-object v0

    invoke-interface {p0, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 5816
    :cond_1
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    sget-object v0, Lio/flutter/plugins/camerax/CameraXLibraryPigeonUtils;->INSTANCE:Lio/flutter/plugins/camerax/CameraXLibraryPigeonUtils;

    invoke-virtual {v0, p1}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonUtils;->createConnectionError(Ljava/lang/String;)Lio/flutter/plugins/camerax/CameraXError;

    move-result-object v0

    check-cast v0, Ljava/lang/Throwable;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->box-impl(Ljava/lang/Object;)Lkotlin/Result;

    move-result-object v0

    invoke-interface {p0, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5818
    :goto_0
    return-void
.end method


# virtual methods
.method public abstract buffer(Landroidx/camera/core/ImageProxy$PlaneProxy;)[B
.end method

.method public getPigeonRegistrar()Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;
    .locals 1

    .line 5774
    iget-object v0, p0, Lio/flutter/plugins/camerax/PigeonApiPlaneProxy;->pigeonRegistrar:Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;

    return-object v0
.end method

.method public final pigeon_newInstance(Landroidx/camera/core/ImageProxy$PlaneProxy;Lkotlin/jvm/functions/Function1;)V
    .locals 16
    .param p1, "pigeon_instanceArg"    # Landroidx/camera/core/ImageProxy$PlaneProxy;
    .param p2, "callback"    # Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/camera/core/ImageProxy$PlaneProxy;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lkotlin/Result<",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    const-string v2, "pigeon_instanceArg"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "callback"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 5791
    invoke-virtual/range {p0 .. p0}, Lio/flutter/plugins/camerax/PigeonApiPlaneProxy;->getPigeonRegistrar()Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;

    move-result-object v2

    invoke-virtual {v2}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;->getIgnoreCallsToDart()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 5792
    nop

    .line 5793
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 5794
    new-instance v2, Lio/flutter/plugins/camerax/CameraXError;

    const-string v3, "Calls to Dart are being ignored."

    const-string v4, ""

    const-string v5, "ignore-calls-error"

    invoke-direct {v2, v5, v3, v4}, Lio/flutter/plugins/camerax/CameraXError;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    check-cast v2, Ljava/lang/Throwable;

    .line 5793
    invoke-static {v2}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lkotlin/Result;->box-impl(Ljava/lang/Object;)Lkotlin/Result;

    move-result-object v2

    .line 5792
    invoke-interface {v1, v2}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 5795
    :cond_0
    invoke-virtual/range {p0 .. p0}, Lio/flutter/plugins/camerax/PigeonApiPlaneProxy;->getPigeonRegistrar()Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;

    move-result-object v2

    invoke-virtual {v2}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;->getInstanceManager()Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;

    move-result-object v2

    invoke-virtual {v2, v0}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;->containsInstance(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 5796
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lkotlin/Result;->box-impl(Ljava/lang/Object;)Lkotlin/Result;

    move-result-object v2

    invoke-interface {v1, v2}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 5799
    :cond_1
    invoke-virtual/range {p0 .. p0}, Lio/flutter/plugins/camerax/PigeonApiPlaneProxy;->getPigeonRegistrar()Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;

    move-result-object v2

    invoke-virtual {v2}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;->getInstanceManager()Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;

    move-result-object v2

    invoke-virtual {v2, v0}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;->addHostCreatedInstance(Ljava/lang/Object;)J

    move-result-wide v2

    .line 5798
    nop

    .line 5800
    .local v2, "pigeon_identifierArg":J
    invoke-virtual/range {p0 .. p1}, Lio/flutter/plugins/camerax/PigeonApiPlaneProxy;->buffer(Landroidx/camera/core/ImageProxy$PlaneProxy;)[B

    move-result-object v4

    .line 5801
    .local v4, "bufferArg":[B
    invoke-virtual/range {p0 .. p1}, Lio/flutter/plugins/camerax/PigeonApiPlaneProxy;->pixelStride(Landroidx/camera/core/ImageProxy$PlaneProxy;)J

    move-result-wide v5

    .line 5802
    .local v5, "pixelStrideArg":J
    invoke-virtual/range {p0 .. p1}, Lio/flutter/plugins/camerax/PigeonApiPlaneProxy;->rowStride(Landroidx/camera/core/ImageProxy$PlaneProxy;)J

    move-result-wide v7

    .line 5803
    .local v7, "rowStrideArg":J
    invoke-virtual/range {p0 .. p0}, Lio/flutter/plugins/camerax/PigeonApiPlaneProxy;->getPigeonRegistrar()Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;

    move-result-object v9

    invoke-virtual {v9}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;->getBinaryMessenger()Lio/flutter/plugin/common/BinaryMessenger;

    move-result-object v9

    .line 5804
    .local v9, "binaryMessenger":Lio/flutter/plugin/common/BinaryMessenger;
    invoke-virtual/range {p0 .. p0}, Lio/flutter/plugins/camerax/PigeonApiPlaneProxy;->getPigeonRegistrar()Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;

    move-result-object v10

    invoke-virtual {v10}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;->getCodec()Lio/flutter/plugin/common/MessageCodec;

    move-result-object v10

    .line 5805
    .local v10, "codec":Lio/flutter/plugin/common/MessageCodec;
    const-string v11, "dev.flutter.pigeon.camera_android_camerax.PlaneProxy.pigeon_newInstance"

    .line 5806
    .local v11, "channelName":Ljava/lang/String;
    new-instance v12, Lio/flutter/plugin/common/BasicMessageChannel;

    invoke-direct {v12, v9, v11, v10}, Lio/flutter/plugin/common/BasicMessageChannel;-><init>(Lio/flutter/plugin/common/BinaryMessenger;Ljava/lang/String;Lio/flutter/plugin/common/MessageCodec;)V

    .line 5807
    .local v12, "channel":Lio/flutter/plugin/common/BasicMessageChannel;
    const/4 v13, 0x4

    new-array v13, v13, [Ljava/io/Serializable;

    const/4 v14, 0x0

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    aput-object v15, v13, v14

    const/4 v14, 0x1

    aput-object v4, v13, v14

    const/4 v14, 0x2

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    aput-object v15, v13, v14

    const/4 v14, 0x3

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    aput-object v15, v13, v14

    invoke-static {v13}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v13

    new-instance v14, Lio/flutter/plugins/camerax/PigeonApiPlaneProxy$$ExternalSyntheticLambda0;

    invoke-direct {v14, v1, v11}, Lio/flutter/plugins/camerax/PigeonApiPlaneProxy$$ExternalSyntheticLambda0;-><init>(Lkotlin/jvm/functions/Function1;Ljava/lang/String;)V

    invoke-virtual {v12, v13, v14}, Lio/flutter/plugin/common/BasicMessageChannel;->send(Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V

    .line 5820
    .end local v2    # "pigeon_identifierArg":J
    .end local v4    # "bufferArg":[B
    .end local v5    # "pixelStrideArg":J
    .end local v7    # "rowStrideArg":J
    .end local v9    # "binaryMessenger":Lio/flutter/plugin/common/BinaryMessenger;
    .end local v10    # "codec":Lio/flutter/plugin/common/MessageCodec;
    .end local v11    # "channelName":Ljava/lang/String;
    .end local v12    # "channel":Lio/flutter/plugin/common/BasicMessageChannel;
    :goto_0
    return-void
.end method

.method public abstract pixelStride(Landroidx/camera/core/ImageProxy$PlaneProxy;)J
.end method

.method public abstract rowStride(Landroidx/camera/core/ImageProxy$PlaneProxy;)J
.end method
