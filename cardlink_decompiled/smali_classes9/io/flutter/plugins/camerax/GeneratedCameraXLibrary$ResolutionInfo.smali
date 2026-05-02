.class public final Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ResolutionInfo;
.super Ljava/lang/Object;
.source "GeneratedCameraXLibrary.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/flutter/plugins/camerax/GeneratedCameraXLibrary;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ResolutionInfo"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ResolutionInfo$Builder;
    }
.end annotation


# instance fields
.field private height:Ljava/lang/Long;

.field private width:Ljava/lang/Long;


# direct methods
.method constructor <init>()V
    .locals 0

    .line 222
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static fromList(Ljava/util/ArrayList;)Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ResolutionInfo;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Object;",
            ">;)",
            "Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ResolutionInfo;"
        }
    .end annotation

    .line 257
    .local p0, "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    new-instance v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ResolutionInfo;

    invoke-direct {v0}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ResolutionInfo;-><init>()V

    .line 258
    .local v0, "pigeonResult":Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ResolutionInfo;
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    .line 259
    .local v1, "width":Ljava/lang/Object;
    nop

    .line 260
    const/4 v2, 0x0

    if-nez v1, :cond_0

    move-object v3, v2

    goto :goto_1

    :cond_0
    instance-of v3, v1, Ljava/lang/Integer;

    if-eqz v3, :cond_1

    move-object v3, v1

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    int-to-long v3, v3

    goto :goto_0

    :cond_1
    move-object v3, v1

    check-cast v3, Ljava/lang/Long;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    :goto_0
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    .line 259
    :goto_1
    invoke-virtual {v0, v3}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ResolutionInfo;->setWidth(Ljava/lang/Long;)V

    .line 261
    const/4 v3, 0x1

    invoke-virtual {p0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    .line 262
    .local v3, "height":Ljava/lang/Object;
    nop

    .line 263
    if-nez v3, :cond_2

    .line 264
    goto :goto_3

    .line 265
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

    .line 262
    :goto_3
    invoke-virtual {v0, v2}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ResolutionInfo;->setHeight(Ljava/lang/Long;)V

    .line 266
    return-object v0
.end method


# virtual methods
.method public getHeight()Ljava/lang/Long;
    .locals 1

    .line 211
    iget-object v0, p0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ResolutionInfo;->height:Ljava/lang/Long;

    return-object v0
.end method

.method public getWidth()Ljava/lang/Long;
    .locals 1

    .line 198
    iget-object v0, p0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ResolutionInfo;->width:Ljava/lang/Long;

    return-object v0
.end method

.method public setHeight(Ljava/lang/Long;)V
    .locals 2
    .param p1, "setterArg"    # Ljava/lang/Long;

    .line 215
    if-eqz p1, :cond_0

    .line 218
    iput-object p1, p0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ResolutionInfo;->height:Ljava/lang/Long;

    .line 219
    return-void

    .line 216
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Nonnull field \"height\" is null."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setWidth(Ljava/lang/Long;)V
    .locals 2
    .param p1, "setterArg"    # Ljava/lang/Long;

    .line 202
    if-eqz p1, :cond_0

    .line 205
    iput-object p1, p0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ResolutionInfo;->width:Ljava/lang/Long;

    .line 206
    return-void

    .line 203
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Nonnull field \"width\" is null."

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

    .line 250
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 251
    .local v0, "toListResult":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    iget-object v1, p0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ResolutionInfo;->width:Ljava/lang/Long;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 252
    iget-object v1, p0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ResolutionInfo;->height:Ljava/lang/Long;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 253
    return-object v0
.end method
