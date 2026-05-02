.class public Lio/flutter/plugins/camerax/SystemServicesManagerProxyApi;
.super Lio/flutter/plugins/camerax/PigeonApiSystemServicesManager;
.source "SystemServicesManagerProxyApi.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/flutter/plugins/camerax/SystemServicesManagerProxyApi$SystemServicesManagerImpl;
    }
.end annotation


# direct methods
.method constructor <init>(Lio/flutter/plugins/camerax/ProxyApiRegistrar;)V
    .locals 0
    .param p1, "pigeonRegistrar"    # Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    .line 71
    invoke-direct {p0, p1}, Lio/flutter/plugins/camerax/PigeonApiSystemServicesManager;-><init>(Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;)V

    .line 72
    return-void
.end method

.method static synthetic lambda$requestCameraPermissions$0(Lkotlin/jvm/functions/Function1;ZLio/flutter/plugins/camerax/CameraPermissionsError;)V
    .locals 0
    .param p0, "callback"    # Lkotlin/jvm/functions/Function1;
    .param p1, "isSuccessful"    # Z
    .param p2, "error"    # Lio/flutter/plugins/camerax/CameraPermissionsError;

    .line 92
    invoke-static {p2, p0}, Lio/flutter/plugins/camerax/ResultCompat;->success(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic getPigeonRegistrar()Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;
    .locals 1

    .line 21
    invoke-virtual {p0}, Lio/flutter/plugins/camerax/SystemServicesManagerProxyApi;->getPigeonRegistrar()Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    move-result-object v0

    return-object v0
.end method

.method public getPigeonRegistrar()Lio/flutter/plugins/camerax/ProxyApiRegistrar;
    .locals 1

    .line 77
    invoke-super {p0}, Lio/flutter/plugins/camerax/PigeonApiSystemServicesManager;->getPigeonRegistrar()Lio/flutter/plugins/camerax/CameraXLibraryPigeonProxyApiRegistrar;

    move-result-object v0

    check-cast v0, Lio/flutter/plugins/camerax/ProxyApiRegistrar;

    return-object v0
.end method

.method public getTempFilePath(Lio/flutter/plugins/camerax/SystemServicesManager;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 5
    .param p1, "pigeonInstance"    # Lio/flutter/plugins/camerax/SystemServicesManager;
    .param p2, "prefix"    # Ljava/lang/String;
    .param p3, "suffix"    # Ljava/lang/String;

    .line 102
    :try_start_0
    invoke-virtual {p1, p2, p3}, Lio/flutter/plugins/camerax/SystemServicesManager;->getTempFilePath(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 103
    :catch_0
    move-exception v0

    .line 104
    .local v0, "e":Ljava/io/IOException;
    new-instance v1, Ljava/lang/RuntimeException;

    new-instance v2, Ljava/lang/Throwable;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "SystemServicesHostApiImpl.getTempFilePath encountered an exception: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3, v0}, Ljava/lang/Throwable;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    const-string v3, "getTempFilePath_failure"

    invoke-direct {v1, v3, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method public pigeon_defaultConstructor()Lio/flutter/plugins/camerax/SystemServicesManager;
    .locals 1

    .line 83
    new-instance v0, Lio/flutter/plugins/camerax/SystemServicesManagerProxyApi$SystemServicesManagerImpl;

    invoke-direct {v0, p0}, Lio/flutter/plugins/camerax/SystemServicesManagerProxyApi$SystemServicesManagerImpl;-><init>(Lio/flutter/plugins/camerax/SystemServicesManagerProxyApi;)V

    return-object v0
.end method

.method public requestCameraPermissions(Lio/flutter/plugins/camerax/SystemServicesManager;ZLkotlin/jvm/functions/Function1;)V
    .locals 2
    .param p1, "pigeonInstance"    # Lio/flutter/plugins/camerax/SystemServicesManager;
    .param p2, "enableAudio"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/flutter/plugins/camerax/SystemServicesManager;",
            "Z",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lkotlin/Result<",
            "+",
            "Lio/flutter/plugins/camerax/CameraPermissionsError;",
            ">;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    .line 91
    .local p3, "callback":Lkotlin/jvm/functions/Function1;, "Lkotlin/jvm/functions/Function1<-Lkotlin/Result<+Lio/flutter/plugins/camerax/CameraPermissionsError;>;Lkotlin/Unit;>;"
    nop

    .line 92
    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    new-instance v1, Lio/flutter/plugins/camerax/SystemServicesManagerProxyApi$$ExternalSyntheticLambda0;

    invoke-direct {v1, p3}, Lio/flutter/plugins/camerax/SystemServicesManagerProxyApi$$ExternalSyntheticLambda0;-><init>(Lkotlin/jvm/functions/Function1;)V

    .line 91
    invoke-virtual {p1, v0, v1}, Lio/flutter/plugins/camerax/SystemServicesManager;->requestCameraPermissions(Ljava/lang/Boolean;Lio/flutter/plugins/camerax/SystemServicesManager$PermissionsResultListener;)V

    .line 93
    return-void
.end method
