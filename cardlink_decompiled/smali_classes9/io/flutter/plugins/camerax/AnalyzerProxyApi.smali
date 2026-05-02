.class Lio/flutter/plugins/camerax/AnalyzerProxyApi;
.super Lio/flutter/plugins/camerax/PigeonApiAnalyzer;
.source "AnalyzerProxyApi.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/flutter/plugins/camerax/AnalyzerProxyApi$AnalyzerImpl;
    }
.end annotation


# direct methods
.method constructor <init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V
    .locals 0
    .param p1, "pigeonRegistrar"    # Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    .line 19
    invoke-direct {p0, p1}, Lio/flutter/plugins/camerax/PigeonApiAnalyzer;-><init>(Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;)V

    .line 20
    return-void
.end method


# virtual methods
.method public bridge synthetic getPigeonRegistrar()Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;
    .locals 1

    .line 17
    invoke-virtual {p0}, Lio/flutter/plugins/camerax/AnalyzerProxyApi;->getPigeonRegistrar()Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    move-result-object v0

    return-object v0
.end method

.method public getPigeonRegistrar()Lio/flutter/plugins/camerax/ProxyApiRegistrar;
    .locals 1

    .line 25
    invoke-super {p0}, Lio/flutter/plugins/camerax/PigeonApiAnalyzer;->getPigeonRegistrar()Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;

    move-result-object v0

    check-cast v0, Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    return-object v0
.end method

.method public pigeon_defaultConstructor()Landroidx/camera/core/ImageAnalysis$Analyzer;
    .locals 1

    .line 63
    new-instance v0, Lio/flutter/plugins/camerax/AnalyzerProxyApi$AnalyzerImpl;

    invoke-direct {v0, p0}, Lio/flutter/plugins/camerax/AnalyzerProxyApi$AnalyzerImpl;-><init>(Lio/flutter/plugins/camerax/AnalyzerProxyApi;)V

    return-object v0
.end method
