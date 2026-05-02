.class Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ProcessCameraProviderHostApi$1;
.super Ljava/lang/Object;
.source "GeneratedCameraXLibrary.java"

# interfaces
.implements Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$Result;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ProcessCameraProviderHostApi;->setup(Lio/flutter/plugin/common/BinaryMessenger;Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ProcessCameraProviderHostApi;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$Result<",
        "Ljava/lang/Long;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic val$reply:Lio/flutter/plugin/common/BasicMessageChannel$Reply;

.field final synthetic val$wrapped:Ljava/util/ArrayList;


# direct methods
.method constructor <init>(Ljava/util/ArrayList;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1125
    iput-object p1, p0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ProcessCameraProviderHostApi$1;->val$wrapped:Ljava/util/ArrayList;

    iput-object p2, p0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ProcessCameraProviderHostApi$1;->val$reply:Lio/flutter/plugin/common/BasicMessageChannel$Reply;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public error(Ljava/lang/Throwable;)V
    .locals 2
    .param p1, "error"    # Ljava/lang/Throwable;

    .line 1132
    invoke-static {p1}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary;->wrapError(Ljava/lang/Throwable;)Ljava/util/ArrayList;

    move-result-object v0

    .line 1133
    .local v0, "wrappedError":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    iget-object v1, p0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ProcessCameraProviderHostApi$1;->val$reply:Lio/flutter/plugin/common/BasicMessageChannel$Reply;

    invoke-interface {v1, v0}, Lio/flutter/plugin/common/BasicMessageChannel$Reply;->reply(Ljava/lang/Object;)V

    .line 1134
    return-void
.end method

.method public success(Ljava/lang/Long;)V
    .locals 2
    .param p1, "result"    # Ljava/lang/Long;

    .line 1127
    iget-object v0, p0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ProcessCameraProviderHostApi$1;->val$wrapped:Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 1128
    iget-object v0, p0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ProcessCameraProviderHostApi$1;->val$reply:Lio/flutter/plugin/common/BasicMessageChannel$Reply;

    iget-object v1, p0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ProcessCameraProviderHostApi$1;->val$wrapped:Ljava/util/ArrayList;

    invoke-interface {v0, v1}, Lio/flutter/plugin/common/BasicMessageChannel$Reply;->reply(Ljava/lang/Object;)V

    .line 1129
    return-void
.end method

.method public bridge synthetic success(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 1125
    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p0, p1}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ProcessCameraProviderHostApi$1;->success(Ljava/lang/Long;)V

    return-void
.end method
