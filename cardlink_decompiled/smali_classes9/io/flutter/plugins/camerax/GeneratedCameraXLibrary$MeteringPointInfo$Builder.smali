.class public final Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$MeteringPointInfo$Builder;
.super Ljava/lang/Object;
.source "GeneratedCameraXLibrary.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$MeteringPointInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private meteringMode:Ljava/lang/Long;

.field private meteringPointId:Ljava/lang/Long;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 664
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public build()Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$MeteringPointInfo;
    .locals 2

    .line 681
    new-instance v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$MeteringPointInfo;

    invoke-direct {v0}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$MeteringPointInfo;-><init>()V

    .line 682
    .local v0, "pigeonReturn":Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$MeteringPointInfo;
    iget-object v1, p0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$MeteringPointInfo$Builder;->meteringPointId:Ljava/lang/Long;

    invoke-virtual {v0, v1}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$MeteringPointInfo;->setMeteringPointId(Ljava/lang/Long;)V

    .line 683
    iget-object v1, p0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$MeteringPointInfo$Builder;->meteringMode:Ljava/lang/Long;

    invoke-virtual {v0, v1}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$MeteringPointInfo;->setMeteringMode(Ljava/lang/Long;)V

    .line 684
    return-object v0
.end method

.method public setMeteringMode(Ljava/lang/Long;)Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$MeteringPointInfo$Builder;
    .locals 0
    .param p1, "setterArg"    # Ljava/lang/Long;

    .line 676
    iput-object p1, p0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$MeteringPointInfo$Builder;->meteringMode:Ljava/lang/Long;

    .line 677
    return-object p0
.end method

.method public setMeteringPointId(Ljava/lang/Long;)Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$MeteringPointInfo$Builder;
    .locals 0
    .param p1, "setterArg"    # Ljava/lang/Long;

    .line 669
    iput-object p1, p0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$MeteringPointInfo$Builder;->meteringPointId:Ljava/lang/Long;

    .line 670
    return-object p0
.end method
