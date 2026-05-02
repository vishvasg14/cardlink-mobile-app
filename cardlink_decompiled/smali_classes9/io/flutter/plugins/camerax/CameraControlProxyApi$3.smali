.class Lio/flutter/plugins/camerax/CameraControlProxyApi$3;
.super Ljava/lang/Object;
.source "CameraControlProxyApi.java"

# interfaces
.implements Lcom/google/common/util/concurrent/FutureCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/flutter/plugins/camerax/CameraControlProxyApi;->startFocusAndMetering(Landroidx/camera/core/CameraControl;Landroidx/camera/core/FocusMeteringAction;Lkotlin/jvm/functions/Function1;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/common/util/concurrent/FutureCallback<",
        "Landroidx/camera/core/FocusMeteringResult;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lio/flutter/plugins/camerax/CameraControlProxyApi;

.field final synthetic val$callback:Lkotlin/jvm/functions/Function1;


# direct methods
.method constructor <init>(Lio/flutter/plugins/camerax/CameraControlProxyApi;Lkotlin/jvm/functions/Function1;)V
    .locals 0
    .param p1, "this$0"    # Lio/flutter/plugins/camerax/CameraControlProxyApi;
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

    .line 99
    iput-object p1, p0, Lio/flutter/plugins/camerax/CameraControlProxyApi$3;->this$0:Lio/flutter/plugins/camerax/CameraControlProxyApi;

    iput-object p2, p0, Lio/flutter/plugins/camerax/CameraControlProxyApi$3;->val$callback:Lkotlin/jvm/functions/Function1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Ljava/lang/Throwable;)V
    .locals 2
    .param p1, "t"    # Ljava/lang/Throwable;

    .line 107
    instance-of v0, p1, Landroidx/camera/core/CameraControl$OperationCanceledException;

    if-eqz v0, :cond_0

    .line 110
    const/4 v0, 0x0

    iget-object v1, p0, Lio/flutter/plugins/camerax/CameraControlProxyApi$3;->val$callback:Lkotlin/jvm/functions/Function1;

    invoke-static {v0, v1}, Lio/flutter/plugins/camerax/ResultCompat;->success(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 111
    return-void

    .line 113
    :cond_0
    iget-object v0, p0, Lio/flutter/plugins/camerax/CameraControlProxyApi$3;->val$callback:Lkotlin/jvm/functions/Function1;

    invoke-static {p1, v0}, Lio/flutter/plugins/camerax/ResultCompat;->failure(Ljava/lang/Throwable;Ljava/lang/Object;)V

    .line 114
    return-void
.end method

.method public onSuccess(Landroidx/camera/core/FocusMeteringResult;)V
    .locals 1
    .param p1, "focusMeteringResult"    # Landroidx/camera/core/FocusMeteringResult;

    .line 102
    iget-object v0, p0, Lio/flutter/plugins/camerax/CameraControlProxyApi$3;->val$callback:Lkotlin/jvm/functions/Function1;

    invoke-static {p1, v0}, Lio/flutter/plugins/camerax/ResultCompat;->success(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 103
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

    .line 99
    check-cast p1, Landroidx/camera/core/FocusMeteringResult;

    invoke-virtual {p0, p1}, Lio/flutter/plugins/camerax/CameraControlProxyApi$3;->onSuccess(Landroidx/camera/core/FocusMeteringResult;)V

    return-void
.end method
