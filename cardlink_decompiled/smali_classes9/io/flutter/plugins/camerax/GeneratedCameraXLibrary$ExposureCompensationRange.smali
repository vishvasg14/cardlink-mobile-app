.class public final Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ExposureCompensationRange;
.super Ljava/lang/Object;
.source "GeneratedCameraXLibrary.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/flutter/plugins/camerax/GeneratedCameraXLibrary;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ExposureCompensationRange"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ExposureCompensationRange$Builder;
    }
.end annotation


# instance fields
.field private maxCompensation:Ljava/lang/Long;

.field private minCompensation:Ljava/lang/Long;


# direct methods
.method constructor <init>()V
    .locals 0

    .line 470
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static fromList(Ljava/util/ArrayList;)Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ExposureCompensationRange;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Object;",
            ">;)",
            "Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ExposureCompensationRange;"
        }
    .end annotation

    .line 505
    .local p0, "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    new-instance v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ExposureCompensationRange;

    invoke-direct {v0}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ExposureCompensationRange;-><init>()V

    .line 506
    .local v0, "pigeonResult":Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ExposureCompensationRange;
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    .line 507
    .local v1, "minCompensation":Ljava/lang/Object;
    nop

    .line 508
    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 509
    move-object v3, v2

    goto :goto_1

    .line 510
    :cond_0
    instance-of v3, v1, Ljava/lang/Integer;

    if-eqz v3, :cond_1

    .line 511
    move-object v3, v1

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    int-to-long v3, v3

    goto :goto_0

    .line 512
    :cond_1
    move-object v3, v1

    check-cast v3, Ljava/lang/Long;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    .line 510
    :goto_0
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    .line 507
    :goto_1
    invoke-virtual {v0, v3}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ExposureCompensationRange;->setMinCompensation(Ljava/lang/Long;)V

    .line 513
    const/4 v3, 0x1

    invoke-virtual {p0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    .line 514
    .local v3, "maxCompensation":Ljava/lang/Object;
    nop

    .line 515
    if-nez v3, :cond_2

    .line 516
    goto :goto_3

    .line 517
    :cond_2
    instance-of v2, v3, Ljava/lang/Integer;

    if-eqz v2, :cond_3

    .line 518
    move-object v2, v3

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    int-to-long v4, v2

    goto :goto_2

    .line 519
    :cond_3
    move-object v2, v3

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    .line 517
    :goto_2
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    .line 514
    :goto_3
    invoke-virtual {v0, v2}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ExposureCompensationRange;->setMaxCompensation(Ljava/lang/Long;)V

    .line 520
    return-object v0
.end method


# virtual methods
.method public getMaxCompensation()Ljava/lang/Long;
    .locals 1

    .line 459
    iget-object v0, p0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ExposureCompensationRange;->maxCompensation:Ljava/lang/Long;

    return-object v0
.end method

.method public getMinCompensation()Ljava/lang/Long;
    .locals 1

    .line 446
    iget-object v0, p0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ExposureCompensationRange;->minCompensation:Ljava/lang/Long;

    return-object v0
.end method

.method public setMaxCompensation(Ljava/lang/Long;)V
    .locals 2
    .param p1, "setterArg"    # Ljava/lang/Long;

    .line 463
    if-eqz p1, :cond_0

    .line 466
    iput-object p1, p0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ExposureCompensationRange;->maxCompensation:Ljava/lang/Long;

    .line 467
    return-void

    .line 464
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Nonnull field \"maxCompensation\" is null."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setMinCompensation(Ljava/lang/Long;)V
    .locals 2
    .param p1, "setterArg"    # Ljava/lang/Long;

    .line 450
    if-eqz p1, :cond_0

    .line 453
    iput-object p1, p0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ExposureCompensationRange;->minCompensation:Ljava/lang/Long;

    .line 454
    return-void

    .line 451
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Nonnull field \"minCompensation\" is null."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method toList()Ljava/util/ArrayList;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 498
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 499
    .local v0, "toListResult":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    iget-object v1, p0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ExposureCompensationRange;->minCompensation:Ljava/lang/Long;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 500
    iget-object v1, p0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ExposureCompensationRange;->maxCompensation:Ljava/lang/Long;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 501
    return-object v0
.end method
