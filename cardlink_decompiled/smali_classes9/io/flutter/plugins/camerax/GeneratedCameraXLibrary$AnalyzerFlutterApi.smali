.class public Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$AnalyzerFlutterApi;
.super Ljava/lang/Object;
.source "GeneratedCameraXLibrary.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/flutter/plugins/camerax/GeneratedCameraXLibrary;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "AnalyzerFlutterApi"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$AnalyzerFlutterApi$Reply;
    }
.end annotation


# instance fields
.field private final binaryMessenger:Lio/flutter/plugin/common/BinaryMessenger;


# direct methods
.method public constructor <init>(Lio/flutter/plugin/common/BinaryMessenger;)V
    .locals 0
    .param p1, "argBinaryMessenger"    # Lio/flutter/plugin/common/BinaryMessenger;

    .line 3369
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3370
    iput-object p1, p0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$AnalyzerFlutterApi;->binaryMessenger:Lio/flutter/plugin/common/BinaryMessenger;

    .line 3371
    return-void
.end method

.method static getCodec()Lio/flutter/plugin/common/MessageCodec;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/flutter/plugin/common/MessageCodec<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 3380
    new-instance v0, Lio/flutter/plugin/common/StandardMessageCodec;

    invoke-direct {v0}, Lio/flutter/plugin/common/StandardMessageCodec;-><init>()V

    return-object v0
.end method

.method static synthetic lambda$analyze$1(Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$AnalyzerFlutterApi$Reply;Ljava/lang/Object;)V
    .locals 1
    .param p0, "callback"    # Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$AnalyzerFlutterApi$Reply;
    .param p1, "channelReply"    # Ljava/lang/Object;

    .line 3401
    const/4 v0, 0x0

    invoke-interface {p0, v0}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$AnalyzerFlutterApi$Reply;->reply(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$create$0(Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$AnalyzerFlutterApi$Reply;Ljava/lang/Object;)V
    .locals 1
    .param p0, "callback"    # Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$AnalyzerFlutterApi$Reply;
    .param p1, "channelReply"    # Ljava/lang/Object;

    .line 3389
    const/4 v0, 0x0

    invoke-interface {p0, v0}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$AnalyzerFlutterApi$Reply;->reply(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public analyze(Ljava/lang/Long;Ljava/lang/Long;Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$AnalyzerFlutterApi$Reply;)V
    .locals 4
    .param p1, "identifierArg"    # Ljava/lang/Long;
    .param p2, "imageProxyIdentifierArg"    # Ljava/lang/Long;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Long;",
            "Ljava/lang/Long;",
            "Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$AnalyzerFlutterApi$Reply<",
            "Ljava/lang/Void;",
            ">;)V"
        }
    .end annotation

    .line 3396
    .local p3, "callback":Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$AnalyzerFlutterApi$Reply;, "Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$AnalyzerFlutterApi$Reply<Ljava/lang/Void;>;"
    new-instance v0, Lio/flutter/plugin/common/BasicMessageChannel;

    iget-object v1, p0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$AnalyzerFlutterApi;->binaryMessenger:Lio/flutter/plugin/common/BinaryMessenger;

    .line 3398
    invoke-static {}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$AnalyzerFlutterApi;->getCodec()Lio/flutter/plugin/common/MessageCodec;

    move-result-object v2

    const-string v3, "dev.flutter.pigeon.AnalyzerFlutterApi.analyze"

    invoke-direct {v0, v1, v3, v2}, Lio/flutter/plugin/common/BasicMessageChannel;-><init>(Lio/flutter/plugin/common/BinaryMessenger;Ljava/lang/String;Lio/flutter/plugin/common/MessageCodec;)V

    .line 3399
    .local v0, "channel":Lio/flutter/plugin/common/BasicMessageChannel;, "Lio/flutter/plugin/common/BasicMessageChannel<Ljava/lang/Object;>;"
    new-instance v1, Ljava/util/ArrayList;

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Long;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const/4 v3, 0x1

    aput-object p2, v2, v3

    .line 3400
    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    new-instance v2, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$AnalyzerFlutterApi$$ExternalSyntheticLambda1;

    invoke-direct {v2, p3}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$AnalyzerFlutterApi$$ExternalSyntheticLambda1;-><init>(Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$AnalyzerFlutterApi$Reply;)V

    .line 3399
    invoke-virtual {v0, v1, v2}, Lio/flutter/plugin/common/BasicMessageChannel;->send(Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V

    .line 3402
    return-void
.end method

.method public create(Ljava/lang/Long;Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$AnalyzerFlutterApi$Reply;)V
    .locals 4
    .param p1, "identifierArg"    # Ljava/lang/Long;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Long;",
            "Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$AnalyzerFlutterApi$Reply<",
            "Ljava/lang/Void;",
            ">;)V"
        }
    .end annotation

    .line 3384
    .local p2, "callback":Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$AnalyzerFlutterApi$Reply;, "Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$AnalyzerFlutterApi$Reply<Ljava/lang/Void;>;"
    new-instance v0, Lio/flutter/plugin/common/BasicMessageChannel;

    iget-object v1, p0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$AnalyzerFlutterApi;->binaryMessenger:Lio/flutter/plugin/common/BinaryMessenger;

    .line 3386
    invoke-static {}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$AnalyzerFlutterApi;->getCodec()Lio/flutter/plugin/common/MessageCodec;

    move-result-object v2

    const-string v3, "dev.flutter.pigeon.AnalyzerFlutterApi.create"

    invoke-direct {v0, v1, v3, v2}, Lio/flutter/plugin/common/BasicMessageChannel;-><init>(Lio/flutter/plugin/common/BinaryMessenger;Ljava/lang/String;Lio/flutter/plugin/common/MessageCodec;)V

    .line 3387
    .local v0, "channel":Lio/flutter/plugin/common/BasicMessageChannel;, "Lio/flutter/plugin/common/BasicMessageChannel<Ljava/lang/Object;>;"
    new-instance v1, Ljava/util/ArrayList;

    .line 3388
    invoke-static {p1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    new-instance v2, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$AnalyzerFlutterApi$$ExternalSyntheticLambda0;

    invoke-direct {v2, p2}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$AnalyzerFlutterApi$$ExternalSyntheticLambda0;-><init>(Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$AnalyzerFlutterApi$Reply;)V

    .line 3387
    invoke-virtual {v0, v1, v2}, Lio/flutter/plugin/common/BasicMessageChannel;->send(Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V

    .line 3390
    return-void
.end method
