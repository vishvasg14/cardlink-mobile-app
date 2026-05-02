.class public Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ImageProxyFlutterApi;
.super Ljava/lang/Object;
.source "GeneratedCameraXLibrary.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/flutter/plugins/camerax/GeneratedCameraXLibrary;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ImageProxyFlutterApi"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ImageProxyFlutterApi$Reply;
    }
.end annotation


# instance fields
.field private final binaryMessenger:Lio/flutter/plugin/common/BinaryMessenger;


# direct methods
.method public constructor <init>(Lio/flutter/plugin/common/BinaryMessenger;)V
    .locals 0
    .param p1, "argBinaryMessenger"    # Lio/flutter/plugin/common/BinaryMessenger;

    .line 3473
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3474
    iput-object p1, p0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ImageProxyFlutterApi;->binaryMessenger:Lio/flutter/plugin/common/BinaryMessenger;

    .line 3475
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

    .line 3484
    new-instance v0, Lio/flutter/plugin/common/StandardMessageCodec;

    invoke-direct {v0}, Lio/flutter/plugin/common/StandardMessageCodec;-><init>()V

    return-object v0
.end method

.method static synthetic lambda$create$0(Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ImageProxyFlutterApi$Reply;Ljava/lang/Object;)V
    .locals 1
    .param p0, "callback"    # Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ImageProxyFlutterApi$Reply;
    .param p1, "channelReply"    # Ljava/lang/Object;

    .line 3498
    const/4 v0, 0x0

    invoke-interface {p0, v0}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ImageProxyFlutterApi$Reply;->reply(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public create(Ljava/lang/Long;Ljava/lang/Long;Ljava/lang/Long;Ljava/lang/Long;Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ImageProxyFlutterApi$Reply;)V
    .locals 4
    .param p1, "identifierArg"    # Ljava/lang/Long;
    .param p2, "formatArg"    # Ljava/lang/Long;
    .param p3, "heightArg"    # Ljava/lang/Long;
    .param p4, "widthArg"    # Ljava/lang/Long;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Long;",
            "Ljava/lang/Long;",
            "Ljava/lang/Long;",
            "Ljava/lang/Long;",
            "Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ImageProxyFlutterApi$Reply<",
            "Ljava/lang/Void;",
            ">;)V"
        }
    .end annotation

    .line 3493
    .local p5, "callback":Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ImageProxyFlutterApi$Reply;, "Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ImageProxyFlutterApi$Reply<Ljava/lang/Void;>;"
    new-instance v0, Lio/flutter/plugin/common/BasicMessageChannel;

    iget-object v1, p0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ImageProxyFlutterApi;->binaryMessenger:Lio/flutter/plugin/common/BinaryMessenger;

    .line 3495
    invoke-static {}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ImageProxyFlutterApi;->getCodec()Lio/flutter/plugin/common/MessageCodec;

    move-result-object v2

    const-string v3, "dev.flutter.pigeon.ImageProxyFlutterApi.create"

    invoke-direct {v0, v1, v3, v2}, Lio/flutter/plugin/common/BasicMessageChannel;-><init>(Lio/flutter/plugin/common/BinaryMessenger;Ljava/lang/String;Lio/flutter/plugin/common/MessageCodec;)V

    .line 3496
    .local v0, "channel":Lio/flutter/plugin/common/BasicMessageChannel;, "Lio/flutter/plugin/common/BasicMessageChannel<Ljava/lang/Object;>;"
    new-instance v1, Ljava/util/ArrayList;

    const/4 v2, 0x4

    new-array v2, v2, [Ljava/lang/Long;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const/4 v3, 0x1

    aput-object p2, v2, v3

    const/4 v3, 0x2

    aput-object p3, v2, v3

    const/4 v3, 0x3

    aput-object p4, v2, v3

    .line 3497
    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    new-instance v2, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ImageProxyFlutterApi$$ExternalSyntheticLambda0;

    invoke-direct {v2, p5}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ImageProxyFlutterApi$$ExternalSyntheticLambda0;-><init>(Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ImageProxyFlutterApi$Reply;)V

    .line 3496
    invoke-virtual {v0, v1, v2}, Lio/flutter/plugin/common/BasicMessageChannel;->send(Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V

    .line 3499
    return-void
.end method
