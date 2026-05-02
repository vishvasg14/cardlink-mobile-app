.class public Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$FlutterError;
.super Ljava/lang/RuntimeException;
.source "GeneratedCameraXLibrary.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/flutter/plugins/camerax/GeneratedCameraXLibrary;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "FlutterError"
.end annotation


# instance fields
.field public final code:Ljava/lang/String;

.field public final details:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 0
    .param p1, "code"    # Ljava/lang/String;
    .param p2, "message"    # Ljava/lang/String;
    .param p3, "details"    # Ljava/lang/Object;

    .line 38
    invoke-direct {p0, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 39
    iput-object p1, p0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$FlutterError;->code:Ljava/lang/String;

    .line 40
    iput-object p3, p0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$FlutterError;->details:Ljava/lang/Object;

    .line 41
    return-void
.end method
