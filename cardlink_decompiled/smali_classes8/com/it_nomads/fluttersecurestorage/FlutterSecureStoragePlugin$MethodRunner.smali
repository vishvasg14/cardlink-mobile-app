.class Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin$MethodRunner;
.super Ljava/lang/Object;
.source "FlutterSecureStoragePlugin.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "MethodRunner"
.end annotation


# instance fields
.field private final call:Lio/flutter/plugin/common/MethodCall;

.field private final result:Lio/flutter/plugin/common/MethodChannel$Result;

.field final synthetic this$0:Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin;


# direct methods
.method constructor <init>(Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin;Lio/flutter/plugin/common/MethodCall;Lio/flutter/plugin/common/MethodChannel$Result;)V
    .locals 0
    .param p1, "this$0"    # Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin;
    .param p2, "call"    # Lio/flutter/plugin/common/MethodCall;
    .param p3, "result"    # Lio/flutter/plugin/common/MethodChannel$Result;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 118
    iput-object p1, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin$MethodRunner;->this$0:Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 119
    iput-object p2, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin$MethodRunner;->call:Lio/flutter/plugin/common/MethodCall;

    .line 120
    iput-object p3, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin$MethodRunner;->result:Lio/flutter/plugin/common/MethodChannel$Result;

    .line 121
    return-void
.end method

.method private handleException(Ljava/lang/Exception;)V
    .locals 5
    .param p1, "e"    # Ljava/lang/Exception;

    .line 199
    new-instance v0, Ljava/io/StringWriter;

    invoke-direct {v0}, Ljava/io/StringWriter;-><init>()V

    .line 200
    .local v0, "stringWriter":Ljava/io/StringWriter;
    new-instance v1, Ljava/io/PrintWriter;

    invoke-direct {v1, v0}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V

    invoke-virtual {p1, v1}, Ljava/lang/Exception;->printStackTrace(Ljava/io/PrintWriter;)V

    .line 201
    iget-object v1, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin$MethodRunner;->result:Lio/flutter/plugin/common/MethodChannel$Result;

    iget-object v2, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin$MethodRunner;->call:Lio/flutter/plugin/common/MethodCall;

    iget-object v2, v2, Lio/flutter/plugin/common/MethodCall;->method:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "Exception encountered"

    invoke-interface {v1, v4, v2, v3}, Lio/flutter/plugin/common/MethodChannel$Result;->error(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 202
    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 126
    const/4 v0, 0x0

    .line 128
    .local v0, "resetOnError":Z
    :try_start_0
    iget-object v1, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin$MethodRunner;->this$0:Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin;

    invoke-static {v1}, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin;->access$000(Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin;)Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;

    move-result-object v1

    iget-object v2, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin$MethodRunner;->call:Lio/flutter/plugin/common/MethodCall;

    iget-object v2, v2, Lio/flutter/plugin/common/MethodCall;->arguments:Ljava/lang/Object;

    check-cast v2, Ljava/util/Map;

    const-string v3, "options"

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map;

    iput-object v2, v1, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->options:Ljava/util/Map;

    .line 129
    iget-object v1, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin$MethodRunner;->this$0:Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin;

    invoke-static {v1}, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin;->access$000(Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin;)Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;

    move-result-object v1

    invoke-virtual {v1}, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->ensureOptions()V

    .line 130
    iget-object v1, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin$MethodRunner;->this$0:Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin;

    invoke-static {v1}, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin;->access$000(Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin;)Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;

    move-result-object v1

    invoke-virtual {v1}, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->getResetOnError()Z

    move-result v1

    move v0, v1

    .line 131
    iget-object v1, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin$MethodRunner;->call:Lio/flutter/plugin/common/MethodCall;

    iget-object v1, v1, Lio/flutter/plugin/common/MethodCall;->method:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v2

    sparse-switch v2, :sswitch_data_0

    :cond_0
    goto :goto_0

    :sswitch_0
    const-string v2, "readAll"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x2

    goto :goto_1

    :sswitch_1
    const-string v2, "containsKey"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x3

    goto :goto_1

    :sswitch_2
    const-string v2, "write"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    goto :goto_1

    :sswitch_3
    const-string v2, "read"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_1

    :sswitch_4
    const-string v2, "deleteAll"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x5

    goto :goto_1

    :sswitch_5
    const-string v2, "delete"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x4

    goto :goto_1

    :goto_0
    const/4 v1, -0x1

    :goto_1
    const/4 v2, 0x0

    packed-switch v1, :pswitch_data_0

    .line 179
    iget-object v1, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin$MethodRunner;->result:Lio/flutter/plugin/common/MethodChannel$Result;

    goto/16 :goto_2

    .line 174
    :pswitch_0
    iget-object v1, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin$MethodRunner;->this$0:Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin;

    invoke-static {v1}, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin;->access$000(Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin;)Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;

    move-result-object v1

    invoke-virtual {v1}, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->deleteAll()V

    .line 175
    iget-object v1, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin$MethodRunner;->result:Lio/flutter/plugin/common/MethodChannel$Result;

    invoke-interface {v1, v2}, Lio/flutter/plugin/common/MethodChannel$Result;->success(Ljava/lang/Object;)V

    .line 176
    goto/16 :goto_4

    .line 167
    :pswitch_1
    iget-object v1, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin$MethodRunner;->this$0:Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin;

    iget-object v3, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin$MethodRunner;->call:Lio/flutter/plugin/common/MethodCall;

    invoke-static {v1, v3}, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin;->access$100(Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin;Lio/flutter/plugin/common/MethodCall;)Ljava/lang/String;

    move-result-object v1

    .line 169
    .local v1, "key":Ljava/lang/String;
    iget-object v3, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin$MethodRunner;->this$0:Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin;

    invoke-static {v3}, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin;->access$000(Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin;)Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;

    move-result-object v3

    invoke-virtual {v3, v1}, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->delete(Ljava/lang/String;)V

    .line 170
    iget-object v3, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin$MethodRunner;->result:Lio/flutter/plugin/common/MethodChannel$Result;

    invoke-interface {v3, v2}, Lio/flutter/plugin/common/MethodChannel$Result;->success(Ljava/lang/Object;)V

    .line 171
    goto/16 :goto_4

    .line 160
    .end local v1    # "key":Ljava/lang/String;
    :pswitch_2
    iget-object v1, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin$MethodRunner;->this$0:Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin;

    iget-object v2, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin$MethodRunner;->call:Lio/flutter/plugin/common/MethodCall;

    invoke-static {v1, v2}, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin;->access$100(Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin;Lio/flutter/plugin/common/MethodCall;)Ljava/lang/String;

    move-result-object v1

    .line 162
    .restart local v1    # "key":Ljava/lang/String;
    iget-object v2, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin$MethodRunner;->this$0:Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin;

    invoke-static {v2}, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin;->access$000(Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin;)Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->containsKey(Ljava/lang/String;)Z

    move-result v2

    .line 163
    .local v2, "containsKey":Z
    iget-object v3, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin$MethodRunner;->result:Lio/flutter/plugin/common/MethodChannel$Result;

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-interface {v3, v4}, Lio/flutter/plugin/common/MethodChannel$Result;->success(Ljava/lang/Object;)V

    .line 164
    goto/16 :goto_4

    .line 156
    .end local v1    # "key":Ljava/lang/String;
    .end local v2    # "containsKey":Z
    :pswitch_3
    iget-object v1, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin$MethodRunner;->result:Lio/flutter/plugin/common/MethodChannel$Result;

    iget-object v2, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin$MethodRunner;->this$0:Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin;

    invoke-static {v2}, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin;->access$000(Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin;)Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;

    move-result-object v2

    invoke-virtual {v2}, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->readAll()Ljava/util/Map;

    move-result-object v2

    invoke-interface {v1, v2}, Lio/flutter/plugin/common/MethodChannel$Result;->success(Ljava/lang/Object;)V

    .line 157
    goto/16 :goto_4

    .line 145
    :pswitch_4
    iget-object v1, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin$MethodRunner;->this$0:Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin;

    iget-object v3, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin$MethodRunner;->call:Lio/flutter/plugin/common/MethodCall;

    invoke-static {v1, v3}, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin;->access$100(Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin;Lio/flutter/plugin/common/MethodCall;)Ljava/lang/String;

    move-result-object v1

    .line 147
    .restart local v1    # "key":Ljava/lang/String;
    iget-object v3, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin$MethodRunner;->this$0:Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin;

    invoke-static {v3}, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin;->access$000(Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin;)Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;

    move-result-object v3

    invoke-virtual {v3, v1}, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->containsKey(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 148
    iget-object v2, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin$MethodRunner;->this$0:Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin;

    invoke-static {v2}, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin;->access$000(Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin;)Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->read(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 149
    .local v2, "value":Ljava/lang/String;
    iget-object v3, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin$MethodRunner;->result:Lio/flutter/plugin/common/MethodChannel$Result;

    invoke-interface {v3, v2}, Lio/flutter/plugin/common/MethodChannel$Result;->success(Ljava/lang/Object;)V

    .line 150
    .end local v2    # "value":Ljava/lang/String;
    goto :goto_4

    .line 151
    :cond_1
    iget-object v3, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin$MethodRunner;->result:Lio/flutter/plugin/common/MethodChannel$Result;

    invoke-interface {v3, v2}, Lio/flutter/plugin/common/MethodChannel$Result;->success(Ljava/lang/Object;)V

    .line 153
    goto :goto_4

    .line 133
    .end local v1    # "key":Ljava/lang/String;
    :pswitch_5
    iget-object v1, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin$MethodRunner;->this$0:Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin;

    iget-object v3, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin$MethodRunner;->call:Lio/flutter/plugin/common/MethodCall;

    invoke-static {v1, v3}, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin;->access$100(Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin;Lio/flutter/plugin/common/MethodCall;)Ljava/lang/String;

    move-result-object v1

    .line 134
    .restart local v1    # "key":Ljava/lang/String;
    iget-object v3, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin$MethodRunner;->this$0:Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin;

    iget-object v4, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin$MethodRunner;->call:Lio/flutter/plugin/common/MethodCall;

    invoke-static {v3, v4}, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin;->access$200(Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin;Lio/flutter/plugin/common/MethodCall;)Ljava/lang/String;

    move-result-object v3

    .line 136
    .local v3, "value":Ljava/lang/String;
    if-eqz v3, :cond_2

    .line 137
    iget-object v4, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin$MethodRunner;->this$0:Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin;

    invoke-static {v4}, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin;->access$000(Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin;)Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;

    move-result-object v4

    invoke-virtual {v4, v1, v3}, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->write(Ljava/lang/String;Ljava/lang/String;)V

    .line 138
    iget-object v4, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin$MethodRunner;->result:Lio/flutter/plugin/common/MethodChannel$Result;

    invoke-interface {v4, v2}, Lio/flutter/plugin/common/MethodChannel$Result;->success(Ljava/lang/Object;)V

    goto :goto_4

    .line 140
    :cond_2
    iget-object v4, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin$MethodRunner;->result:Lio/flutter/plugin/common/MethodChannel$Result;

    const-string v5, "null"

    invoke-interface {v4, v5, v2, v2}, Lio/flutter/plugin/common/MethodChannel$Result;->error(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 142
    goto :goto_4

    .line 179
    .end local v1    # "key":Ljava/lang/String;
    .end local v3    # "value":Ljava/lang/String;
    :goto_2
    invoke-interface {v1}, Lio/flutter/plugin/common/MethodChannel$Result;->notImplemented()V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_4

    .line 184
    :catch_0
    move-exception v1

    .line 185
    .local v1, "e":Ljava/lang/Exception;
    if-eqz v0, :cond_3

    .line 187
    :try_start_1
    iget-object v2, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin$MethodRunner;->this$0:Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin;

    invoke-static {v2}, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin;->access$000(Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin;)Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;

    move-result-object v2

    invoke-virtual {v2}, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->deleteAll()V

    .line 188
    iget-object v2, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin$MethodRunner;->result:Lio/flutter/plugin/common/MethodChannel$Result;

    const-string v3, "Data has been reset"

    invoke-interface {v2, v3}, Lio/flutter/plugin/common/MethodChannel$Result;->success(Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_3

    .line 189
    :catch_1
    move-exception v2

    .line 190
    .local v2, "ex":Ljava/lang/Exception;
    invoke-direct {p0, v2}, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin$MethodRunner;->handleException(Ljava/lang/Exception;)V

    .line 191
    .end local v2    # "ex":Ljava/lang/Exception;
    :goto_3
    goto :goto_5

    .line 193
    :cond_3
    invoke-direct {p0, v1}, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStoragePlugin$MethodRunner;->handleException(Ljava/lang/Exception;)V

    goto :goto_5

    .line 182
    .end local v1    # "e":Ljava/lang/Exception;
    :catch_2
    move-exception v1

    .line 183
    .local v1, "e":Ljava/io/FileNotFoundException;
    const-string v2, "Creating sharedPrefs"

    invoke-virtual {v1}, Ljava/io/FileNotFoundException;->getLocalizedMessage()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 195
    .end local v1    # "e":Ljava/io/FileNotFoundException;
    :goto_4
    nop

    .line 196
    :goto_5
    return-void

    :sswitch_data_0
    .sparse-switch
        -0x4f997a55 -> :sswitch_5
        -0x1561e80a -> :sswitch_4
        0x355996 -> :sswitch_3
        0x6c257df -> :sswitch_2
        0xc6607c0 -> :sswitch_1
        0x4065382b -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
