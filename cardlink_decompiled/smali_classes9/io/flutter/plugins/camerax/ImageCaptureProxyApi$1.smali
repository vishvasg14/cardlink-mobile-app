.class Lio/flutter/plugins/camerax/ImageCaptureProxyApi$1;
.super Ljava/lang/Object;
.source "ImageCaptureProxyApi.java"

# interfaces
.implements Landroidx/camera/core/ImageCapture$OnImageSavedCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/flutter/plugins/camerax/ImageCaptureProxyApi;->createOnImageSavedCallback(Ljava/io/File;Lio/flutter/plugins/camerax/SystemServicesManager;Lkotlin/jvm/functions/Function1;)Landroidx/camera/core/ImageCapture$OnImageSavedCallback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/flutter/plugins/camerax/ImageCaptureProxyApi;

.field final synthetic val$callback:Lkotlin/jvm/functions/Function1;

.field final synthetic val$file:Ljava/io/File;

.field final synthetic val$systemServicesManager:Lio/flutter/plugins/camerax/SystemServicesManager;


# direct methods
.method constructor <init>(Lio/flutter/plugins/camerax/ImageCaptureProxyApi;Ljava/io/File;Lkotlin/jvm/functions/Function1;Lio/flutter/plugins/camerax/SystemServicesManager;)V
    .locals 0
    .param p1, "this$0"    # Lio/flutter/plugins/camerax/ImageCaptureProxyApi;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 128
    iput-object p1, p0, Lio/flutter/plugins/camerax/ImageCaptureProxyApi$1;->this$0:Lio/flutter/plugins/camerax/ImageCaptureProxyApi;

    iput-object p2, p0, Lio/flutter/plugins/camerax/ImageCaptureProxyApi$1;->val$file:Ljava/io/File;

    iput-object p3, p0, Lio/flutter/plugins/camerax/ImageCaptureProxyApi$1;->val$callback:Lkotlin/jvm/functions/Function1;

    iput-object p4, p0, Lio/flutter/plugins/camerax/ImageCaptureProxyApi$1;->val$systemServicesManager:Lio/flutter/plugins/camerax/SystemServicesManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Landroidx/camera/core/ImageCaptureException;)V
    .locals 3
    .param p1, "exception"    # Landroidx/camera/core/ImageCaptureException;

    .line 136
    iget-object v0, p0, Lio/flutter/plugins/camerax/ImageCaptureProxyApi$1;->val$systemServicesManager:Lio/flutter/plugins/camerax/SystemServicesManager;

    iget-object v1, p0, Lio/flutter/plugins/camerax/ImageCaptureProxyApi$1;->this$0:Lio/flutter/plugins/camerax/ImageCaptureProxyApi;

    .line 137
    invoke-virtual {p1}, Landroidx/camera/core/ImageCaptureException;->getImageCaptureError()I

    move-result v2

    invoke-virtual {v1, v2}, Lio/flutter/plugins/camerax/ImageCaptureProxyApi;->getImageCaptureExceptionDescription(I)Ljava/lang/String;

    move-result-object v1

    .line 136
    invoke-virtual {v0, v1}, Lio/flutter/plugins/camerax/SystemServicesManager;->onCameraError(Ljava/lang/String;)V

    .line 138
    iget-object v0, p0, Lio/flutter/plugins/camerax/ImageCaptureProxyApi$1;->val$callback:Lkotlin/jvm/functions/Function1;

    invoke-static {p1, v0}, Lio/flutter/plugins/camerax/ResultCompat;->failure(Ljava/lang/Throwable;Ljava/lang/Object;)V

    .line 139
    return-void
.end method

.method public onImageSaved(Landroidx/camera/core/ImageCapture$OutputFileResults;)V
    .locals 2
    .param p1, "outputFileResults"    # Landroidx/camera/core/ImageCapture$OutputFileResults;

    .line 131
    iget-object v0, p0, Lio/flutter/plugins/camerax/ImageCaptureProxyApi$1;->val$file:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lio/flutter/plugins/camerax/ImageCaptureProxyApi$1;->val$callback:Lkotlin/jvm/functions/Function1;

    invoke-static {v0, v1}, Lio/flutter/plugins/camerax/ResultCompat;->success(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 132
    return-void
.end method
