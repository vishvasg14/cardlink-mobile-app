.class final Lio/flutter/plugins/camerax/CameraPermissionsManager$CameraRequestPermissionsListener;
.super Ljava/lang/Object;
.source "CameraPermissionsManager.java"

# interfaces
.implements Lio/flutter/plugin/common/PluginRegistry$RequestPermissionsResultListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/flutter/plugins/camerax/CameraPermissionsManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "CameraRequestPermissionsListener"
.end annotation


# instance fields
.field alreadyCalled:Z

.field final callback:Lio/flutter/plugins/camerax/CameraPermissionsManager$ResultCallback;


# direct methods
.method constructor <init>(Lio/flutter/plugins/camerax/CameraPermissionsManager$ResultCallback;)V
    .locals 1
    .param p1, "callback"    # Lio/flutter/plugins/camerax/CameraPermissionsManager$ResultCallback;

    .line 98
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 93
    const/4 v0, 0x0

    iput-boolean v0, p0, Lio/flutter/plugins/camerax/CameraPermissionsManager$CameraRequestPermissionsListener;->alreadyCalled:Z

    .line 99
    iput-object p1, p0, Lio/flutter/plugins/camerax/CameraPermissionsManager$CameraRequestPermissionsListener;->callback:Lio/flutter/plugins/camerax/CameraPermissionsManager$ResultCallback;

    .line 100
    return-void
.end method


# virtual methods
.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)Z
    .locals 5
    .param p1, "id"    # I
    .param p2, "permissions"    # [Ljava/lang/String;
    .param p3, "grantResults"    # [I

    .line 105
    iget-boolean v0, p0, Lio/flutter/plugins/camerax/CameraPermissionsManager$CameraRequestPermissionsListener;->alreadyCalled:Z

    const/4 v1, 0x0

    if-nez v0, :cond_4

    const/16 v0, 0x2644

    if-eq p1, v0, :cond_0

    goto :goto_2

    .line 109
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lio/flutter/plugins/camerax/CameraPermissionsManager$CameraRequestPermissionsListener;->alreadyCalled:Z

    .line 112
    array-length v2, p3

    if-eqz v2, :cond_3

    aget v1, p3, v1

    if-eqz v1, :cond_1

    goto :goto_0

    .line 115
    :cond_1
    array-length v1, p3

    if-le v1, v0, :cond_2

    aget v1, p3, v0

    if-eqz v1, :cond_2

    .line 116
    iget-object v1, p0, Lio/flutter/plugins/camerax/CameraPermissionsManager$CameraRequestPermissionsListener;->callback:Lio/flutter/plugins/camerax/CameraPermissionsManager$ResultCallback;

    new-instance v2, Lio/flutter/plugins/camerax/CameraPermissionsError;

    const-string v3, "AudioAccessDenied"

    const-string v4, "Audio access permission was denied."

    invoke-direct {v2, v3, v4}, Lio/flutter/plugins/camerax/CameraPermissionsError;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1, v2}, Lio/flutter/plugins/camerax/CameraPermissionsManager$ResultCallback;->onResult(Lio/flutter/plugins/camerax/CameraPermissionsError;)V

    goto :goto_1

    .line 119
    :cond_2
    iget-object v1, p0, Lio/flutter/plugins/camerax/CameraPermissionsManager$CameraRequestPermissionsListener;->callback:Lio/flutter/plugins/camerax/CameraPermissionsManager$ResultCallback;

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Lio/flutter/plugins/camerax/CameraPermissionsManager$ResultCallback;->onResult(Lio/flutter/plugins/camerax/CameraPermissionsError;)V

    goto :goto_1

    .line 113
    :cond_3
    :goto_0
    iget-object v1, p0, Lio/flutter/plugins/camerax/CameraPermissionsManager$CameraRequestPermissionsListener;->callback:Lio/flutter/plugins/camerax/CameraPermissionsManager$ResultCallback;

    new-instance v2, Lio/flutter/plugins/camerax/CameraPermissionsError;

    const-string v3, "CameraAccessDenied"

    const-string v4, "Camera access permission was denied."

    invoke-direct {v2, v3, v4}, Lio/flutter/plugins/camerax/CameraPermissionsError;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1, v2}, Lio/flutter/plugins/camerax/CameraPermissionsManager$ResultCallback;->onResult(Lio/flutter/plugins/camerax/CameraPermissionsError;)V

    .line 121
    :goto_1
    return v0

    .line 106
    :cond_4
    :goto_2
    return v1
.end method
