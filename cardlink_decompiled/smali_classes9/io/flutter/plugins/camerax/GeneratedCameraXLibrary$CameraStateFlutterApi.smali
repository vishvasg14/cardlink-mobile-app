.class public Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateFlutterApi;
.super Ljava/lang/Object;
.source "GeneratedCameraXLibrary.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/flutter/plugins/camerax/GeneratedCameraXLibrary;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "CameraStateFlutterApi"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateFlutterApi$Reply;
    }
.end annotation


# instance fields
.field private final binaryMessenger:Lio/flutter/plugin/common/BinaryMessenger;


# direct methods
.method public constructor <init>(Lio/flutter/plugin/common/BinaryMessenger;)V
    .locals 0
    .param p1, "argBinaryMessenger"    # Lio/flutter/plugin/common/BinaryMessenger;

    .line 2799
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2800
    iput-object p1, p0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateFlutterApi;->binaryMessenger:Lio/flutter/plugin/common/BinaryMessenger;

    .line 2801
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

    .line 2810
    sget-object v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateFlutterApiCodec;->INSTANCE:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateFlutterApiCodec;

    return-object v0
.end method

.method static synthetic lambda$create$0(Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateFlutterApi$Reply;Ljava/lang/Object;)V
    .locals 1
    .param p0, "callback"    # Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateFlutterApi$Reply;
    .param p1, "channelReply"    # Ljava/lang/Object;

    .line 2823
    const/4 v0, 0x0

    invoke-interface {p0, v0}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateFlutterApi$Reply;->reply(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public create(Ljava/lang/Long;Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateTypeData;Ljava/lang/Long;Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateFlutterApi$Reply;)V
    .locals 4
    .param p1, "identifierArg"    # Ljava/lang/Long;
    .param p2, "typeArg"    # Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateTypeData;
    .param p3, "errorIdentifierArg"    # Ljava/lang/Long;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Long;",
            "Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateTypeData;",
            "Ljava/lang/Long;",
            "Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateFlutterApi$Reply<",
            "Ljava/lang/Void;",
            ">;)V"
        }
    .end annotation

    .line 2818
    .local p4, "callback":Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateFlutterApi$Reply;, "Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateFlutterApi$Reply<Ljava/lang/Void;>;"
    new-instance v0, Lio/flutter/plugin/common/BasicMessageChannel;

    iget-object v1, p0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateFlutterApi;->binaryMessenger:Lio/flutter/plugin/common/BinaryMessenger;

    .line 2820
    invoke-static {}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateFlutterApi;->getCodec()Lio/flutter/plugin/common/MessageCodec;

    move-result-object v2

    const-string v3, "dev.flutter.pigeon.CameraStateFlutterApi.create"

    invoke-direct {v0, v1, v3, v2}, Lio/flutter/plugin/common/BasicMessageChannel;-><init>(Lio/flutter/plugin/common/BinaryMessenger;Ljava/lang/String;Lio/flutter/plugin/common/MessageCodec;)V

    .line 2821
    .local v0, "channel":Lio/flutter/plugin/common/BasicMessageChannel;, "Lio/flutter/plugin/common/BasicMessageChannel<Ljava/lang/Object;>;"
    new-instance v1, Ljava/util/ArrayList;

    filled-new-array {p1, p2, p3}, [Ljava/lang/Object;

    move-result-object v2

    .line 2822
    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    new-instance v2, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateFlutterApi$$ExternalSyntheticLambda0;

    invoke-direct {v2, p4}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateFlutterApi$$ExternalSyntheticLambda0;-><init>(Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraStateFlutterApi$Reply;)V

    .line 2821
    invoke-virtual {v0, v1, v2}, Lio/flutter/plugin/common/BasicMessageChannel;->send(Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V

    .line 2824
    return-void
.end method
