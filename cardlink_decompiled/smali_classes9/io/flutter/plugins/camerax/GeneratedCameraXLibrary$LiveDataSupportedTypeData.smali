.class public final Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataSupportedTypeData;
.super Ljava/lang/Object;
.source "GeneratedCameraXLibrary.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/flutter/plugins/camerax/GeneratedCameraXLibrary;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "LiveDataSupportedTypeData"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataSupportedTypeData$Builder;
    }
.end annotation


# instance fields
.field private value:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataSupportedType;


# direct methods
.method constructor <init>()V
    .locals 0

    .line 408
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static fromList(Ljava/util/ArrayList;)Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataSupportedTypeData;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Object;",
            ">;)",
            "Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataSupportedTypeData;"
        }
    .end annotation

    .line 434
    .local p0, "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    new-instance v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataSupportedTypeData;

    invoke-direct {v0}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataSupportedTypeData;-><init>()V

    .line 435
    .local v0, "pigeonResult":Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataSupportedTypeData;
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    .line 436
    .local v1, "value":Ljava/lang/Object;
    if-nez v1, :cond_0

    const/4 v2, 0x0

    goto :goto_0

    :cond_0
    invoke-static {}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataSupportedType;->values()[Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataSupportedType;

    move-result-object v2

    move-object v3, v1

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    aget-object v2, v2, v3

    :goto_0
    invoke-virtual {v0, v2}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataSupportedTypeData;->setValue(Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataSupportedType;)V

    .line 437
    return-object v0
.end method


# virtual methods
.method public getValue()Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataSupportedType;
    .locals 1

    .line 397
    iget-object v0, p0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataSupportedTypeData;->value:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataSupportedType;

    return-object v0
.end method

.method public setValue(Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataSupportedType;)V
    .locals 2
    .param p1, "setterArg"    # Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataSupportedType;

    .line 401
    if-eqz p1, :cond_0

    .line 404
    iput-object p1, p0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataSupportedTypeData;->value:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataSupportedType;

    .line 405
    return-void

    .line 402
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Nonnull field \"value\" is null."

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

    .line 428
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 429
    .local v0, "toListResult":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    iget-object v1, p0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataSupportedTypeData;->value:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataSupportedType;

    if-nez v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataSupportedTypeData;->value:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataSupportedType;

    iget v1, v1, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataSupportedType;->index:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    :goto_0
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 430
    return-object v0
.end method
