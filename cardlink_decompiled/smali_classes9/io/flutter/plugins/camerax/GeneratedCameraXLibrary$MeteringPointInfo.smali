.class public final Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$MeteringPointInfo;
.super Ljava/lang/Object;
.source "GeneratedCameraXLibrary.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/flutter/plugins/camerax/GeneratedCameraXLibrary;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "MeteringPointInfo"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$MeteringPointInfo$Builder;
    }
.end annotation


# instance fields
.field private meteringMode:Ljava/lang/Long;

.field private meteringPointId:Ljava/lang/Long;


# direct methods
.method constructor <init>()V
    .locals 0

    .line 662
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static fromList(Ljava/util/ArrayList;)Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$MeteringPointInfo;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Object;",
            ">;)",
            "Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$MeteringPointInfo;"
        }
    .end annotation

    .line 697
    .local p0, "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    new-instance v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$MeteringPointInfo;

    invoke-direct {v0}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$MeteringPointInfo;-><init>()V

    .line 698
    .local v0, "pigeonResult":Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$MeteringPointInfo;
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    .line 699
    .local v1, "meteringPointId":Ljava/lang/Object;
    nop

    .line 700
    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 701
    move-object v3, v2

    goto :goto_1

    .line 702
    :cond_0
    instance-of v3, v1, Ljava/lang/Integer;

    if-eqz v3, :cond_1

    .line 703
    move-object v3, v1

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    int-to-long v3, v3

    goto :goto_0

    .line 704
    :cond_1
    move-object v3, v1

    check-cast v3, Ljava/lang/Long;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    .line 702
    :goto_0
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    .line 699
    :goto_1
    invoke-virtual {v0, v3}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$MeteringPointInfo;->setMeteringPointId(Ljava/lang/Long;)V

    .line 705
    const/4 v3, 0x1

    invoke-virtual {p0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    .line 706
    .local v3, "meteringMode":Ljava/lang/Object;
    nop

    .line 707
    if-nez v3, :cond_2

    .line 708
    goto :goto_3

    .line 709
    :cond_2
    instance-of v2, v3, Ljava/lang/Integer;

    if-eqz v2, :cond_3

    move-object v2, v3

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    int-to-long v4, v2

    goto :goto_2

    :cond_3
    move-object v2, v3

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    :goto_2
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    .line 706
    :goto_3
    invoke-virtual {v0, v2}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$MeteringPointInfo;->setMeteringMode(Ljava/lang/Long;)V

    .line 710
    return-object v0
.end method


# virtual methods
.method public getMeteringMode()Ljava/lang/Long;
    .locals 1

    .line 654
    iget-object v0, p0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$MeteringPointInfo;->meteringMode:Ljava/lang/Long;

    return-object v0
.end method

.method public getMeteringPointId()Ljava/lang/Long;
    .locals 1

    .line 636
    iget-object v0, p0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$MeteringPointInfo;->meteringPointId:Ljava/lang/Long;

    return-object v0
.end method

.method public setMeteringMode(Ljava/lang/Long;)V
    .locals 0
    .param p1, "setterArg"    # Ljava/lang/Long;

    .line 658
    iput-object p1, p0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$MeteringPointInfo;->meteringMode:Ljava/lang/Long;

    .line 659
    return-void
.end method

.method public setMeteringPointId(Ljava/lang/Long;)V
    .locals 2
    .param p1, "setterArg"    # Ljava/lang/Long;

    .line 640
    if-eqz p1, :cond_0

    .line 643
    iput-object p1, p0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$MeteringPointInfo;->meteringPointId:Ljava/lang/Long;

    .line 644
    return-void

    .line 641
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Nonnull field \"meteringPointId\" is null."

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

    .line 690
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 691
    .local v0, "toListResult":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    iget-object v1, p0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$MeteringPointInfo;->meteringPointId:Ljava/lang/Long;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 692
    iget-object v1, p0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$MeteringPointInfo;->meteringMode:Ljava/lang/Long;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 693
    return-object v0
.end method
