.class public final synthetic Lio/flutter/plugins/camerax/SystemServicesManager$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lio/flutter/plugins/camerax/CameraPermissionsManager$ResultCallback;


# instance fields
.field public final synthetic f$0:Lio/flutter/plugins/camerax/SystemServicesManager$PermissionsResultListener;


# direct methods
.method public synthetic constructor <init>(Lio/flutter/plugins/camerax/SystemServicesManager$PermissionsResultListener;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/flutter/plugins/camerax/SystemServicesManager$$ExternalSyntheticLambda0;->f$0:Lio/flutter/plugins/camerax/SystemServicesManager$PermissionsResultListener;

    return-void
.end method


# virtual methods
.method public final onResult(Lio/flutter/plugins/camerax/CameraPermissionsError;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lio/flutter/plugins/camerax/SystemServicesManager$$ExternalSyntheticLambda0;->f$0:Lio/flutter/plugins/camerax/SystemServicesManager$PermissionsResultListener;

    invoke-static {v0, p1}, Lio/flutter/plugins/camerax/SystemServicesManager;->lambda$requestCameraPermissions$0(Lio/flutter/plugins/camerax/SystemServicesManager$PermissionsResultListener;Lio/flutter/plugins/camerax/CameraPermissionsError;)V

    return-void
.end method
