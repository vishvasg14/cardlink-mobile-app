.class public final enum Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQuality;
.super Ljava/lang/Enum;
.source "GeneratedCameraXLibrary.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/flutter/plugins/camerax/GeneratedCameraXLibrary;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "VideoQuality"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQuality;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQuality;

.field public static final enum FHD:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQuality;

.field public static final enum HD:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQuality;

.field public static final enum HIGHEST:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQuality;

.field public static final enum LOWEST:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQuality;

.field public static final enum SD:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQuality;

.field public static final enum UHD:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQuality;


# instance fields
.field final index:I


# direct methods
.method private static synthetic $values()[Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQuality;
    .locals 6

    .line 116
    sget-object v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQuality;->SD:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQuality;

    sget-object v1, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQuality;->HD:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQuality;

    sget-object v2, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQuality;->FHD:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQuality;

    sget-object v3, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQuality;->UHD:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQuality;

    sget-object v4, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQuality;->LOWEST:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQuality;

    sget-object v5, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQuality;->HIGHEST:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQuality;

    filled-new-array/range {v0 .. v5}, [Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQuality;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 117
    new-instance v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQuality;

    const-string v1, "SD"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQuality;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQuality;->SD:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQuality;

    .line 118
    new-instance v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQuality;

    const-string v1, "HD"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQuality;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQuality;->HD:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQuality;

    .line 119
    new-instance v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQuality;

    const-string v1, "FHD"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v2}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQuality;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQuality;->FHD:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQuality;

    .line 120
    new-instance v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQuality;

    const-string v1, "UHD"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2, v2}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQuality;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQuality;->UHD:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQuality;

    .line 121
    new-instance v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQuality;

    const-string v1, "LOWEST"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2, v2}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQuality;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQuality;->LOWEST:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQuality;

    .line 122
    new-instance v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQuality;

    const-string v1, "HIGHEST"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2, v2}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQuality;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQuality;->HIGHEST:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQuality;

    .line 116
    invoke-static {}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQuality;->$values()[Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQuality;

    move-result-object v0

    sput-object v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQuality;->$VALUES:[Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQuality;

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

    .line 126
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 127
    iput p3, p0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQuality;->index:I

    .line 128
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQuality;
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

    .line 116
    const-class v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQuality;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQuality;

    return-object v0
.end method

.method public static values()[Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQuality;
    .locals 1

    .line 116
    sget-object v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQuality;->$VALUES:[Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQuality;

    invoke-virtual {v0}, [Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQuality;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQuality;

    return-object v0
.end method
