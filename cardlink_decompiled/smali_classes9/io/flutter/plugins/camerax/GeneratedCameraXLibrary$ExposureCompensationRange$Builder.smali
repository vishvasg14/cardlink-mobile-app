.class public final Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ExposureCompensationRange$Builder;
.super Ljava/lang/Object;
.source "GeneratedCameraXLibrary.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ExposureCompensationRange;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private maxCompensation:Ljava/lang/Long;

.field private minCompensation:Ljava/lang/Long;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 472
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public build()Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ExposureCompensationRange;
    .locals 2

    .line 489
    new-instance v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ExposureCompensationRange;

    invoke-direct {v0}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ExposureCompensationRange;-><init>()V

    .line 490
    .local v0, "pigeonReturn":Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ExposureCompensationRange;
    iget-object v1, p0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ExposureCompensationRange$Builder;->minCompensation:Ljava/lang/Long;

    invoke-virtual {v0, v1}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ExposureCompensationRange;->setMinCompensation(Ljava/lang/Long;)V

    .line 491
    iget-object v1, p0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ExposureCompensationRange$Builder;->maxCompensation:Ljava/lang/Long;

    invoke-virtual {v0, v1}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ExposureCompensationRange;->setMaxCompensation(Ljava/lang/Long;)V

    .line 492
    return-object v0
.end method

.method public setMaxCompensation(Ljava/lang/Long;)Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ExposureCompensationRange$Builder;
    .locals 0
    .param p1, "setterArg"    # Ljava/lang/Long;

    .line 484
    iput-object p1, p0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ExposureCompensationRange$Builder;->maxCompensation:Ljava/lang/Long;

    .line 485
    return-object p0
.end method

.method public setMinCompensation(Ljava/lang/Long;)Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ExposureCompensationRange$Builder;
    .locals 0
    .param p1, "setterArg"    # Ljava/lang/Long;

    .line 477
    iput-object p1, p0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ExposureCompensationRange$Builder;->minCompensation:Ljava/lang/Long;

    .line 478
    return-object p0
.end method
