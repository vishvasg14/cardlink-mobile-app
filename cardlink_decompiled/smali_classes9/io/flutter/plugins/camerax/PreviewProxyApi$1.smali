.class Lio/flutter/plugins/camerax/PreviewProxyApi$1;
.super Ljava/lang/Object;
.source "PreviewProxyApi.java"

# interfaces
.implements Lio/flutter/view/TextureRegistry$SurfaceProducer$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/flutter/plugins/camerax/PreviewProxyApi;->createSurfaceProvider(Lio/flutter/view/TextureRegistry$SurfaceProducer;Lio/flutter/plugins/camerax/SystemServicesManager;)Landroidx/camera/core/Preview$SurfaceProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/flutter/plugins/camerax/PreviewProxyApi;

.field final synthetic val$request:Landroidx/camera/core/SurfaceRequest;


# direct methods
.method constructor <init>(Lio/flutter/plugins/camerax/PreviewProxyApi;Landroidx/camera/core/SurfaceRequest;)V
    .locals 0
    .param p1, "this$0"    # Lio/flutter/plugins/camerax/PreviewProxyApi;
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

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 123
    iput-object p1, p0, Lio/flutter/plugins/camerax/PreviewProxyApi$1;->this$0:Lio/flutter/plugins/camerax/PreviewProxyApi;

    iput-object p2, p0, Lio/flutter/plugins/camerax/PreviewProxyApi$1;->val$request:Landroidx/camera/core/SurfaceRequest;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSurfaceAvailable()V
    .locals 0

    .line 128
    return-void
.end method

.method public onSurfaceCleanup()V
    .locals 1

    .line 134
    iget-object v0, p0, Lio/flutter/plugins/camerax/PreviewProxyApi$1;->val$request:Landroidx/camera/core/SurfaceRequest;

    invoke-virtual {v0}, Landroidx/camera/core/SurfaceRequest;->invalidate()Z

    .line 135
    return-void
.end method
