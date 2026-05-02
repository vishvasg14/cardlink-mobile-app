.class Lio/flutter/plugins/camerax/Camera2CameraControlProxyApi$1;
.super Ljava/lang/Object;
.source "Camera2CameraControlProxyApi.java"

# interfaces
.implements Lcom/google/common/util/concurrent/FutureCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/flutter/plugins/camerax/Camera2CameraControlProxyApi;->addCaptureRequestOptions(Landroidx/camera/camera2/interop/Camera2CameraControl;Landroidx/camera/camera2/interop/CaptureRequestOptions;Lkotlin/jvm/functions/Function1;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/common/util/concurrent/FutureCallback<",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lio/flutter/plugins/camerax/Camera2CameraControlProxyApi;

.field final synthetic val$callback:Lkotlin/jvm/functions/Function1;


# direct methods
.method constructor <init>(Lio/flutter/plugins/camerax/Camera2CameraControlProxyApi;Lkotlin/jvm/functions/Function1;)V
    .locals 0
    .param p1, "this$0"    # Lio/flutter/plugins/camerax/Camera2CameraControlProxyApi;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 54
    iput-object p1, p0, Lio/flutter/plugins/camerax/Camera2CameraControlProxyApi$1;->this$0:Lio/flutter/plugins/camerax/Camera2CameraControlProxyApi;

    iput-object p2, p0, Lio/flutter/plugins/camerax/Camera2CameraControlProxyApi$1;->val$callback:Lkotlin/jvm/functions/Function1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Ljava/lang/Throwable;)V
    .locals 1
    .param p1, "t"    # Ljava/lang/Throwable;

    .line 62
    iget-object v0, p0, Lio/flutter/plugins/camerax/Camera2CameraControlProxyApi$1;->val$callback:Lkotlin/jvm/functions/Function1;

    invoke-static {p1, v0}, Lio/flutter/plugins/camerax/ResultCompat;->failure(Ljava/lang/Throwable;Ljava/lang/Object;)V

    .line 63
    return-void
.end method

.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 54
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lio/flutter/plugins/camerax/Camera2CameraControlProxyApi$1;->onSuccess(Ljava/lang/Void;)V

    return-void
.end method

.method public onSuccess(Ljava/lang/Void;)V
    .locals 2
    .param p1, "voidResult"    # Ljava/lang/Void;

    .line 57
    const/4 v0, 0x0

    iget-object v1, p0, Lio/flutter/plugins/camerax/Camera2CameraControlProxyApi$1;->val$callback:Lkotlin/jvm/functions/Function1;

    invoke-static {v0, v1}, Lio/flutter/plugins/camerax/ResultCompat;->success(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 58
    return-void
.end method
