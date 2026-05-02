.class public final enum Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateType;
.super Ljava/lang/Enum;
.source "GeneratedCameraXLibrary.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/flutter/plugins/camerax/GeneratedCameraXLibrary;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "CameraStateType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateType;

.field public static final enum CLOSED:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateType;

.field public static final enum CLOSING:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateType;

.field public static final enum OPEN:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateType;

.field public static final enum OPENING:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateType;

.field public static final enum PENDING_OPEN:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateType;


# instance fields
.field final index:I


# direct methods
.method private static synthetic $values()[Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateType;
    .locals 5

    .line 66
    sget-object v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateType;->CLOSED:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateType;

    sget-object v1, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateType;->CLOSING:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateType;

    sget-object v2, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateType;->OPEN:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateType;

    sget-object v3, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateType;->OPENING:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateType;

    sget-object v4, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateType;->PENDING_OPEN:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateType;

    filled-new-array {v0, v1, v2, v3, v4}, [Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateType;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 67
    new-instance v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateType;

    const-string v1, "CLOSED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateType;->CLOSED:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateType;

    .line 68
    new-instance v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateType;

    const-string v1, "CLOSING"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateType;->CLOSING:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateType;

    .line 69
    new-instance v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateType;

    const-string v1, "OPEN"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v2}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateType;->OPEN:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateType;

    .line 70
    new-instance v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateType;

    const-string v1, "OPENING"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2, v2}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateType;->OPENING:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateType;

    .line 71
    new-instance v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateType;

    const-string v1, "PENDING_OPEN"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2, v2}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateType;->PENDING_OPEN:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateType;

    .line 66
    invoke-static {}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateType;->$values()[Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateType;

    move-result-object v0

    sput-object v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateType;->$VALUES:[Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateType;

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

    .line 75
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 76
    iput p3, p0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateType;->index:I

    .line 77
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateType;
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

    .line 66
    const-class v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateType;

    return-object v0
.end method

.method public static values()[Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateType;
    .locals 1

    .line 66
    sget-object v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateType;->$VALUES:[Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateType;

    invoke-virtual {v0}, [Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateType;

    return-object v0
.end method
