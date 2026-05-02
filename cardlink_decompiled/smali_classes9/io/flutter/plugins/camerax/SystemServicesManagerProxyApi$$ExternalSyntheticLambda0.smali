.class public final synthetic Lio/flutter/plugins/camerax/SystemServicesManagerProxyApi$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lio/flutter/plugins/camerax/SystemServicesManager$PermissionsResultListener;


# instance fields
.field public final synthetic f$0:Lkotlin/jvm/functions/Function1;


# direct methods
.method public synthetic constructor <init>(Lkotlin/jvm/functions/Function1;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/flutter/plugins/camerax/SystemServicesManagerProxyApi$$ExternalSyntheticLambda0;->f$0:Lkotlin/jvm/functions/Function1;

    return-void
.end method


# virtual methods
.method public final onResult(ZLio/flutter/plugins/camerax/CameraPermissionsError;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lio/flutter/plugins/camerax/SystemServicesManagerProxyApi$$ExternalSyntheticLambda0;->f$0:Lkotlin/jvm/functions/Function1;

    invoke-static {v0, p1, p2}, Lio/flutter/plugins/camerax/SystemServicesManagerProxyApi;->lambda$requestCameraPermissions$0(Lkotlin/jvm/functions/Function1;ZLio/flutter/plugins/camerax/CameraPermissionsError;)V

    return-void
.end method
