.class public final synthetic Lio/flutter/plugins/camerax/PreviewProxyApi$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroidx/camera/core/Preview$SurfaceProvider;


# instance fields
.field public final synthetic f$0:Lio/flutter/plugins/camerax/PreviewProxyApi;

.field public final synthetic f$1:Lio/flutter/view/TextureRegistry$SurfaceProducer;

.field public final synthetic f$2:Lio/flutter/plugins/camerax/SystemServicesManager;


# direct methods
.method public synthetic constructor <init>(Lio/flutter/plugins/camerax/PreviewProxyApi;Lio/flutter/view/TextureRegistry$SurfaceProducer;Lio/flutter/plugins/camerax/SystemServicesManager;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/flutter/plugins/camerax/PreviewProxyApi$$ExternalSyntheticLambda1;->f$0:Lio/flutter/plugins/camerax/PreviewProxyApi;

    iput-object p2, p0, Lio/flutter/plugins/camerax/PreviewProxyApi$$ExternalSyntheticLambda1;->f$1:Lio/flutter/view/TextureRegistry$SurfaceProducer;

    iput-object p3, p0, Lio/flutter/plugins/camerax/PreviewProxyApi$$ExternalSyntheticLambda1;->f$2:Lio/flutter/plugins/camerax/SystemServicesManager;

    return-void
.end method


# virtual methods
.method public final onSurfaceRequested(Landroidx/camera/core/SurfaceRequest;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lio/flutter/plugins/camerax/PreviewProxyApi$$ExternalSyntheticLambda1;->f$0:Lio/flutter/plugins/camerax/PreviewProxyApi;

    iget-object v1, p0, Lio/flutter/plugins/camerax/PreviewProxyApi$$ExternalSyntheticLambda1;->f$1:Lio/flutter/view/TextureRegistry$SurfaceProducer;

    iget-object v2, p0, Lio/flutter/plugins/camerax/PreviewProxyApi$$ExternalSyntheticLambda1;->f$2:Lio/flutter/plugins/camerax/SystemServicesManager;

    invoke-static {v0, v1, v2, p1}, Lio/flutter/plugins/camerax/PreviewProxyApi;->$r8$lambda$v6JH7hlCXeY-6eQ0XFQiaUmaViQ(Lio/flutter/plugins/camerax/PreviewProxyApi;Lio/flutter/view/TextureRegistry$SurfaceProducer;Lio/flutter/plugins/camerax/SystemServicesManager;Landroidx/camera/core/SurfaceRequest;)V

    return-void
.end method
