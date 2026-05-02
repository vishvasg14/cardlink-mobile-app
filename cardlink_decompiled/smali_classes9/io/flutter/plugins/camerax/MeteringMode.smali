.class public final enum Lio/flutter/plugins/camerax/MeteringMode;
.super Ljava/lang/Enum;
.source "CameraXLibrary.g.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/flutter/plugins/camerax/MeteringMode$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lio/flutter/plugins/camerax/MeteringMode;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\t\u0008\u0086\u0081\u0002\u0018\u0000 \u000b2\u0008\u0012\u0004\u0012\u00020\u00000\u0001:\u0001\u000bB\u0011\u0008\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007j\u0002\u0008\u0008j\u0002\u0008\tj\u0002\u0008\n\u00a8\u0006\u000c"
    }
    d2 = {
        "Lio/flutter/plugins/camerax/MeteringMode;",
        "",
        "raw",
        "",
        "<init>",
        "(Ljava/lang/String;II)V",
        "getRaw",
        "()I",
        "AE",
        "AF",
        "AWB",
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

.field private static final synthetic $VALUES:[Lio/flutter/plugins/camerax/MeteringMode;

.field public static final enum AE:Lio/flutter/plugins/camerax/MeteringMode;

.field public static final enum AF:Lio/flutter/plugins/camerax/MeteringMode;

.field public static final enum AWB:Lio/flutter/plugins/camerax/MeteringMode;

.field public static final Companion:Lio/flutter/plugins/camerax/MeteringMode$Companion;


# instance fields
.field private final raw:I


# direct methods
.method private static final synthetic $values()[Lio/flutter/plugins/camerax/MeteringMode;
    .locals 3

    sget-object v0, Lio/flutter/plugins/camerax/MeteringMode;->AE:Lio/flutter/plugins/camerax/MeteringMode;

    sget-object v1, Lio/flutter/plugins/camerax/MeteringMode;->AF:Lio/flutter/plugins/camerax/MeteringMode;

    sget-object v2, Lio/flutter/plugins/camerax/MeteringMode;->AWB:Lio/flutter/plugins/camerax/MeteringMode;

    filled-new-array {v0, v1, v2}, [Lio/flutter/plugins/camerax/MeteringMode;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 1353
    new-instance v0, Lio/flutter/plugins/camerax/MeteringMode;

    const-string v1, "AE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lio/flutter/plugins/camerax/MeteringMode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/flutter/plugins/camerax/MeteringMode;->AE:Lio/flutter/plugins/camerax/MeteringMode;

    .line 1355
    new-instance v0, Lio/flutter/plugins/camerax/MeteringMode;

    const-string v1, "AF"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Lio/flutter/plugins/camerax/MeteringMode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/flutter/plugins/camerax/MeteringMode;->AF:Lio/flutter/plugins/camerax/MeteringMode;

    .line 1357
    new-instance v0, Lio/flutter/plugins/camerax/MeteringMode;

    const-string v1, "AWB"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v2}, Lio/flutter/plugins/camerax/MeteringMode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/flutter/plugins/camerax/MeteringMode;->AWB:Lio/flutter/plugins/camerax/MeteringMode;

    invoke-static {}, Lio/flutter/plugins/camerax/MeteringMode;->$values()[Lio/flutter/plugins/camerax/MeteringMode;

    move-result-object v0

    sput-object v0, Lio/flutter/plugins/camerax/MeteringMode;->$VALUES:[Lio/flutter/plugins/camerax/MeteringMode;

    sget-object v0, Lio/flutter/plugins/camerax/MeteringMode;->$VALUES:[Lio/flutter/plugins/camerax/MeteringMode;

    check-cast v0, [Ljava/lang/Enum;

    invoke-static {v0}, Lkotlin/enums/EnumEntriesKt;->enumEntries([Ljava/lang/Enum;)Lkotlin/enums/EnumEntries;

    move-result-object v0

    sput-object v0, Lio/flutter/plugins/camerax/MeteringMode;->$ENTRIES:Lkotlin/enums/EnumEntries;

    new-instance v0, Lio/flutter/plugins/camerax/MeteringMode$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lio/flutter/plugins/camerax/MeteringMode$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lio/flutter/plugins/camerax/MeteringMode;->Companion:Lio/flutter/plugins/camerax/MeteringMode$Companion;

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

    .line 1351
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput p3, p0, Lio/flutter/plugins/camerax/MeteringMode;->raw:I

    return-void
.end method

.method public static getEntries()Lkotlin/enums/EnumEntries;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/enums/EnumEntries<",
            "Lio/flutter/plugins/camerax/MeteringMode;",
            ">;"
        }
    .end annotation

    sget-object v0, Lio/flutter/plugins/camerax/MeteringMode;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lio/flutter/plugins/camerax/MeteringMode;
    .locals 1

    const-class v0, Lio/flutter/plugins/camerax/MeteringMode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lio/flutter/plugins/camerax/MeteringMode;

    return-object v0
.end method

.method public static values()[Lio/flutter/plugins/camerax/MeteringMode;
    .locals 1

    sget-object v0, Lio/flutter/plugins/camerax/MeteringMode;->$VALUES:[Lio/flutter/plugins/camerax/MeteringMode;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lio/flutter/plugins/camerax/MeteringMode;

    return-object v0
.end method


# virtual methods
.method public final getRaw()I
    .locals 1

    .line 1351
    iget v0, p0, Lio/flutter/plugins/camerax/MeteringMode;->raw:I

    return v0
.end method
