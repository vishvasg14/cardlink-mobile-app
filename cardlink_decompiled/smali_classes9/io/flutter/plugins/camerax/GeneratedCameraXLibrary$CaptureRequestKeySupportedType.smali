.class public final enum Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CaptureRequestKeySupportedType;
.super Ljava/lang/Enum;
.source "GeneratedCameraXLibrary.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/flutter/plugins/camerax/GeneratedCameraXLibrary;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "CaptureRequestKeySupportedType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CaptureRequestKeySupportedType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CaptureRequestKeySupportedType;

.field public static final enum CONTROL_AE_LOCK:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CaptureRequestKeySupportedType;


# instance fields
.field final index:I


# direct methods
.method private static synthetic $values()[Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CaptureRequestKeySupportedType;
    .locals 1

    .line 183
    sget-object v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CaptureRequestKeySupportedType;->CONTROL_AE_LOCK:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CaptureRequestKeySupportedType;

    filled-new-array {v0}, [Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CaptureRequestKeySupportedType;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 184
    new-instance v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CaptureRequestKeySupportedType;

    const-string v1, "CONTROL_AE_LOCK"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CaptureRequestKeySupportedType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CaptureRequestKeySupportedType;->CONTROL_AE_LOCK:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CaptureRequestKeySupportedType;

    .line 183
    invoke-static {}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CaptureRequestKeySupportedType;->$values()[Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CaptureRequestKeySupportedType;

    move-result-object v0

    sput-object v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CaptureRequestKeySupportedType;->$VALUES:[Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CaptureRequestKeySupportedType;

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

    .line 188
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 189
    iput p3, p0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CaptureRequestKeySupportedType;->index:I

    .line 190
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CaptureRequestKeySupportedType;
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

    .line 183
    const-class v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CaptureRequestKeySupportedType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CaptureRequestKeySupportedType;

    return-object v0
.end method

.method public static values()[Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CaptureRequestKeySupportedType;
    .locals 1

    .line 183
    sget-object v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CaptureRequestKeySupportedType;->$VALUES:[Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CaptureRequestKeySupportedType;

    invoke-virtual {v0}, [Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CaptureRequestKeySupportedType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CaptureRequestKeySupportedType;

    return-object v0
.end method
