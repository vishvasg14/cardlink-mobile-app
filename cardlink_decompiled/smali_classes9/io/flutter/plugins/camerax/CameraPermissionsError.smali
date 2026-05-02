.class public Lio/flutter/plugins/camerax/CameraPermissionsError;
.super Ljava/lang/Object;
.source "CameraPermissionsError.java"


# instance fields
.field private final description:Ljava/lang/String;

.field private final errorCode:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .param p1, "errorCode"    # Ljava/lang/String;
    .param p2, "description"    # Ljava/lang/String;

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    iput-object p1, p0, Lio/flutter/plugins/camerax/CameraPermissionsError;->errorCode:Ljava/lang/String;

    .line 18
    iput-object p2, p0, Lio/flutter/plugins/camerax/CameraPermissionsError;->description:Ljava/lang/String;

    .line 19
    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 3
    .param p1, "obj"    # Ljava/lang/Object;

    .line 33
    instance-of v0, p1, Lio/flutter/plugins/camerax/CameraPermissionsError;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 34
    move-object v0, p1

    check-cast v0, Lio/flutter/plugins/camerax/CameraPermissionsError;

    iget-object v0, v0, Lio/flutter/plugins/camerax/CameraPermissionsError;->errorCode:Ljava/lang/String;

    iget-object v2, p0, Lio/flutter/plugins/camerax/CameraPermissionsError;->errorCode:Ljava/lang/String;

    invoke-static {v0, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Lio/flutter/plugins/camerax/CameraPermissionsError;

    iget-object v0, v0, Lio/flutter/plugins/camerax/CameraPermissionsError;->description:Ljava/lang/String;

    iget-object v2, p0, Lio/flutter/plugins/camerax/CameraPermissionsError;->description:Ljava/lang/String;

    .line 35
    invoke-static {v0, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    nop

    .line 34
    :goto_0
    return v1

    .line 38
    :cond_1
    return v1
.end method

.method public getDescription()Ljava/lang/String;
    .locals 1

    .line 28
    iget-object v0, p0, Lio/flutter/plugins/camerax/CameraPermissionsError;->description:Ljava/lang/String;

    return-object v0
.end method

.method public getErrorCode()Ljava/lang/String;
    .locals 1

    .line 23
    iget-object v0, p0, Lio/flutter/plugins/camerax/CameraPermissionsError;->errorCode:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .locals 2

    .line 43
    iget-object v0, p0, Lio/flutter/plugins/camerax/CameraPermissionsError;->errorCode:Ljava/lang/String;

    iget-object v1, p0, Lio/flutter/plugins/camerax/CameraPermissionsError;->description:Ljava/lang/String;

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method
