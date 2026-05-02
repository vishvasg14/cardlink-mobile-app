.class public final enum Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoRecordEvent;
.super Ljava/lang/Enum;
.source "GeneratedCameraXLibrary.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/flutter/plugins/camerax/GeneratedCameraXLibrary;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "VideoRecordEvent"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoRecordEvent;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoRecordEvent;

.field public static final enum FINALIZE:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoRecordEvent;

.field public static final enum START:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoRecordEvent;


# instance fields
.field final index:I


# direct methods
.method private static synthetic $values()[Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoRecordEvent;
    .locals 2

    .line 154
    sget-object v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoRecordEvent;->START:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoRecordEvent;

    sget-object v1, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoRecordEvent;->FINALIZE:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoRecordEvent;

    filled-new-array {v0, v1}, [Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoRecordEvent;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 155
    new-instance v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoRecordEvent;

    const-string v1, "START"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoRecordEvent;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoRecordEvent;->START:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoRecordEvent;

    .line 156
    new-instance v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoRecordEvent;

    const-string v1, "FINALIZE"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoRecordEvent;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoRecordEvent;->FINALIZE:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoRecordEvent;

    .line 154
    invoke-static {}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoRecordEvent;->$values()[Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoRecordEvent;

    move-result-object v0

    sput-object v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoRecordEvent;->$VALUES:[Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoRecordEvent;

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

    .line 160
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 161
    iput p3, p0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoRecordEvent;->index:I

    .line 162
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoRecordEvent;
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

    .line 154
    const-class v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoRecordEvent;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoRecordEvent;

    return-object v0
.end method

.method public static values()[Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoRecordEvent;
    .locals 1

    .line 154
    sget-object v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoRecordEvent;->$VALUES:[Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoRecordEvent;

    invoke-virtual {v0}, [Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoRecordEvent;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoRecordEvent;

    return-object v0
.end method
