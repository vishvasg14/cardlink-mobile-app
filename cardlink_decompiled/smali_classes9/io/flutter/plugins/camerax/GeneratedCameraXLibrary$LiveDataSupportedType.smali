.class public final enum Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataSupportedType;
.super Ljava/lang/Enum;
.source "GeneratedCameraXLibrary.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/flutter/plugins/camerax/GeneratedCameraXLibrary;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "LiveDataSupportedType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataSupportedType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataSupportedType;

.field public static final enum CAMERA_STATE:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataSupportedType;

.field public static final enum ZOOM_STATE:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataSupportedType;


# instance fields
.field final index:I


# direct methods
.method private static synthetic $values()[Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataSupportedType;
    .locals 2

    .line 97
    sget-object v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataSupportedType;->CAMERA_STATE:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataSupportedType;

    sget-object v1, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataSupportedType;->ZOOM_STATE:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataSupportedType;

    filled-new-array {v0, v1}, [Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataSupportedType;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 98
    new-instance v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataSupportedType;

    const-string v1, "CAMERA_STATE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataSupportedType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataSupportedType;->CAMERA_STATE:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataSupportedType;

    .line 99
    new-instance v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataSupportedType;

    const-string v1, "ZOOM_STATE"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataSupportedType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataSupportedType;->ZOOM_STATE:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataSupportedType;

    .line 97
    invoke-static {}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataSupportedType;->$values()[Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataSupportedType;

    move-result-object v0

    sput-object v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataSupportedType;->$VALUES:[Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataSupportedType;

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

    .line 103
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 104
    iput p3, p0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataSupportedType;->index:I

    .line 105
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataSupportedType;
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

    .line 97
    const-class v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataSupportedType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataSupportedType;

    return-object v0
.end method

.method public static values()[Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataSupportedType;
    .locals 1

    .line 97
    sget-object v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataSupportedType;->$VALUES:[Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataSupportedType;

    invoke-virtual {v0}, [Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataSupportedType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$LiveDataSupportedType;

    return-object v0
.end method
