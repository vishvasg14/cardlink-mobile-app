.class public final Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraPermissionsErrorData$Builder;
.super Ljava/lang/Object;
.source "GeneratedCameraXLibrary.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraPermissionsErrorData;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private description:Ljava/lang/String;

.field private errorCode:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 301
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public build()Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraPermissionsErrorData;
    .locals 2

    .line 318
    new-instance v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraPermissionsErrorData;

    invoke-direct {v0}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraPermissionsErrorData;-><init>()V

    .line 319
    .local v0, "pigeonReturn":Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraPermissionsErrorData;
    iget-object v1, p0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraPermissionsErrorData$Builder;->errorCode:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraPermissionsErrorData;->setErrorCode(Ljava/lang/String;)V

    .line 320
    iget-object v1, p0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraPermissionsErrorData$Builder;->description:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraPermissionsErrorData;->setDescription(Ljava/lang/String;)V

    .line 321
    return-object v0
.end method

.method public setDescription(Ljava/lang/String;)Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraPermissionsErrorData$Builder;
    .locals 0
    .param p1, "setterArg"    # Ljava/lang/String;

    .line 313
    iput-object p1, p0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraPermissionsErrorData$Builder;->description:Ljava/lang/String;

    .line 314
    return-object p0
.end method

.method public setErrorCode(Ljava/lang/String;)Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraPermissionsErrorData$Builder;
    .locals 0
    .param p1, "setterArg"    # Ljava/lang/String;

    .line 306
    iput-object p1, p0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraPermissionsErrorData$Builder;->errorCode:Ljava/lang/String;

    .line 307
    return-object p0
.end method
