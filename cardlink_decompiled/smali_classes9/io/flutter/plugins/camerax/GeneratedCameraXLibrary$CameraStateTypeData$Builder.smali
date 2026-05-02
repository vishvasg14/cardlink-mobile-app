.class public final Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateTypeData$Builder;
.super Ljava/lang/Object;
.source "GeneratedCameraXLibrary.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateTypeData;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private value:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateType;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 361
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public build()Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateTypeData;
    .locals 2

    .line 371
    new-instance v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateTypeData;

    invoke-direct {v0}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateTypeData;-><init>()V

    .line 372
    .local v0, "pigeonReturn":Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateTypeData;
    iget-object v1, p0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateTypeData$Builder;->value:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateType;

    invoke-virtual {v0, v1}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateTypeData;->setValue(Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateType;)V

    .line 373
    return-object v0
.end method

.method public setValue(Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateType;)Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateTypeData$Builder;
    .locals 0
    .param p1, "setterArg"    # Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateType;

    .line 366
    iput-object p1, p0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateTypeData$Builder;->value:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateType;

    .line 367
    return-object p0
.end method
