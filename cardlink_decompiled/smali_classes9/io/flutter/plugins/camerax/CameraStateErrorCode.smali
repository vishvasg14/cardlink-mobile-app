.class public final enum Lio/flutter/plugins/camerax/CameraStateErrorCode;
.super Ljava/lang/Enum;
.source "CameraXLibrary.g.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/flutter/plugins/camerax/CameraStateErrorCode$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lio/flutter/plugins/camerax/CameraStateErrorCode;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u000e\u0008\u0086\u0081\u0002\u0018\u0000 \u00102\u0008\u0012\u0004\u0012\u00020\u00000\u0001:\u0001\u0010B\u0011\u0008\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007j\u0002\u0008\u0008j\u0002\u0008\tj\u0002\u0008\nj\u0002\u0008\u000bj\u0002\u0008\u000cj\u0002\u0008\rj\u0002\u0008\u000ej\u0002\u0008\u000f\u00a8\u0006\u0011"
    }
    d2 = {
        "Lio/flutter/plugins/camerax/CameraStateErrorCode;",
        "",
        "raw",
        "",
        "<init>",
        "(Ljava/lang/String;II)V",
        "getRaw",
        "()I",
        "CAMERA_DISABLED",
        "CAMERA_FATAL_ERROR",
        "CAMERA_IN_USE",
        "DO_NOT_DISTURB_MODE_ENABLED",
        "MAX_CAMERAS_IN_USE",
        "OTHER_RECOVERABLE_ERROR",
        "STREAM_CONFIG",
        "UNKNOWN",
        "Companion",
        "camera_android_camerax_debug"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field private static final synthetic $ENTRIES:Lkotlin/enums/EnumEntries;

.field private static final synthetic $VALUES:[Lio/flutter/plugins/camerax/CameraStateErrorCode;

.field public static final enum CAMERA_DISABLED:Lio/flutter/plugins/camerax/CameraStateErrorCode;

.field public static final enum CAMERA_FATAL_ERROR:Lio/flutter/plugins/camerax/CameraStateErrorCode;

.field public static final enum CAMERA_IN_USE:Lio/flutter/plugins/camerax/CameraStateErrorCode;

.field public static final Companion:Lio/flutter/plugins/camerax/CameraStateErrorCode$Companion;

.field public static final enum DO_NOT_DISTURB_MODE_ENABLED:Lio/flutter/plugins/camerax/CameraStateErrorCode;

.field public static final enum MAX_CAMERAS_IN_USE:Lio/flutter/plugins/camerax/CameraStateErrorCode;

.field public static final enum OTHER_RECOVERABLE_ERROR:Lio/flutter/plugins/camerax/CameraStateErrorCode;

.field public static final enum STREAM_CONFIG:Lio/flutter/plugins/camerax/CameraStateErrorCode;

.field public static final enum UNKNOWN:Lio/flutter/plugins/camerax/CameraStateErrorCode;


# instance fields
.field private final raw:I


# direct methods
.method private static final synthetic $values()[Lio/flutter/plugins/camerax/CameraStateErrorCode;
    .locals 8

    sget-object v0, Lio/flutter/plugins/camerax/CameraStateErrorCode;->CAMERA_DISABLED:Lio/flutter/plugins/camerax/CameraStateErrorCode;

    sget-object v1, Lio/flutter/plugins/camerax/CameraStateErrorCode;->CAMERA_FATAL_ERROR:Lio/flutter/plugins/camerax/CameraStateErrorCode;

    sget-object v2, Lio/flutter/plugins/camerax/CameraStateErrorCode;->CAMERA_IN_USE:Lio/flutter/plugins/camerax/CameraStateErrorCode;

    sget-object v3, Lio/flutter/plugins/camerax/CameraStateErrorCode;->DO_NOT_DISTURB_MODE_ENABLED:Lio/flutter/plugins/camerax/CameraStateErrorCode;

    sget-object v4, Lio/flutter/plugins/camerax/CameraStateErrorCode;->MAX_CAMERAS_IN_USE:Lio/flutter/plugins/camerax/CameraStateErrorCode;

    sget-object v5, Lio/flutter/plugins/camerax/CameraStateErrorCode;->OTHER_RECOVERABLE_ERROR:Lio/flutter/plugins/camerax/CameraStateErrorCode;

    sget-object v6, Lio/flutter/plugins/camerax/CameraStateErrorCode;->STREAM_CONFIG:Lio/flutter/plugins/camerax/CameraStateErrorCode;

    sget-object v7, Lio/flutter/plugins/camerax/CameraStateErrorCode;->UNKNOWN:Lio/flutter/plugins/camerax/CameraStateErrorCode;

    filled-new-array/range {v0 .. v7}, [Lio/flutter/plugins/camerax/CameraStateErrorCode;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 1498
    new-instance v0, Lio/flutter/plugins/camerax/CameraStateErrorCode;

    const-string v1, "CAMERA_DISABLED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lio/flutter/plugins/camerax/CameraStateErrorCode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/flutter/plugins/camerax/CameraStateErrorCode;->CAMERA_DISABLED:Lio/flutter/plugins/camerax/CameraStateErrorCode;

    .line 1500
    new-instance v0, Lio/flutter/plugins/camerax/CameraStateErrorCode;

    const-string v1, "CAMERA_FATAL_ERROR"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Lio/flutter/plugins/camerax/CameraStateErrorCode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/flutter/plugins/camerax/CameraStateErrorCode;->CAMERA_FATAL_ERROR:Lio/flutter/plugins/camerax/CameraStateErrorCode;

    .line 1502
    new-instance v0, Lio/flutter/plugins/camerax/CameraStateErrorCode;

    const-string v1, "CAMERA_IN_USE"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v2}, Lio/flutter/plugins/camerax/CameraStateErrorCode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/flutter/plugins/camerax/CameraStateErrorCode;->CAMERA_IN_USE:Lio/flutter/plugins/camerax/CameraStateErrorCode;

    .line 1507
    new-instance v0, Lio/flutter/plugins/camerax/CameraStateErrorCode;

    const-string v1, "DO_NOT_DISTURB_MODE_ENABLED"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2, v2}, Lio/flutter/plugins/camerax/CameraStateErrorCode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/flutter/plugins/camerax/CameraStateErrorCode;->DO_NOT_DISTURB_MODE_ENABLED:Lio/flutter/plugins/camerax/CameraStateErrorCode;

    .line 1512
    new-instance v0, Lio/flutter/plugins/camerax/CameraStateErrorCode;

    const-string v1, "MAX_CAMERAS_IN_USE"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2, v2}, Lio/flutter/plugins/camerax/CameraStateErrorCode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/flutter/plugins/camerax/CameraStateErrorCode;->MAX_CAMERAS_IN_USE:Lio/flutter/plugins/camerax/CameraStateErrorCode;

    .line 1514
    new-instance v0, Lio/flutter/plugins/camerax/CameraStateErrorCode;

    const-string v1, "OTHER_RECOVERABLE_ERROR"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2, v2}, Lio/flutter/plugins/camerax/CameraStateErrorCode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/flutter/plugins/camerax/CameraStateErrorCode;->OTHER_RECOVERABLE_ERROR:Lio/flutter/plugins/camerax/CameraStateErrorCode;

    .line 1516
    new-instance v0, Lio/flutter/plugins/camerax/CameraStateErrorCode;

    const-string v1, "STREAM_CONFIG"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2, v2}, Lio/flutter/plugins/camerax/CameraStateErrorCode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/flutter/plugins/camerax/CameraStateErrorCode;->STREAM_CONFIG:Lio/flutter/plugins/camerax/CameraStateErrorCode;

    .line 1518
    new-instance v0, Lio/flutter/plugins/camerax/CameraStateErrorCode;

    const-string v1, "UNKNOWN"

    const/4 v2, 0x7

    invoke-direct {v0, v1, v2, v2}, Lio/flutter/plugins/camerax/CameraStateErrorCode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/flutter/plugins/camerax/CameraStateErrorCode;->UNKNOWN:Lio/flutter/plugins/camerax/CameraStateErrorCode;

    invoke-static {}, Lio/flutter/plugins/camerax/CameraStateErrorCode;->$values()[Lio/flutter/plugins/camerax/CameraStateErrorCode;

    move-result-object v0

    sput-object v0, Lio/flutter/plugins/camerax/CameraStateErrorCode;->$VALUES:[Lio/flutter/plugins/camerax/CameraStateErrorCode;

    sget-object v0, Lio/flutter/plugins/camerax/CameraStateErrorCode;->$VALUES:[Lio/flutter/plugins/camerax/CameraStateErrorCode;

    check-cast v0, [Ljava/lang/Enum;

    invoke-static {v0}, Lkotlin/enums/EnumEntriesKt;->enumEntries([Ljava/lang/Enum;)Lkotlin/enums/EnumEntries;

    move-result-object v0

    sput-object v0, Lio/flutter/plugins/camerax/CameraStateErrorCode;->$ENTRIES:Lkotlin/enums/EnumEntries;

    new-instance v0, Lio/flutter/plugins/camerax/CameraStateErrorCode$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lio/flutter/plugins/camerax/CameraStateErrorCode$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lio/flutter/plugins/camerax/CameraStateErrorCode;->Companion:Lio/flutter/plugins/camerax/CameraStateErrorCode$Companion;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .param p1, "$enum$name"    # Ljava/lang/String;
    .param p2, "$enum$ordinal"    # I
    .param p3, "raw"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 1496
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput p3, p0, Lio/flutter/plugins/camerax/CameraStateErrorCode;->raw:I

    return-void
.end method

.method public static getEntries()Lkotlin/enums/EnumEntries;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/enums/EnumEntries<",
            "Lio/flutter/plugins/camerax/CameraStateErrorCode;",
            ">;"
        }
    .end annotation

    sget-object v0, Lio/flutter/plugins/camerax/CameraStateErrorCode;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lio/flutter/plugins/camerax/CameraStateErrorCode;
    .locals 1

    const-class v0, Lio/flutter/plugins/camerax/CameraStateErrorCode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lio/flutter/plugins/camerax/CameraStateErrorCode;

    return-object v0
.end method

.method public static values()[Lio/flutter/plugins/camerax/CameraStateErrorCode;
    .locals 1

    sget-object v0, Lio/flutter/plugins/camerax/CameraStateErrorCode;->$VALUES:[Lio/flutter/plugins/camerax/CameraStateErrorCode;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lio/flutter/plugins/camerax/CameraStateErrorCode;

    return-object v0
.end method


# virtual methods
.method public final getRaw()I
    .locals 1

    .line 1496
    iget v0, p0, Lio/flutter/plugins/camerax/CameraStateErrorCode;->raw:I

    return v0
.end method
