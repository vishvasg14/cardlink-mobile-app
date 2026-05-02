.class public Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$PendingRecordingFlutterApi;
.super Ljava/lang/Object;
.source "GeneratedCameraXLibrary.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/flutter/plugins/camerax/GeneratedCameraXLibrary;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "PendingRecordingFlutterApi"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$PendingRecordingFlutterApi$Reply;
    }
.end annotation


# instance fields
.field private final binaryMessenger:Lio/flutter/plugin/common/BinaryMessenger;


# direct methods
.method public constructor <init>(Lio/flutter/plugin/common/BinaryMessenger;)V
    .locals 0
    .param p1, "argBinaryMessenger"    # Lio/flutter/plugin/common/BinaryMessenger;

    .line 2270
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2271
    iput-object p1, p0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$PendingRecordingFlutterApi;->binaryMessenger:Lio/flutter/plugin/common/BinaryMessenger;

    .line 2272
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

    .line 2281
    sget-object v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$PendingRecordingFlutterApiCodec;->INSTANCE:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$PendingRecordingFlutterApiCodec;

    return-object v0
.end method

.method static synthetic lambda$create$0(Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$PendingRecordingFlutterApi$Reply;Ljava/lang/Object;)V
    .locals 1
    .param p0, "callback"    # Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$PendingRecordingFlutterApi$Reply;
    .param p1, "channelReply"    # Ljava/lang/Object;

    .line 2290
    const/4 v0, 0x0

    invoke-interface {p0, v0}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$PendingRecordingFlutterApi$Reply;->reply(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$onVideoRecordingEvent$1(Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$PendingRecordingFlutterApi$Reply;Ljava/lang/Object;)V
    .locals 1
    .param p0, "callback"    # Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$PendingRecordingFlutterApi$Reply;
    .param p1, "channelReply"    # Ljava/lang/Object;

    .line 2302
    const/4 v0, 0x0

    invoke-interface {p0, v0}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$PendingRecordingFlutterApi$Reply;->reply(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public create(Ljava/lang/Long;Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$PendingRecordingFlutterApi$Reply;)V
    .locals 4
    .param p1, "identifierArg"    # Ljava/lang/Long;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Long;",
            "Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$PendingRecordingFlutterApi$Reply<",
            "Ljava/lang/Void;",
            ">;)V"
        }
    .end annotation

    .line 2285
    .local p2, "callback":Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$PendingRecordingFlutterApi$Reply;, "Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$PendingRecordingFlutterApi$Reply<Ljava/lang/Void;>;"
    new-instance v0, Lio/flutter/plugin/common/BasicMessageChannel;

    iget-object v1, p0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$PendingRecordingFlutterApi;->binaryMessenger:Lio/flutter/plugin/common/BinaryMessenger;

    .line 2287
    invoke-static {}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$PendingRecordingFlutterApi;->getCodec()Lio/flutter/plugin/common/MessageCodec;

    move-result-object v2

    const-string v3, "dev.flutter.pigeon.PendingRecordingFlutterApi.create"

    invoke-direct {v0, v1, v3, v2}, Lio/flutter/plugin/common/BasicMessageChannel;-><init>(Lio/flutter/plugin/common/BinaryMessenger;Ljava/lang/String;Lio/flutter/plugin/common/MessageCodec;)V

    .line 2288
    .local v0, "channel":Lio/flutter/plugin/common/BasicMessageChannel;, "Lio/flutter/plugin/common/BasicMessageChannel<Ljava/lang/Object;>;"
    new-instance v1, Ljava/util/ArrayList;

    .line 2289
    invoke-static {p1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    new-instance v2, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$PendingRecordingFlutterApi$$ExternalSyntheticLambda1;

    invoke-direct {v2, p2}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$PendingRecordingFlutterApi$$ExternalSyntheticLambda1;-><init>(Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$PendingRecordingFlutterApi$Reply;)V

    .line 2288
    invoke-virtual {v0, v1, v2}, Lio/flutter/plugin/common/BasicMessageChannel;->send(Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V

    .line 2291
    return-void
.end method

.method public onVideoRecordingEvent(Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoRecordEventData;Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$PendingRecordingFlutterApi$Reply;)V
    .locals 4
    .param p1, "eventArg"    # Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoRecordEventData;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoRecordEventData;",
            "Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$PendingRecordingFlutterApi$Reply<",
            "Ljava/lang/Void;",
            ">;)V"
        }
    .end annotation

    .line 2295
    .local p2, "callback":Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$PendingRecordingFlutterApi$Reply;, "Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$PendingRecordingFlutterApi$Reply<Ljava/lang/Void;>;"
    new-instance v0, Lio/flutter/plugin/common/BasicMessageChannel;

    iget-object v1, p0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$PendingRecordingFlutterApi;->binaryMessenger:Lio/flutter/plugin/common/BinaryMessenger;

    .line 2299
    invoke-static {}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$PendingRecordingFlutterApi;->getCodec()Lio/flutter/plugin/common/MessageCodec;

    move-result-object v2

    const-string v3, "dev.flutter.pigeon.PendingRecordingFlutterApi.onVideoRecordingEvent"

    invoke-direct {v0, v1, v3, v2}, Lio/flutter/plugin/common/BasicMessageChannel;-><init>(Lio/flutter/plugin/common/BinaryMessenger;Ljava/lang/String;Lio/flutter/plugin/common/MessageCodec;)V

    .line 2300
    .local v0, "channel":Lio/flutter/plugin/common/BasicMessageChannel;, "Lio/flutter/plugin/common/BasicMessageChannel<Ljava/lang/Object;>;"
    new-instance v1, Ljava/util/ArrayList;

    .line 2301
    invoke-static {p1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    new-instance v2, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$PendingRecordingFlutterApi$$ExternalSyntheticLambda0;

    invoke-direct {v2, p2}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$PendingRecordingFlutterApi$$ExternalSyntheticLambda0;-><init>(Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$PendingRecordingFlutterApi$Reply;)V

    .line 2300
    invoke-virtual {v0, v1, v2}, Lio/flutter/plugin/common/BasicMessageChannel;->send(Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V

    .line 2303
    return-void
.end method
