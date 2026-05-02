.class public final Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataSupportedTypeData$Builder;
.super Ljava/lang/Object;
.source "GeneratedCameraXLibrary.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataSupportedTypeData;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private value:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataSupportedType;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 410
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public build()Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataSupportedTypeData;
    .locals 2

    .line 420
    new-instance v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataSupportedTypeData;

    invoke-direct {v0}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataSupportedTypeData;-><init>()V

    .line 421
    .local v0, "pigeonReturn":Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataSupportedTypeData;
    iget-object v1, p0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataSupportedTypeData$Builder;->value:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataSupportedType;

    invoke-virtual {v0, v1}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataSupportedTypeData;->setValue(Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataSupportedType;)V

    .line 422
    return-object v0
.end method

.method public setValue(Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataSupportedType;)Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataSupportedTypeData$Builder;
    .locals 0
    .param p1, "setterArg"    # Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataSupportedType;

    .line 415
    iput-object p1, p0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataSupportedTypeData$Builder;->value:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataSupportedType;

    .line 416
    return-object p0
.end method
