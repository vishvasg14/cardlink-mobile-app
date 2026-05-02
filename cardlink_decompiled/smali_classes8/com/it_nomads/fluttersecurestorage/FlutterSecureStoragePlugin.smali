.class public Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin;
.super Ljava/lang/Object;
.source "FlutterSecureStoragePlugin.java"

# interfaces
.implements Lio/flutter/plugin/common/MethodChannel$MethodCallHandler;
.implements Lio/flutter/embedding/engine/plugins/FlutterPlugin;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin$MethodResultWrapper;,
        Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin$MethodRunner;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "FlutterSecureStoragePl"


# instance fields
.field private channel:Lio/flutter/plugin/common/MethodChannel;

.field private secureStorage:Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;

.field private workerThread:Landroid/os/HandlerThread;

.field private workerThreadHandler:Landroid/os/Handler;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin;)Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;
    .locals 1
    .param p0, "x0"    # Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin;

    .line 24
    iget-object v0, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin;->secureStorage:Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;

    return-object v0
.end method

.method static synthetic access$100(Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin;Lio/flutter/plugin/common/MethodCall;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin;
    .param p1, "x1"    # Lio/flutter/plugin/common/MethodCall;

    .line 24
    invoke-direct {p0, p1}, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin;->getKeyFromCall(Lio/flutter/plugin/common/MethodCall;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$200(Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin;Lio/flutter/plugin/common/MethodCall;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin;
    .param p1, "x1"    # Lio/flutter/plugin/common/MethodCall;

    .line 24
    invoke-direct {p0, p1}, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin;->getValueFromCall(Lio/flutter/plugin/common/MethodCall;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private getKeyFromCall(Lio/flutter/plugin/common/MethodCall;)Ljava/lang/String;
    .locals 3
    .param p1, "call"    # Lio/flutter/plugin/common/MethodCall;

    .line 73
    iget-object v0, p1, Lio/flutter/plugin/common/MethodCall;->arguments:Ljava/lang/Object;

    check-cast v0, Ljava/util/Map;

    .line 74
    .local v0, "arguments":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    iget-object v1, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin;->secureStorage:Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;

    const-string v2, "key"

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->addPrefixToKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method private getValueFromCall(Lio/flutter/plugin/common/MethodCall;)Ljava/lang/String;
    .locals 2
    .param p1, "call"    # Lio/flutter/plugin/common/MethodCall;

    .line 79
    iget-object v0, p1, Lio/flutter/plugin/common/MethodCall;->arguments:Ljava/lang/Object;

    check-cast v0, Ljava/util/Map;

    .line 80
    .local v0, "arguments":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    const-string v1, "value"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    return-object v1
.end method


# virtual methods
.method public initInstance(Lio/flutter/plugin/common/BinaryMessenger;Landroid/content/Context;)V
    .locals 3
    .param p1, "messenger"    # Lio/flutter/plugin/common/BinaryMessenger;
    .param p2, "context"    # Landroid/content/Context;

    .line 34
    :try_start_0
    new-instance v0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    invoke-direct {v0, p2, v1}, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;-><init>(Landroid/content/Context;Ljava/util/Map;)V

    iput-object v0, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin;->secureStorage:Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;

    .line 36
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "com.it_nomads.fluttersecurestorage.worker"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin;->workerThread:Landroid/os/HandlerThread;

    .line 37
    iget-object v0, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin;->workerThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 38
    new-instance v0, Landroid/os/Handler;

    iget-object v1, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin;->workerThread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin;->workerThreadHandler:Landroid/os/Handler;

    .line 40
    new-instance v0, Lio/flutter/plugin/common/MethodChannel;

    const-string v1, "plugins.it_nomads.com/flutter_secure_storage"

    invoke-direct {v0, p1, v1}, Lio/flutter/plugin/common/MethodChannel;-><init>(Lio/flutter/plugin/common/BinaryMessenger;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin;->channel:Lio/flutter/plugin/common/MethodChannel;

    .line 41
    iget-object v0, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin;->channel:Lio/flutter/plugin/common/MethodChannel;

    invoke-virtual {v0, p0}, Lio/flutter/plugin/common/MethodChannel;->setMethodCallHandler(Lio/flutter/plugin/common/MethodChannel$MethodCallHandler;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 44
    goto :goto_0

    .line 42
    :catch_0
    move-exception v0

    .line 43
    .local v0, "e":Ljava/lang/Exception;
    const-string v1, "FlutterSecureStoragePl"

    const-string v2, "Registration failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 45
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_0
    return-void
.end method

.method public onAttachedToEngine(Lio/flutter/embedding/engine/plugins/FlutterPlugin$FlutterPluginBinding;)V
    .locals 2
    .param p1, "binding"    # Lio/flutter/embedding/engine/plugins/FlutterPlugin$FlutterPluginBinding;

    .line 49
    invoke-virtual {p1}, Lio/flutter/embedding/engine/plugins/FlutterPlugin$FlutterPluginBinding;->getBinaryMessenger()Lio/flutter/plugin/common/BinaryMessenger;

    move-result-object v0

    invoke-virtual {p1}, Lio/flutter/embedding/engine/plugins/FlutterPlugin$FlutterPluginBinding;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin;->initInstance(Lio/flutter/plugin/common/BinaryMessenger;Landroid/content/Context;)V

    .line 50
    return-void
.end method

.method public onDetachedFromEngine(Lio/flutter/embedding/engine/plugins/FlutterPlugin$FlutterPluginBinding;)V
    .locals 2
    .param p1, "binding"    # Lio/flutter/embedding/engine/plugins/FlutterPlugin$FlutterPluginBinding;

    .line 54
    iget-object v0, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin;->channel:Lio/flutter/plugin/common/MethodChannel;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 55
    iget-object v0, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin;->workerThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->quitSafely()Z

    .line 56
    iput-object v1, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin;->workerThread:Landroid/os/HandlerThread;

    .line 58
    iget-object v0, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin;->channel:Lio/flutter/plugin/common/MethodChannel;

    invoke-virtual {v0, v1}, Lio/flutter/plugin/common/MethodChannel;->setMethodCallHandler(Lio/flutter/plugin/common/MethodChannel$MethodCallHandler;)V

    .line 59
    iput-object v1, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin;->channel:Lio/flutter/plugin/common/MethodChannel;

    .line 61
    :cond_0
    iput-object v1, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin;->secureStorage:Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;

    .line 62
    return-void
.end method

.method public onMethodCall(Lio/flutter/plugin/common/MethodCall;Lio/flutter/plugin/common/MethodChannel$Result;)V
    .locals 3
    .param p1, "call"    # Lio/flutter/plugin/common/MethodCall;
    .param p2, "rawResult"    # Lio/flutter/plugin/common/MethodChannel$Result;

    .line 66
    new-instance v0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin$MethodResultWrapper;

    invoke-direct {v0, p2}, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin$MethodResultWrapper;-><init>(Lio/flutter/plugin/common/MethodChannel$Result;)V

    .line 68
    .local v0, "result":Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin$MethodResultWrapper;
    iget-object v1, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin;->workerThreadHandler:Landroid/os/Handler;

    new-instance v2, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin$MethodRunner;

    invoke-direct {v2, p0, p1, v0}, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin$MethodRunner;-><init>(Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin;Lio/flutter/plugin/common/MethodCall;Lio/flutter/plugin/common/MethodChannel$Result;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 69
    return-void
.end method
