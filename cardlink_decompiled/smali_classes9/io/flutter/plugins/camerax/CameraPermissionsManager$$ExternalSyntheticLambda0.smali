.class public final synthetic Lio/flutter/plugins/camerax/CameraPermissionsManager$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lio/flutter/plugins/camerax/CameraPermissionsManager$ResultCallback;


# instance fields
.field public final synthetic f$0:Lio/flutter/plugins/camerax/CameraPermissionsManager;

.field public final synthetic f$1:Lio/flutter/plugins/camerax/CameraPermissionsManager$ResultCallback;


# direct methods
.method public synthetic constructor <init>(Lio/flutter/plugins/camerax/CameraPermissionsManager;Lio/flutter/plugins/camerax/CameraPermissionsManager$ResultCallback;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/flutter/plugins/camerax/CameraPermissionsManager$$ExternalSyntheticLambda0;->f$0:Lio/flutter/plugins/camerax/CameraPermissionsManager;

    iput-object p2, p0, Lio/flutter/plugins/camerax/CameraPermissionsManager$$ExternalSyntheticLambda0;->f$1:Lio/flutter/plugins/camerax/CameraPermissionsManager$ResultCallback;

    return-void
.end method


# virtual methods
.method public final onResult(Lio/flutter/plugins/camerax/CameraPermissionsError;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lio/flutter/plugins/camerax/CameraPermissionsManager$$ExternalSyntheticLambda0;->f$0:Lio/flutter/plugins/camerax/CameraPermissionsManager;

    iget-object v1, p0, Lio/flutter/plugins/camerax/CameraPermissionsManager$$ExternalSyntheticLambda0;->f$1:Lio/flutter/plugins/camerax/CameraPermissionsManager$ResultCallback;

    invoke-static {v0, v1, p1}, Lio/flutter/plugins/camerax/CameraPermissionsManager;->$r8$lambda$n4jL1n4tZLTjsFIOat6jlehG0FM(Lio/flutter/plugins/camerax/CameraPermissionsManager;Lio/flutter/plugins/camerax/CameraPermissionsManager$ResultCallback;Lio/flutter/plugins/camerax/CameraPermissionsError;)V

    return-void
.end method
