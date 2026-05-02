.class public final enum Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoResolutionFallbackRule;
.super Ljava/lang/Enum;
.source "GeneratedCameraXLibrary.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/flutter/plugins/camerax/GeneratedCameraXLibrary;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "VideoResolutionFallbackRule"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoResolutionFallbackRule;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoResolutionFallbackRule;

.field public static final enum HIGHER_QUALITY_OR_LOWER_THAN:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoResolutionFallbackRule;

.field public static final enum HIGHER_QUALITY_THAN:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoResolutionFallbackRule;

.field public static final enum LOWER_QUALITY_OR_HIGHER_THAN:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoResolutionFallbackRule;

.field public static final enum LOWER_QUALITY_THAN:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoResolutionFallbackRule;


# instance fields
.field final index:I


# direct methods
.method private static synthetic $values()[Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoResolutionFallbackRule;
    .locals 4

    .line 136
    sget-object v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoResolutionFallbackRule;->HIGHER_QUALITY_OR_LOWER_THAN:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoResolutionFallbackRule;

    sget-object v1, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoResolutionFallbackRule;->HIGHER_QUALITY_THAN:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoResolutionFallbackRule;

    sget-object v2, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoResolutionFallbackRule;->LOWER_QUALITY_OR_HIGHER_THAN:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoResolutionFallbackRule;

    sget-object v3, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoResolutionFallbackRule;->LOWER_QUALITY_THAN:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoResolutionFallbackRule;

    filled-new-array {v0, v1, v2, v3}, [Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoResolutionFallbackRule;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 137
    new-instance v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoResolutionFallbackRule;

    const-string v1, "HIGHER_QUALITY_OR_LOWER_THAN"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoResolutionFallbackRule;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoResolutionFallbackRule;->HIGHER_QUALITY_OR_LOWER_THAN:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoResolutionFallbackRule;

    .line 138
    new-instance v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoResolutionFallbackRule;

    const-string v1, "HIGHER_QUALITY_THAN"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoResolutionFallbackRule;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoResolutionFallbackRule;->HIGHER_QUALITY_THAN:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoResolutionFallbackRule;

    .line 139
    new-instance v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoResolutionFallbackRule;

    const-string v1, "LOWER_QUALITY_OR_HIGHER_THAN"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v2}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoResolutionFallbackRule;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoResolutionFallbackRule;->LOWER_QUALITY_OR_HIGHER_THAN:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoResolutionFallbackRule;

    .line 140
    new-instance v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoResolutionFallbackRule;

    const-string v1, "LOWER_QUALITY_THAN"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2, v2}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoResolutionFallbackRule;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoResolutionFallbackRule;->LOWER_QUALITY_THAN:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoResolutionFallbackRule;

    .line 136
    invoke-static {}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoResolutionFallbackRule;->$values()[Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoResolutionFallbackRule;

    move-result-object v0

    sput-object v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoResolutionFallbackRule;->$VALUES:[Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoResolutionFallbackRule;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .param p3, "index"    # I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x10
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 144
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 145
    iput p3, p0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoResolutionFallbackRule;->index:I

    .line 146
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoResolutionFallbackRule;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 136
    const-class v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoResolutionFallbackRule;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoResolutionFallbackRule;

    return-object v0
.end method

.method public static values()[Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoResolutionFallbackRule;
    .locals 1

    .line 136
    sget-object v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoResolutionFallbackRule;->$VALUES:[Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoResolutionFallbackRule;

    invoke-virtual {v0}, [Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoResolutionFallbackRule;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoResolutionFallbackRule;

    return-object v0
.end method
