.class public final synthetic Lio/flutter/plugins/camerax/PendingRecordingProxyApi$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroidx/core/util/Consumer;


# instance fields
.field public final synthetic f$0:Lio/flutter/plugins/camerax/VideoRecordEventListener;


# direct methods
.method public synthetic constructor <init>(Lio/flutter/plugins/camerax/VideoRecordEventListener;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/flutter/plugins/camerax/PendingRecordingProxyApi$$ExternalSyntheticLambda0;->f$0:Lio/flutter/plugins/camerax/VideoRecordEventListener;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lio/flutter/plugins/camerax/PendingRecordingProxyApi$$ExternalSyntheticLambda0;->f$0:Lio/flutter/plugins/camerax/VideoRecordEventListener;

    check-cast p1, Landroidx/camera/video/VideoRecordEvent;

    invoke-interface {v0, p1}, Lio/flutter/plugins/camerax/VideoRecordEventListener;->onEvent(Landroidx/camera/video/VideoRecordEvent;)V

    return-void
.end method
