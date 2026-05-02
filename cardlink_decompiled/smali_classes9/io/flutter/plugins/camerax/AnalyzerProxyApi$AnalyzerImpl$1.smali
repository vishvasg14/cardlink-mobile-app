.class Lio/flutter/plugins/camerax/AnalyzerProxyApi$AnalyzerImpl$1;
.super Lio/flutter/plugins/camerax/ProxyApiRegistrar$FlutterMethodRunnable;
.source "AnalyzerProxyApi.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/flutter/plugins/camerax/AnalyzerProxyApi$AnalyzerImpl;->analyze(Landroidx/camera/core/ImageProxy;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/flutter/plugins/camerax/AnalyzerProxyApi$AnalyzerImpl;

.field final synthetic val$image:Landroidx/camera/core/ImageProxy;


# direct methods
.method public static synthetic $r8$lambda$etChX5tmG2OVFQM72djthDXFH7E(Lio/flutter/plugins/camerax/AnalyzerProxyApi$AnalyzerImpl$1;Lio/flutter/plugins/camerax/ResultCompat;)Lkotlin/Unit;
    .locals 0

    invoke-direct {p0, p1}, Lio/flutter/plugins/camerax/AnalyzerProxyApi$AnalyzerImpl$1;->lambda$run$0(Lio/flutter/plugins/camerax/ResultCompat;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>(Lio/flutter/plugins/camerax/AnalyzerProxyApi$AnalyzerImpl;Landroidx/camera/core/ImageProxy;)V
    .locals 0
    .param p1, "this$0"    # Lio/flutter/plugins/camerax/AnalyzerProxyApi$AnalyzerImpl;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 40
    iput-object p1, p0, Lio/flutter/plugins/camerax/AnalyzerProxyApi$AnalyzerImpl$1;->this$0:Lio/flutter/plugins/camerax/AnalyzerProxyApi$AnalyzerImpl;

    iput-object p2, p0, Lio/flutter/plugins/camerax/AnalyzerProxyApi$AnalyzerImpl$1;->val$image:Landroidx/camera/core/ImageProxy;

    invoke-direct {p0}, Lio/flutter/plugins/camerax/ProxyApiRegistrar$FlutterMethodRunnable;-><init>()V

    return-void
.end method

.method private synthetic lambda$run$0(Lio/flutter/plugins/camerax/ResultCompat;)Lkotlin/Unit;
    .locals 2
    .param p1, "result"    # Lio/flutter/plugins/camerax/ResultCompat;

    .line 48
    invoke-virtual {p1}, Lio/flutter/plugins/camerax/ResultCompat;->isFailure()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 49
    nop

    .line 51
    invoke-virtual {p1}, Lio/flutter/plugins/camerax/ResultCompat;->exceptionOrNull()Ljava/lang/Throwable;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Throwable;

    .line 49
    const-string v1, "Analyzer.analyze"

    invoke-virtual {p0, v1, v0}, Lio/flutter/plugins/camerax/AnalyzerProxyApi$AnalyzerImpl$1;->onFailure(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 53
    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 43
    iget-object v0, p0, Lio/flutter/plugins/camerax/AnalyzerProxyApi$AnalyzerImpl$1;->this$0:Lio/flutter/plugins/camerax/AnalyzerProxyApi$AnalyzerImpl;

    iget-object v0, v0, Lio/flutter/plugins/camerax/AnalyzerProxyApi$AnalyzerImpl;->api:Lio/flutter/plugins/camerax/AnalyzerProxyApi;

    iget-object v1, p0, Lio/flutter/plugins/camerax/AnalyzerProxyApi$AnalyzerImpl$1;->this$0:Lio/flutter/plugins/camerax/AnalyzerProxyApi$AnalyzerImpl;

    iget-object v2, p0, Lio/flutter/plugins/camerax/AnalyzerProxyApi$AnalyzerImpl$1;->val$image:Landroidx/camera/core/ImageProxy;

    new-instance v3, Lio/flutter/plugins/camerax/AnalyzerProxyApi$AnalyzerImpl$1$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0}, Lio/flutter/plugins/camerax/AnalyzerProxyApi$AnalyzerImpl$1$$ExternalSyntheticLambda0;-><init>(Lio/flutter/plugins/camerax/AnalyzerProxyApi$AnalyzerImpl$1;)V

    .line 46
    invoke-static {v3}, Lio/flutter/plugins/camerax/ResultCompat;->asCompatCallback(Lkotlin/jvm/functions/Function1;)Lkotlin/jvm/functions/Function1;

    move-result-object v3

    .line 43
    invoke-virtual {v0, v1, v2, v3}, Lio/flutter/plugins/camerax/AnalyzerProxyApi;->analyze(Landroidx/camera/core/ImageAnalysis$Analyzer;Landroidx/camera/core/ImageProxy;Lkotlin/jvm/functions/Function1;)V

    .line 55
    return-void
.end method
