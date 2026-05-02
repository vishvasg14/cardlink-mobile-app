.class public final enum Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;
.super Ljava/lang/Enum;
.source "CameraXLibrary.g.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u000c\u0008\u0086\u0081\u0002\u0018\u0000 \u000e2\u0008\u0012\u0004\u0012\u00020\u00000\u0001:\u0001\u000eB\u0011\u0008\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007j\u0002\u0008\u0008j\u0002\u0008\tj\u0002\u0008\nj\u0002\u0008\u000bj\u0002\u0008\u000cj\u0002\u0008\r\u00a8\u0006\u000f"
    }
    d2 = {
        "Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;",
        "",
        "raw",
        "",
        "<init>",
        "(Ljava/lang/String;II)V",
        "getRaw",
        "()I",
        "CLOSEST_HIGHER",
        "CLOSEST_HIGHER_THEN_LOWER",
        "CLOSEST_LOWER",
        "CLOSEST_LOWER_THEN_HIGHER",
        "NONE",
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

.field private static final synthetic $VALUES:[Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;

.field public static final enum CLOSEST_HIGHER:Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;

.field public static final enum CLOSEST_HIGHER_THEN_LOWER:Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;

.field public static final enum CLOSEST_LOWER:Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;

.field public static final enum CLOSEST_LOWER_THEN_HIGHER:Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;

.field public static final Companion:Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule$Companion;

.field public static final enum NONE:Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;

.field public static final enum UNKNOWN:Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;


# instance fields
.field private final raw:I


# direct methods
.method private static final synthetic $values()[Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;
    .locals 6

    sget-object v0, Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;->CLOSEST_HIGHER:Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;

    sget-object v1, Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;->CLOSEST_HIGHER_THEN_LOWER:Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;

    sget-object v2, Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;->CLOSEST_LOWER:Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;

    sget-object v3, Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;->CLOSEST_LOWER_THEN_HIGHER:Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;

    sget-object v4, Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;->NONE:Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;

    sget-object v5, Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;->UNKNOWN:Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;

    filled-new-array/range {v0 .. v5}, [Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 1433
    new-instance v0, Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;

    const-string v1, "CLOSEST_HIGHER"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;->CLOSEST_HIGHER:Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;

    .line 1438
    new-instance v0, Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;

    const-string v1, "CLOSEST_HIGHER_THEN_LOWER"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;->CLOSEST_HIGHER_THEN_LOWER:Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;

    .line 1443
    new-instance v0, Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;

    const-string v1, "CLOSEST_LOWER"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v2}, Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;->CLOSEST_LOWER:Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;

    .line 1451
    new-instance v0, Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;

    const-string v1, "CLOSEST_LOWER_THEN_HIGHER"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2, v2}, Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;->CLOSEST_LOWER_THEN_HIGHER:Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;

    .line 1453
    new-instance v0, Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;

    const-string v1, "NONE"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2, v2}, Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;->NONE:Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;

    .line 1455
    new-instance v0, Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;

    const-string v1, "UNKNOWN"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2, v2}, Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;->UNKNOWN:Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;

    invoke-static {}, Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;->$values()[Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;

    move-result-object v0

    sput-object v0, Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;->$VALUES:[Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;

    sget-object v0, Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;->$VALUES:[Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;

    check-cast v0, [Ljava/lang/Enum;

    invoke-static {v0}, Lkotlin/enums/EnumEntriesKt;->enumEntries([Ljava/lang/Enum;)Lkotlin/enums/EnumEntries;

    move-result-object v0

    sput-object v0, Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;->$ENTRIES:Lkotlin/enums/EnumEntries;

    new-instance v0, Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;->Companion:Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule$Companion;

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

    .line 1428
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput p3, p0, Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;->raw:I

    return-void
.end method

.method public static getEntries()Lkotlin/enums/EnumEntries;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/enums/EnumEntries<",
            "Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;",
            ">;"
        }
    .end annotation

    sget-object v0, Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;
    .locals 1

    const-class v0, Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;

    return-object v0
.end method

.method public static values()[Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;
    .locals 1

    sget-object v0, Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;->$VALUES:[Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;

    return-object v0
.end method


# virtual methods
.method public final getRaw()I
    .locals 1

    .line 1428
    iget v0, p0, Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;->raw:I

    return v0
.end method
