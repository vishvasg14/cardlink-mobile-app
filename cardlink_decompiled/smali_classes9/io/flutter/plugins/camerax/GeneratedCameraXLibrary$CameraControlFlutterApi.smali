.class public Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraControlFlutterApi;
.super Ljava/lang/Object;
.source "GeneratedCameraXLibrary.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/flutter/plugins/camerax/GeneratedCameraXLibrary;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "CameraControlFlutterApi"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraControlFlutterApi$Reply;
    }
.end annotation


# instance fields
.field private final binaryMessenger:Lio/flutter/plugin/common/BinaryMessenger;


# direct methods
.method public constructor <init>(Lio/flutter/plugin/common/BinaryMessenger;)V
    .locals 0
    .param p1, "argBinaryMessenger"    # Lio/flutter/plugin/common/BinaryMessenger;

    .line 3907
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3908
    iput-object p1, p0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraControlFlutterApi;->binaryMessenger:Lio/flutter/plugin/common/BinaryMessenger;

    .line 3909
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

    .line 3918
    new-instance v0, Lio/flutter/plugin/common/StandardMessageCodec;

    invoke-direct {v0}, Lio/flutter/plugin/common/StandardMessageCodec;-><init>()V

    return-object v0
.end method

.method static synthetic lambda$create$0(Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraControlFlutterApi$Reply;Ljava/lang/Object;)V
    .locals 1
    .param p0, "callback"    # Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraControlFlutterApi$Reply;
    .param p1, "channelReply"    # Ljava/lang/Object;

    .line 3927
    const/4 v0, 0x0

    invoke-interface {p0, v0}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraControlFlutterApi$Reply;->reply(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public create(Ljava/lang/Long;Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraControlFlutterApi$Reply;)V
    .locals 4
    .param p1, "identifierArg"    # Ljava/lang/Long;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Long;",
            "Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraControlFlutterApi$Reply<",
            "Ljava/lang/Void;",
            ">;)V"
        }
    .end annotation

    .line 3922
    .local p2, "callback":Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraControlFlutterApi$Reply;, "Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraControlFlutterApi$Reply<Ljava/lang/Void;>;"
    new-instance v0, Lio/flutter/plugin/common/BasicMessageChannel;

    iget-object v1, p0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraControlFlutterApi;->binaryMessenger:Lio/flutter/plugin/common/BinaryMessenger;

    .line 3924
    invoke-static {}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraControlFlutterApi;->getCodec()Lio/flutter/plugin/common/MessageCodec;

    move-result-object v2

    const-string v3, "dev.flutter.pigeon.CameraControlFlutterApi.create"

    invoke-direct {v0, v1, v3, v2}, Lio/flutter/plugin/common/BasicMessageChannel;-><init>(Lio/flutter/plugin/common/BinaryMessenger;Ljava/lang/String;Lio/flutter/plugin/common/MessageCodec;)V

    .line 3925
    .local v0, "channel":Lio/flutter/plugin/common/BasicMessageChannel;, "Lio/flutter/plugin/common/BasicMessageChannel<Ljava/lang/Object;>;"
    new-instance v1, Ljava/util/ArrayList;

    .line 3926
    invoke-static {p1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    new-instance v2, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraControlFlutterApi$$ExternalSyntheticLambda0;

    invoke-direct {v2, p2}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraControlFlutterApi$$ExternalSyntheticLambda0;-><init>(Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$CameraControlFlutterApi$Reply;)V

    .line 3925
    invoke-virtual {v0, v1, v2}, Lio/flutter/plugin/common/BasicMessageChannel;->send(Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V

    .line 3928
    return-void
.end method
