.class public final Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoRecordEventData$Builder;
.super Ljava/lang/Object;
.source "GeneratedCameraXLibrary.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoRecordEventData;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private value:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoRecordEvent;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 595
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public build()Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoRecordEventData;
    .locals 2

    .line 605
    new-instance v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoRecordEventData;

    invoke-direct {v0}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoRecordEventData;-><init>()V

    .line 606
    .local v0, "pigeonReturn":Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoRecordEventData;
    iget-object v1, p0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoRecordEventData$Builder;->value:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoRecordEvent;

    invoke-virtual {v0, v1}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoRecordEventData;->setValue(Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoRecordEvent;)V

    .line 607
    return-object v0
.end method

.method public setValue(Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoRecordEvent;)Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoRecordEventData$Builder;
    .locals 0
    .param p1, "setterArg"    # Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoRecordEvent;

    .line 600
    iput-object p1, p0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoRecordEventData$Builder;->value:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoRecordEvent;

    .line 601
    return-object p0
.end method
