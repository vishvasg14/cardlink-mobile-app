.class public final synthetic Lio/flutter/plugins/camerax/CameraSelectorProxyApi$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroidx/camera/core/CameraFilter;


# instance fields
.field public final synthetic f$0:Landroidx/camera/core/CameraInfo;


# direct methods
.method public synthetic constructor <init>(Landroidx/camera/core/CameraInfo;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/flutter/plugins/camerax/CameraSelectorProxyApi$$ExternalSyntheticLambda0;->f$0:Landroidx/camera/core/CameraInfo;

    return-void
.end method


# virtual methods
.method public final filter(Ljava/util/List;)Ljava/util/List;
    .locals 1

    .line 0
    iget-object v0, p0, Lio/flutter/plugins/camerax/CameraSelectorProxyApi$$ExternalSyntheticLambda0;->f$0:Landroidx/camera/core/CameraInfo;

    invoke-static {v0, p1}, Lio/flutter/plugins/camerax/CameraSelectorProxyApi;->lambda$pigeon_defaultConstructor$0(Landroidx/camera/core/CameraInfo;Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method
