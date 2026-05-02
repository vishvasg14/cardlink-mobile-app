.class public final synthetic Lio/flutter/plugins/camerax/PreviewProxyApi$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroidx/core/util/Consumer;


# instance fields
.field public final synthetic f$0:Lio/flutter/plugins/camerax/PreviewProxyApi;

.field public final synthetic f$1:Landroid/view/Surface;

.field public final synthetic f$2:Lio/flutter/plugins/camerax/SystemServicesManager;


# direct methods
.method public synthetic constructor <init>(Lio/flutter/plugins/camerax/PreviewProxyApi;Landroid/view/Surface;Lio/flutter/plugins/camerax/SystemServicesManager;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/flutter/plugins/camerax/PreviewProxyApi$$ExternalSyntheticLambda0;->f$0:Lio/flutter/plugins/camerax/PreviewProxyApi;

    iput-object p2, p0, Lio/flutter/plugins/camerax/PreviewProxyApi$$ExternalSyntheticLambda0;->f$1:Landroid/view/Surface;

    iput-object p3, p0, Lio/flutter/plugins/camerax/PreviewProxyApi$$ExternalSyntheticLambda0;->f$2:Lio/flutter/plugins/camerax/SystemServicesManager;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lio/flutter/plugins/camerax/PreviewProxyApi$$ExternalSyntheticLambda0;->f$0:Lio/flutter/plugins/camerax/PreviewProxyApi;

    iget-object v1, p0, Lio/flutter/plugins/camerax/PreviewProxyApi$$ExternalSyntheticLambda0;->f$1:Landroid/view/Surface;

    iget-object v2, p0, Lio/flutter/plugins/camerax/PreviewProxyApi$$ExternalSyntheticLambda0;->f$2:Lio/flutter/plugins/camerax/SystemServicesManager;

    check-cast p1, Landroidx/camera/core/SurfaceRequest$Result;

    invoke-static {v0, v1, v2, p1}, Lio/flutter/plugins/camerax/PreviewProxyApi;->$r8$lambda$LNhFazEG3lEb8C_i9AeF9_9ysWQ(Lio/flutter/plugins/camerax/PreviewProxyApi;Landroid/view/Surface;Lio/flutter/plugins/camerax/SystemServicesManager;Landroidx/camera/core/SurfaceRequest$Result;)V

    return-void
.end method
