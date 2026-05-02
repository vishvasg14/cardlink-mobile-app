.class public final Ldev/fluttercommunity/plus/share/MethodCallHandler;
.super Ljava/lang/Object;
.source "MethodCallHandler.kt"

# interfaces
.implements Lio/flutter/plugin/common/MethodChannel$MethodCallHandler;


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMethodCallHandler.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MethodCallHandler.kt\ndev/fluttercommunity/plus/share/MethodCallHandler\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,78:1\n1#2:79\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0002\u0008\u0000\u0018\u00002\u00020\u0001B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0004\u0008\u0006\u0010\u0007J\u0018\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\rH\u0016J\u0018\u0010\u000e\u001a\u00020\t2\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u000c\u001a\u00020\rH\u0002J\u0010\u0010\u0011\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u000bH\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0012"
    }
    d2 = {
        "Ldev/fluttercommunity/plus/share/MethodCallHandler;",
        "Lio/flutter/plugin/common/MethodChannel$MethodCallHandler;",
        "share",
        "Ldev/fluttercommunity/plus/share/Share;",
        "manager",
        "Ldev/fluttercommunity/plus/share/ShareSuccessManager;",
        "<init>",
        "(Ldev/fluttercommunity/plus/share/Share;Ldev/fluttercommunity/plus/share/ShareSuccessManager;)V",
        "onMethodCall",
        "",
        "call",
        "Lio/flutter/plugin/common/MethodCall;",
        "result",
        "Lio/flutter/plugin/common/MethodChannel$Result;",
        "success",
        "isWithResult",
        "",
        "expectMapArguments",
        "share_plus_debug"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private final manager:Ldev/fluttercommunity/plus/share/ShareSuccessManager;

.field private final share:Ldev/fluttercommunity/plus/share/Share;


# direct methods
.method public constructor <init>(Ldev/fluttercommunity/plus/share/Share;Ldev/fluttercommunity/plus/share/ShareSuccessManager;)V
    .locals 1
    .param p1, "share"    # Ldev/fluttercommunity/plus/share/Share;
    .param p2, "manager"    # Ldev/fluttercommunity/plus/share/ShareSuccessManager;

    const-string v0, "share"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "manager"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    iput-object p1, p0, Ldev/fluttercommunity/plus/share/MethodCallHandler;->share:Ldev/fluttercommunity/plus/share/Share;

    .line 12
    iput-object p2, p0, Ldev/fluttercommunity/plus/share/MethodCallHandler;->manager:Ldev/fluttercommunity/plus/share/ShareSuccessManager;

    .line 10
    return-void
.end method

.method private final expectMapArguments(Lio/flutter/plugin/common/MethodCall;)V
    .locals 2
    .param p1, "call"    # Lio/flutter/plugin/common/MethodCall;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 75
    iget-object v0, p1, Lio/flutter/plugin/common/MethodCall;->arguments:Ljava/lang/Object;

    instance-of v0, v0, Ljava/util/Map;

    if-eqz v0, :cond_0

    .line 76
    return-void

    .line 79
    :cond_0
    const/4 v0, 0x0

    .line 75
    .local v0, "$i$a$-require-MethodCallHandler$expectMapArguments$1":I
    nop

    .end local v0    # "$i$a$-require-MethodCallHandler$expectMapArguments$1":I
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Map arguments expected"

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private final success(ZLio/flutter/plugin/common/MethodChannel$Result;)V
    .locals 1
    .param p1, "isWithResult"    # Z
    .param p2, "result"    # Lio/flutter/plugin/common/MethodChannel$Result;

    .line 68
    if-nez p1, :cond_0

    .line 69
    const-string v0, "dev.fluttercommunity.plus/share/unavailable"

    invoke-interface {p2, v0}, Lio/flutter/plugin/common/MethodChannel$Result;->success(Ljava/lang/Object;)V

    .line 71
    :cond_0
    return-void
.end method


# virtual methods
.method public onMethodCall(Lio/flutter/plugin/common/MethodCall;Lio/flutter/plugin/common/MethodChannel$Result;)V
    .locals 7
    .param p1, "call"    # Lio/flutter/plugin/common/MethodCall;
    .param p2, "result"    # Lio/flutter/plugin/common/MethodChannel$Result;

    const-string v0, "call"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "result"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 16
    invoke-direct {p0, p1}, Ldev/fluttercommunity/plus/share/MethodCallHandler;->expectMapArguments(Lio/flutter/plugin/common/MethodCall;)V

    .line 20
    nop

    .line 19
    const/4 v0, 0x1

    move v6, v0

    .line 22
    .local v6, "isWithResult":Z
    if-eqz v6, :cond_0

    .line 23
    iget-object v0, p0, Ldev/fluttercommunity/plus/share/MethodCallHandler;->manager:Ldev/fluttercommunity/plus/share/ShareSuccessManager;

    invoke-virtual {v0, p2}, Ldev/fluttercommunity/plus/share/ShareSuccessManager;->setCallback(Lio/flutter/plugin/common/MethodChannel$Result;)V

    .line 25
    :cond_0
    nop

    .line 26
    :try_start_0
    iget-object v0, p1, Lio/flutter/plugin/common/MethodCall;->method:Ljava/lang/String;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v2, "subject"

    const-string v3, "null cannot be cast to non-null type kotlin.String"

    const-string v4, "text"

    sparse-switch v1, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    :try_start_1
    const-string v1, "share"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    .line 37
    :cond_1
    iget-object v0, p0, Ldev/fluttercommunity/plus/share/MethodCallHandler;->share:Ldev/fluttercommunity/plus/share/Share;

    .line 38
    invoke-virtual {p1, v4}, Lio/flutter/plugin/common/MethodCall;->argument(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/String;

    .line 39
    invoke-virtual {p1, v2}, Lio/flutter/plugin/common/MethodCall;->argument(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 40
    nop

    .line 37
    invoke-virtual {v0, v1, v2, v6}, Ldev/fluttercommunity/plus/share/Share;->share(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 42
    invoke-direct {p0, v6, p2}, Ldev/fluttercommunity/plus/share/MethodCallHandler;->success(ZLio/flutter/plugin/common/MethodChannel$Result;)V

    goto :goto_1

    .line 26
    :sswitch_1
    const-string v1, "shareUri"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    .line 28
    :cond_2
    iget-object v0, p0, Ldev/fluttercommunity/plus/share/MethodCallHandler;->share:Ldev/fluttercommunity/plus/share/Share;

    .line 29
    const-string v1, "uri"

    invoke-virtual {p1, v1}, Lio/flutter/plugin/common/MethodCall;->argument(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/String;

    .line 30
    nop

    .line 31
    nop

    .line 28
    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, v6}, Ldev/fluttercommunity/plus/share/Share;->share(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 33
    invoke-direct {p0, v6, p2}, Ldev/fluttercommunity/plus/share/MethodCallHandler;->success(ZLio/flutter/plugin/common/MethodChannel$Result;)V

    goto :goto_1

    .line 26
    :sswitch_2
    const-string v1, "shareFiles"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_0

    .line 46
    :cond_3
    iget-object v1, p0, Ldev/fluttercommunity/plus/share/MethodCallHandler;->share:Ldev/fluttercommunity/plus/share/Share;

    .line 47
    const-string v0, "paths"

    invoke-virtual {p1, v0}, Lio/flutter/plugin/common/MethodCall;->argument(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v0, Ljava/util/List;

    .line 48
    const-string v3, "mimeTypes"

    invoke-virtual {p1, v3}, Lio/flutter/plugin/common/MethodCall;->argument(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 49
    invoke-virtual {p1, v4}, Lio/flutter/plugin/common/MethodCall;->argument(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 50
    invoke-virtual {p1, v2}, Lio/flutter/plugin/common/MethodCall;->argument(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    move-object v5, v2

    check-cast v5, Ljava/lang/String;

    .line 51
    nop

    .line 46
    move-object v2, v0

    invoke-virtual/range {v1 .. v6}, Ldev/fluttercommunity/plus/share/Share;->shareFiles(Ljava/util/List;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 53
    invoke-direct {p0, v6, p2}, Ldev/fluttercommunity/plus/share/MethodCallHandler;->success(ZLio/flutter/plugin/common/MethodChannel$Result;)V

    goto :goto_1

    .line 56
    :cond_4
    :goto_0
    invoke-interface {p2}, Lio/flutter/plugin/common/MethodChannel$Result;->notImplemented()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    .line 58
    :catchall_0
    move-exception v0

    .line 59
    .local v0, "e":Ljava/lang/Throwable;
    iget-object v1, p0, Ldev/fluttercommunity/plus/share/MethodCallHandler;->manager:Ldev/fluttercommunity/plus/share/ShareSuccessManager;

    invoke-virtual {v1}, Ldev/fluttercommunity/plus/share/ShareSuccessManager;->clear()V

    .line 60
    const-string v1, "Share failed"

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p2, v1, v2, v0}, Lio/flutter/plugin/common/MethodChannel$Result;->error(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 62
    .end local v0    # "e":Ljava/lang/Throwable;
    :goto_1
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        -0x6bf77228 -> :sswitch_2
        -0x2c5502f3 -> :sswitch_1
        0x6854fdf -> :sswitch_0
    .end sparse-switch
.end method
