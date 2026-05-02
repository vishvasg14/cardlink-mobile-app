.class public abstract Lio/flutter/plugins/camerax/SystemServicesManager;
.super Ljava/lang/Object;
.source "SystemServicesManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/flutter/plugins/camerax/SystemServicesManager$PermissionsResultListener;
    }
.end annotation


# instance fields
.field private final cameraPermissionsManager:Lio/flutter/plugins/camerax/CameraPermissionsManager;


# direct methods
.method protected constructor <init>(Lio/flutter/plugins/camerax/CameraPermissionsManager;)V
    .locals 0
    .param p1, "cameraPermissionsManager"    # Lio/flutter/plugins/camerax/CameraPermissionsManager;

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    iput-object p1, p0, Lio/flutter/plugins/camerax/SystemServicesManager;->cameraPermissionsManager:Lio/flutter/plugins/camerax/CameraPermissionsManager;

    .line 25
    return-void
.end method

.method static synthetic lambda$requestCameraPermissions$0(Lio/flutter/plugins/camerax/SystemServicesManager$PermissionsResultListener;Lio/flutter/plugins/camerax/CameraPermissionsError;)V
    .locals 1
    .param p0, "listener"    # Lio/flutter/plugins/camerax/SystemServicesManager$PermissionsResultListener;
    .param p1, "error"    # Lio/flutter/plugins/camerax/CameraPermissionsError;

    .line 51
    if-nez p1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-interface {p0, v0, p1}, Lio/flutter/plugins/camerax/SystemServicesManager$PermissionsResultListener;->onResult(ZLio/flutter/plugins/camerax/CameraPermissionsError;)V

    return-void
.end method


# virtual methods
.method abstract getContext()Landroid/content/Context;
.end method

.method abstract getPermissionsRegistry()Lio/flutter/plugins/camerax/CameraPermissionsManager$PermissionsRegistry;
.end method

.method public getTempFilePath(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p1, "prefix"    # Ljava/lang/String;
    .param p2, "suffix"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 57
    invoke-virtual {p0}, Lio/flutter/plugins/camerax/SystemServicesManager;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v0

    invoke-static {p1, p2, v0}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    .line 58
    .local v0, "path":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method abstract onCameraError(Ljava/lang/String;)V
.end method

.method public requestCameraPermissions(Ljava/lang/Boolean;Lio/flutter/plugins/camerax/SystemServicesManager$PermissionsResultListener;)V
    .locals 5
    .param p1, "enableAudio"    # Ljava/lang/Boolean;
    .param p2, "listener"    # Lio/flutter/plugins/camerax/SystemServicesManager$PermissionsResultListener;

    .line 43
    invoke-virtual {p0}, Lio/flutter/plugins/camerax/SystemServicesManager;->getContext()Landroid/content/Context;

    move-result-object v0

    instance-of v0, v0, Landroid/app/Activity;

    if-eqz v0, :cond_0

    .line 47
    iget-object v0, p0, Lio/flutter/plugins/camerax/SystemServicesManager;->cameraPermissionsManager:Lio/flutter/plugins/camerax/CameraPermissionsManager;

    .line 48
    invoke-virtual {p0}, Lio/flutter/plugins/camerax/SystemServicesManager;->getContext()Landroid/content/Context;

    move-result-object v1

    check-cast v1, Landroid/app/Activity;

    .line 49
    invoke-virtual {p0}, Lio/flutter/plugins/camerax/SystemServicesManager;->getPermissionsRegistry()Lio/flutter/plugins/camerax/CameraPermissionsManager$PermissionsRegistry;

    move-result-object v2

    .line 50
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    new-instance v4, Lio/flutter/plugins/camerax/SystemServicesManager$$ExternalSyntheticLambda0;

    invoke-direct {v4, p2}, Lio/flutter/plugins/camerax/SystemServicesManager$$ExternalSyntheticLambda0;-><init>(Lio/flutter/plugins/camerax/SystemServicesManager$PermissionsResultListener;)V

    .line 47
    invoke-virtual {v0, v1, v2, v3, v4}, Lio/flutter/plugins/camerax/CameraPermissionsManager;->requestPermissions(Landroid/app/Activity;Lio/flutter/plugins/camerax/CameraPermissionsManager$PermissionsRegistry;ZLio/flutter/plugins/camerax/CameraPermissionsManager$ResultCallback;)V

    .line 52
    return-void

    .line 44
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Activity must be set to request camera permissions."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
