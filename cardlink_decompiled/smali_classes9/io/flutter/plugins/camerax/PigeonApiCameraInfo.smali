.class public abstract Lio/flutter/plugins/camerax/PigeonApiCameraInfo;
.super Ljava/lang/Object;
.source "CameraXLibrary.g.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/flutter/plugins/camerax/PigeonApiCameraInfo$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000F\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\t\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008&\u0018\u0000 \u00192\u00020\u0001:\u0001\u0019B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0010\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u000bH&J\u0010\u0010\u000c\u001a\u00020\r2\u0006\u0010\n\u001a\u00020\u000bH&J\u0010\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\n\u001a\u00020\u000bH&J\u0010\u0010\u0010\u001a\u00020\u00112\u0006\u0010\n\u001a\u00020\u000bH&J\u0010\u0010\u0012\u001a\u00020\u00112\u0006\u0010\n\u001a\u00020\u000bH&J(\u0010\u0013\u001a\u00020\u00142\u0006\u0010\u0015\u001a\u00020\u000b2\u0018\u0010\u0016\u001a\u0014\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u00140\u0018\u0012\u0004\u0012\u00020\u00140\u0017R\u0014\u0010\u0002\u001a\u00020\u0003X\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007\u00a8\u0006\u001a"
    }
    d2 = {
        "Lio/flutter/plugins/camerax/PigeonApiCameraInfo;",
        "",
        "pigeonRegistrar",
        "Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;",
        "<init>",
        "(Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;)V",
        "getPigeonRegistrar",
        "()Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;",
        "sensorRotationDegrees",
        "",
        "pigeon_instance",
        "Landroidx/camera/core/CameraInfo;",
        "lensFacing",
        "Lio/flutter/plugins/camerax/LensFacing;",
        "exposureState",
        "Landroidx/camera/core/ExposureState;",
        "getCameraState",
        "Lio/flutter/plugins/camerax/LiveDataProxyApi$LiveDataWrapper;",
        "getZoomState",
        "pigeon_newInstance",
        "",
        "pigeon_instanceArg",
        "callback",
        "Lkotlin/Function1;",
        "Lkotlin/Result;",
        "Companion",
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


# static fields
.field public static final Companion:Lio/flutter/plugins/camerax/PigeonApiCameraInfo$Companion;


# instance fields
.field private final pigeonRegistrar:Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;


# direct methods
.method public static synthetic $r8$lambda$yUKgL7aqofCZgsXl9hrMg2gQCUg(Lkotlin/jvm/functions/Function1;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lio/flutter/plugins/camerax/PigeonApiCameraInfo;->pigeon_newInstance$lambda$0(Lkotlin/jvm/functions/Function1;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lio/flutter/plugins/camerax/PigeonApiCameraInfo$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lio/flutter/plugins/camerax/PigeonApiCameraInfo$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lio/flutter/plugins/camerax/PigeonApiCameraInfo;->Companion:Lio/flutter/plugins/camerax/PigeonApiCameraInfo$Companion;

    return-void
.end method

.method public constructor <init>(Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;)V
    .locals 1
    .param p1, "pigeonRegistrar"    # Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;

    const-string v0, "pigeonRegistrar"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2174
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2176
    iput-object p1, p0, Lio/flutter/plugins/camerax/PigeonApiCameraInfo;->pigeonRegistrar:Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;

    .line 2175
    return-void
.end method

.method private static final pigeon_newInstance$lambda$0(Lkotlin/jvm/functions/Function1;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 5
    .param p0, "$callback"    # Lkotlin/jvm/functions/Function1;
    .param p1, "$channelName"    # Ljava/lang/String;
    .param p2, "it"    # Ljava/lang/Object;

    .line 2277
    instance-of v0, p2, Ljava/util/List;

    if-eqz v0, :cond_1

    .line 2278
    move-object v0, p2

    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    .line 2279
    nop

    .line 2280
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 2281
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

    .line 2280
    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->box-impl(Ljava/lang/Object;)Lkotlin/Result;

    move-result-object v0

    .line 2279
    invoke-interface {p0, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 2283
    :cond_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->box-impl(Ljava/lang/Object;)Lkotlin/Result;

    move-result-object v0

    invoke-interface {p0, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 2286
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

    .line 2288
    :goto_0
    return-void
.end method


# virtual methods
.method public abstract exposureState(Landroidx/camera/core/CameraInfo;)Landroidx/camera/core/ExposureState;
.end method

.method public abstract getCameraState(Landroidx/camera/core/CameraInfo;)Lio/flutter/plugins/camerax/LiveDataProxyApi$LiveDataWrapper;
.end method

.method public getPigeonRegistrar()Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;
    .locals 1

    .line 2176
    iget-object v0, p0, Lio/flutter/plugins/camerax/PigeonApiCameraInfo;->pigeonRegistrar:Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;

    return-object v0
.end method

.method public abstract getZoomState(Landroidx/camera/core/CameraInfo;)Lio/flutter/plugins/camerax/LiveDataProxyApi$LiveDataWrapper;
.end method

.method public abstract lensFacing(Landroidx/camera/core/CameraInfo;)Lio/flutter/plugins/camerax/LensFacing;
.end method

.method public final pigeon_newInstance(Landroidx/camera/core/CameraInfo;Lkotlin/jvm/functions/Function1;)V
    .locals 12
    .param p1, "pigeon_instanceArg"    # Landroidx/camera/core/CameraInfo;
    .param p2, "callback"    # Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/camera/core/CameraInfo;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lkotlin/Result<",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string v0, "pigeon_instanceArg"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "callback"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2259
    invoke-virtual {p0}, Lio/flutter/plugins/camerax/PigeonApiCameraInfo;->getPigeonRegistrar()Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;

    move-result-object v0

    invoke-virtual {v0}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;->getIgnoreCallsToDart()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2260
    nop

    .line 2261
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 2262
    new-instance v0, Lio/flutter/plugins/camerax/CameraXError;

    const-string v1, "Calls to Dart are being ignored."

    const-string v2, ""

    const-string v3, "ignore-calls-error"

    invoke-direct {v0, v3, v1, v2}, Lio/flutter/plugins/camerax/CameraXError;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    check-cast v0, Ljava/lang/Throwable;

    .line 2261
    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->box-impl(Ljava/lang/Object;)Lkotlin/Result;

    move-result-object v0

    .line 2260
    invoke-interface {p2, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 2263
    :cond_0
    invoke-virtual {p0}, Lio/flutter/plugins/camerax/PigeonApiCameraInfo;->getPigeonRegistrar()Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;

    move-result-object v0

    invoke-virtual {v0}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;->getInstanceManager()Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;->containsInstance(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2264
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->box-impl(Ljava/lang/Object;)Lkotlin/Result;

    move-result-object v0

    invoke-interface {p2, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 2267
    :cond_1
    invoke-virtual {p0}, Lio/flutter/plugins/camerax/PigeonApiCameraInfo;->getPigeonRegistrar()Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;

    move-result-object v0

    invoke-virtual {v0}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;->getInstanceManager()Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;->addHostCreatedInstance(Ljava/lang/Object;)J

    move-result-wide v0

    .line 2266
    nop

    .line 2268
    .local v0, "pigeon_identifierArg":J
    invoke-virtual {p0, p1}, Lio/flutter/plugins/camerax/PigeonApiCameraInfo;->sensorRotationDegrees(Landroidx/camera/core/CameraInfo;)J

    move-result-wide v2

    .line 2269
    .local v2, "sensorRotationDegreesArg":J
    invoke-virtual {p0, p1}, Lio/flutter/plugins/camerax/PigeonApiCameraInfo;->lensFacing(Landroidx/camera/core/CameraInfo;)Lio/flutter/plugins/camerax/LensFacing;

    move-result-object v4

    .line 2270
    .local v4, "lensFacingArg":Lio/flutter/plugins/camerax/LensFacing;
    invoke-virtual {p0, p1}, Lio/flutter/plugins/camerax/PigeonApiCameraInfo;->exposureState(Landroidx/camera/core/CameraInfo;)Landroidx/camera/core/ExposureState;

    move-result-object v5

    .line 2271
    .local v5, "exposureStateArg":Landroidx/camera/core/ExposureState;
    invoke-virtual {p0}, Lio/flutter/plugins/camerax/PigeonApiCameraInfo;->getPigeonRegistrar()Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;

    move-result-object v6

    invoke-virtual {v6}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;->getBinaryMessenger()Lio/flutter/plugin/common/BinaryMessenger;

    move-result-object v6

    .line 2272
    .local v6, "binaryMessenger":Lio/flutter/plugin/common/BinaryMessenger;
    invoke-virtual {p0}, Lio/flutter/plugins/camerax/PigeonApiCameraInfo;->getPigeonRegistrar()Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;

    move-result-object v7

    invoke-virtual {v7}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;->getCodec()Lio/flutter/plugin/common/MessageCodec;

    move-result-object v7

    .line 2273
    .local v7, "codec":Lio/flutter/plugin/common/MessageCodec;
    const-string v8, "dev.flutter.pigeon.camera_android_camerax.CameraInfo.pigeon_newInstance"

    .line 2274
    .local v8, "channelName":Ljava/lang/String;
    new-instance v9, Lio/flutter/plugin/common/BasicMessageChannel;

    invoke-direct {v9, v6, v8, v7}, Lio/flutter/plugin/common/BasicMessageChannel;-><init>(Lio/flutter/plugin/common/BinaryMessenger;Ljava/lang/String;Lio/flutter/plugin/common/MessageCodec;)V

    .line 2275
    .local v9, "channel":Lio/flutter/plugin/common/BasicMessageChannel;
    nop

    .line 2276
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    filled-new-array {v10, v11, v4, v5}, [Ljava/lang/Object;

    move-result-object v10

    invoke-static {v10}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v10

    .line 2275
    new-instance v11, Lio/flutter/plugins/camerax/PigeonApiCameraInfo$$ExternalSyntheticLambda0;

    invoke-direct {v11, p2, v8}, Lio/flutter/plugins/camerax/PigeonApiCameraInfo$$ExternalSyntheticLambda0;-><init>(Lkotlin/jvm/functions/Function1;Ljava/lang/String;)V

    invoke-virtual {v9, v10, v11}, Lio/flutter/plugin/common/BasicMessageChannel;->send(Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V

    .line 2290
    .end local v0    # "pigeon_identifierArg":J
    .end local v2    # "sensorRotationDegreesArg":J
    .end local v4    # "lensFacingArg":Lio/flutter/plugins/camerax/LensFacing;
    .end local v5    # "exposureStateArg":Landroidx/camera/core/ExposureState;
    .end local v6    # "binaryMessenger":Lio/flutter/plugin/common/BinaryMessenger;
    .end local v7    # "codec":Lio/flutter/plugin/common/MessageCodec;
    .end local v8    # "channelName":Ljava/lang/String;
    .end local v9    # "channel":Lio/flutter/plugin/common/BasicMessageChannel;
    :goto_0
    return-void
.end method

.method public abstract sensorRotationDegrees(Landroidx/camera/core/CameraInfo;)J
.end method
