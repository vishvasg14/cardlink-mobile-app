.class public final Lio/flutter/plugins/camerax/CameraPermissionsManager;
.super Ljava/lang/Object;
.source "CameraPermissionsManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/flutter/plugins/camerax/CameraPermissionsManager$ResultCallback;,
        Lio/flutter/plugins/camerax/CameraPermissionsManager$CameraRequestPermissionsListener;,
        Lio/flutter/plugins/camerax/CameraPermissionsManager$PermissionsRegistry;
    }
.end annotation


# static fields
.field private static final AUDIO_ACCESS_DENIED:Ljava/lang/String; = "AudioAccessDenied"

.field private static final AUDIO_ACCESS_DENIED_MESSAGE:Ljava/lang/String; = "Audio access permission was denied."

.field private static final CAMERA_ACCESS_DENIED:Ljava/lang/String; = "CameraAccessDenied"

.field private static final CAMERA_ACCESS_DENIED_MESSAGE:Ljava/lang/String; = "Camera access permission was denied."

.field private static final CAMERA_PERMISSIONS_REQUEST_ONGOING:Ljava/lang/String; = "CameraPermissionsRequestOngoing"

.field private static final CAMERA_PERMISSIONS_REQUEST_ONGOING_MESSAGE:Ljava/lang/String; = "Another request is ongoing and multiple requests cannot be handled at once."

.field private static final CAMERA_REQUEST_ID:I = 0x2644


# instance fields
.field ongoing:Z


# direct methods
.method public static synthetic $r8$lambda$n4jL1n4tZLTjsFIOat6jlehG0FM(Lio/flutter/plugins/camerax/CameraPermissionsManager;Lio/flutter/plugins/camerax/CameraPermissionsManager$ResultCallback;Lio/flutter/plugins/camerax/CameraPermissionsError;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lio/flutter/plugins/camerax/CameraPermissionsManager;->lambda$requestPermissions$0(Lio/flutter/plugins/camerax/CameraPermissionsManager$ResultCallback;Lio/flutter/plugins/camerax/CameraPermissionsError;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    const/4 v0, 0x0

    iput-boolean v0, p0, Lio/flutter/plugins/camerax/CameraPermissionsManager;->ongoing:Z

    return-void
.end method

.method private hasAudioPermission(Landroid/app/Activity;)Z
    .locals 1
    .param p1, "activity"    # Landroid/app/Activity;

    .line 81
    const-string v0, "android.permission.RECORD_AUDIO"

    invoke-static {p1, v0}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private hasCameraPermission(Landroid/app/Activity;)Z
    .locals 1
    .param p1, "activity"    # Landroid/app/Activity;

    .line 76
    const-string v0, "android.permission.CAMERA"

    invoke-static {p1, v0}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private synthetic lambda$requestPermissions$0(Lio/flutter/plugins/camerax/CameraPermissionsManager$ResultCallback;Lio/flutter/plugins/camerax/CameraPermissionsError;)V
    .locals 1
    .param p1, "callback"    # Lio/flutter/plugins/camerax/CameraPermissionsManager$ResultCallback;
    .param p2, "error"    # Lio/flutter/plugins/camerax/CameraPermissionsError;

    .line 59
    const/4 v0, 0x0

    iput-boolean v0, p0, Lio/flutter/plugins/camerax/CameraPermissionsManager;->ongoing:Z

    .line 60
    invoke-interface {p1, p2}, Lio/flutter/plugins/camerax/CameraPermissionsManager$ResultCallback;->onResult(Lio/flutter/plugins/camerax/CameraPermissionsError;)V

    .line 61
    return-void
.end method


# virtual methods
.method requestPermissions(Landroid/app/Activity;Lio/flutter/plugins/camerax/CameraPermissionsManager$PermissionsRegistry;ZLio/flutter/plugins/camerax/CameraPermissionsManager$ResultCallback;)V
    .locals 4
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "permissionsRegistry"    # Lio/flutter/plugins/camerax/CameraPermissionsManager$PermissionsRegistry;
    .param p3, "enableAudio"    # Z
    .param p4, "callback"    # Lio/flutter/plugins/camerax/CameraPermissionsManager$ResultCallback;

    .line 49
    iget-boolean v0, p0, Lio/flutter/plugins/camerax/CameraPermissionsManager;->ongoing:Z

    if-eqz v0, :cond_0

    .line 50
    new-instance v0, Lio/flutter/plugins/camerax/CameraPermissionsError;

    const-string v1, "CameraPermissionsRequestOngoing"

    const-string v2, "Another request is ongoing and multiple requests cannot be handled at once."

    invoke-direct {v0, v1, v2}, Lio/flutter/plugins/camerax/CameraPermissionsError;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p4, v0}, Lio/flutter/plugins/camerax/CameraPermissionsManager$ResultCallback;->onResult(Lio/flutter/plugins/camerax/CameraPermissionsError;)V

    .line 53
    return-void

    .line 55
    :cond_0
    invoke-direct {p0, p1}, Lio/flutter/plugins/camerax/CameraPermissionsManager;->hasCameraPermission(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_2

    if-eqz p3, :cond_1

    invoke-direct {p0, p1}, Lio/flutter/plugins/camerax/CameraPermissionsManager;->hasAudioPermission(Landroid/app/Activity;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    .line 71
    :cond_1
    const/4 v0, 0x0

    invoke-interface {p4, v0}, Lio/flutter/plugins/camerax/CameraPermissionsManager$ResultCallback;->onResult(Lio/flutter/plugins/camerax/CameraPermissionsError;)V

    goto :goto_2

    .line 56
    :cond_2
    :goto_0
    new-instance v0, Lio/flutter/plugins/camerax/CameraPermissionsManager$CameraRequestPermissionsListener;

    new-instance v1, Lio/flutter/plugins/camerax/CameraPermissionsManager$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p4}, Lio/flutter/plugins/camerax/CameraPermissionsManager$$ExternalSyntheticLambda0;-><init>(Lio/flutter/plugins/camerax/CameraPermissionsManager;Lio/flutter/plugins/camerax/CameraPermissionsManager$ResultCallback;)V

    invoke-direct {v0, v1}, Lio/flutter/plugins/camerax/CameraPermissionsManager$CameraRequestPermissionsListener;-><init>(Lio/flutter/plugins/camerax/CameraPermissionsManager$ResultCallback;)V

    invoke-interface {p2, v0}, Lio/flutter/plugins/camerax/CameraPermissionsManager$PermissionsRegistry;->addListener(Lio/flutter/plugin/common/PluginRegistry$RequestPermissionsResultListener;)V

    .line 62
    const/4 v0, 0x1

    iput-boolean v0, p0, Lio/flutter/plugins/camerax/CameraPermissionsManager;->ongoing:Z

    .line 63
    nop

    .line 65
    const-string v1, "android.permission.CAMERA"

    const/4 v2, 0x0

    if-eqz p3, :cond_3

    .line 66
    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/String;

    aput-object v1, v3, v2

    const-string v1, "android.permission.RECORD_AUDIO"

    aput-object v1, v3, v0

    goto :goto_1

    .line 67
    :cond_3
    new-array v3, v0, [Ljava/lang/String;

    aput-object v1, v3, v2

    :goto_1
    nop

    .line 63
    const/16 v0, 0x2644

    invoke-static {p1, v3, v0}, Landroidx/core/app/ActivityCompat;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)V

    .line 73
    :goto_2
    return-void
.end method
