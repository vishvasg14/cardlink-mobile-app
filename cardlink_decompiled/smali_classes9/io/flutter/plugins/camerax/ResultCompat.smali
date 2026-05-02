.class public final Lio/flutter/plugins/camerax/ResultCompat;
.super Ljava/lang/Object;
.source "ResultCompat.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/flutter/plugins/camerax/ResultCompat$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\"\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0010\u0003\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0006\u0018\u0000 \u0013*\u0004\u0008\u0000\u0010\u00012\u00020\u0002:\u0001\u0013B\u0015\u0012\u000c\u0010\u0003\u001a\u0008\u0012\u0004\u0012\u00028\u00000\u0004\u00a2\u0006\u0004\u0008\u0005\u0010\u0006J\r\u0010\u0011\u001a\u0004\u0018\u00018\u0000\u00a2\u0006\u0002\u0010\u0008J\u0008\u0010\u0012\u001a\u0004\u0018\u00010\u000cR\u0019\u0010\u0003\u001a\u0008\u0012\u0004\u0012\u00028\u00000\u0004\u00a2\u0006\n\n\u0002\u0010\t\u001a\u0004\u0008\u0007\u0010\u0008R\u0012\u0010\n\u001a\u0004\u0018\u00018\u0000X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\tR\u0010\u0010\u000b\u001a\u0004\u0018\u00010\u000cX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0011\u0010\r\u001a\u00020\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000fR\u0011\u0010\u0010\u001a\u00020\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u000f\u00a8\u0006\u0014"
    }
    d2 = {
        "Lio/flutter/plugins/camerax/ResultCompat;",
        "T",
        "",
        "result",
        "Lkotlin/Result;",
        "<init>",
        "(Ljava/lang/Object;)V",
        "getResult-d1pmJ48",
        "()Ljava/lang/Object;",
        "Ljava/lang/Object;",
        "value",
        "exception",
        "",
        "isSuccess",
        "",
        "()Z",
        "isFailure",
        "getOrNull",
        "exceptionOrNull",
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
.field public static final Companion:Lio/flutter/plugins/camerax/ResultCompat$Companion;


# instance fields
.field private final exception:Ljava/lang/Throwable;

.field private final isFailure:Z

.field private final isSuccess:Z

.field private final result:Ljava/lang/Object;

.field private final value:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lio/flutter/plugins/camerax/ResultCompat$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lio/flutter/plugins/camerax/ResultCompat$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lio/flutter/plugins/camerax/ResultCompat;->Companion:Lio/flutter/plugins/camerax/ResultCompat$Companion;

    return-void
.end method

.method public constructor <init>(Ljava/lang/Object;)V
    .locals 2
    .param p1, "result"    # Ljava/lang/Object;

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    iput-object p1, p0, Lio/flutter/plugins/camerax/ResultCompat;->result:Ljava/lang/Object;

    .line 16
    iget-object v0, p0, Lio/flutter/plugins/camerax/ResultCompat;->result:Ljava/lang/Object;

    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x0

    :cond_0
    iput-object v0, p0, Lio/flutter/plugins/camerax/ResultCompat;->value:Ljava/lang/Object;

    .line 17
    iget-object v0, p0, Lio/flutter/plugins/camerax/ResultCompat;->result:Ljava/lang/Object;

    invoke-static {v0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v0

    iput-object v0, p0, Lio/flutter/plugins/camerax/ResultCompat;->exception:Ljava/lang/Throwable;

    .line 18
    iget-object v0, p0, Lio/flutter/plugins/camerax/ResultCompat;->result:Ljava/lang/Object;

    invoke-static {v0}, Lkotlin/Result;->isSuccess-impl(Ljava/lang/Object;)Z

    move-result v0

    iput-boolean v0, p0, Lio/flutter/plugins/camerax/ResultCompat;->isSuccess:Z

    .line 19
    iget-object v0, p0, Lio/flutter/plugins/camerax/ResultCompat;->result:Ljava/lang/Object;

    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v0

    iput-boolean v0, p0, Lio/flutter/plugins/camerax/ResultCompat;->isFailure:Z

    .line 15
    return-void
.end method

.method public static final asCompatCallback(Lkotlin/jvm/functions/Function1;)Lkotlin/jvm/functions/Function1;
    .locals 1
    .param p0, "result"    # Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lio/flutter/plugins/camerax/ResultCompat<",
            "TT;>;",
            "Lkotlin/Unit;",
            ">;)",
            "Lkotlin/jvm/functions/Function1<",
            "Lkotlin/Result<",
            "+TT;>;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lio/flutter/plugins/camerax/ResultCompat;->Companion:Lio/flutter/plugins/camerax/ResultCompat$Companion;

    invoke-virtual {v0, p0}, Lio/flutter/plugins/camerax/ResultCompat$Companion;->asCompatCallback(Lkotlin/jvm/functions/Function1;)Lkotlin/jvm/functions/Function1;

    move-result-object v0

    .line 37
    return-object v0
.end method

.method public static final failure(Ljava/lang/Throwable;Ljava/lang/Object;)V
    .locals 1
    .param p0, "exception"    # Ljava/lang/Throwable;
    .param p1, "callback"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Throwable;",
            "Ljava/lang/Object;",
            ")V"
        }
    .end annotation

    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lio/flutter/plugins/camerax/ResultCompat;->Companion:Lio/flutter/plugins/camerax/ResultCompat$Companion;

    invoke-virtual {v0, p0, p1}, Lio/flutter/plugins/camerax/ResultCompat$Companion;->failure(Ljava/lang/Throwable;Ljava/lang/Object;)V

    .line 32
    return-void
.end method

.method public static final success(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 1
    .param p0, "value"    # Ljava/lang/Object;
    .param p1, "callback"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;",
            "Ljava/lang/Object;",
            ")V"
        }
    .end annotation

    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lio/flutter/plugins/camerax/ResultCompat;->Companion:Lio/flutter/plugins/camerax/ResultCompat$Companion;

    invoke-virtual {v0, p0, p1}, Lio/flutter/plugins/camerax/ResultCompat$Companion;->success(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 26
    return-void
.end method


# virtual methods
.method public final exceptionOrNull()Ljava/lang/Throwable;
    .locals 1

    .line 45
    iget-object v0, p0, Lio/flutter/plugins/camerax/ResultCompat;->exception:Ljava/lang/Throwable;

    return-object v0
.end method

.method public final getOrNull()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 41
    iget-object v0, p0, Lio/flutter/plugins/camerax/ResultCompat;->value:Ljava/lang/Object;

    return-object v0
.end method

.method public final getResult-d1pmJ48()Ljava/lang/Object;
    .locals 1

    .line 15
    iget-object v0, p0, Lio/flutter/plugins/camerax/ResultCompat;->result:Ljava/lang/Object;

    return-object v0
.end method

.method public final isFailure()Z
    .locals 1

    .line 19
    iget-boolean v0, p0, Lio/flutter/plugins/camerax/ResultCompat;->isFailure:Z

    return v0
.end method

.method public final isSuccess()Z
    .locals 1

    .line 18
    iget-boolean v0, p0, Lio/flutter/plugins/camerax/ResultCompat;->isSuccess:Z

    return v0
.end method
