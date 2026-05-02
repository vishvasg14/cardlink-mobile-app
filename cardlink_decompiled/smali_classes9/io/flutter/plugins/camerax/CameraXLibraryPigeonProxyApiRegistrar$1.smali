.class public final Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar$1;
.super Ljava/lang/Object;
.source "CameraXLibrary.g.kt"

# interfaces
.implements Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager$PigeonFinalizationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;-><init>(Lio/flutter/plugin/common/BinaryMessenger;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0017\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\t\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016\u00a8\u0006\u0006"
    }
    d2 = {
        "io/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar$1",
        "Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager$PigeonFinalizationListener;",
        "onFinalize",
        "",
        "identifier",
        "",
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
.field final synthetic $api:Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManagerApi;


# direct methods
.method public static synthetic $r8$lambda$CrF0GCwD3Lrg7ypaawibbgngG2E(JLkotlin/Result;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar$1;->onFinalize$lambda$0(JLkotlin/Result;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>(Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManagerApi;)V
    .locals 0
    .param p1, "$api"    # Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManagerApi;

    iput-object p1, p0, Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar$1;->$api:Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManagerApi;

    .line 398
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final onFinalize$lambda$0(JLkotlin/Result;)Lkotlin/Unit;
    .locals 2
    .param p0, "$identifier"    # J
    .param p2, "it"    # Lkotlin/Result;

    .line 401
    invoke-virtual {p2}, Lkotlin/Result;->unbox-impl()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 403
    nop

    .line 404
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Failed to remove Dart strong reference with identifier: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 402
    const-string v1, "PigeonProxyApiRegistrar"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 406
    :cond_0
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method


# virtual methods
.method public onFinalize(J)V
    .locals 2
    .param p1, "identifier"    # J

    .line 400
    iget-object v0, p0, Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar$1;->$api:Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManagerApi;

    new-instance v1, Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar$1$$ExternalSyntheticLambda0;

    invoke-direct {v1, p1, p2}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar$1$$ExternalSyntheticLambda0;-><init>(J)V

    invoke-virtual {v0, p1, p2, v1}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManagerApi;->removeStrongReference(JLkotlin/jvm/functions/Function1;)V

    .line 407
    return-void
.end method
