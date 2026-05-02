.class public final Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ResolutionInfo$Builder;
.super Ljava/lang/Object;
.source "GeneratedCameraXLibrary.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ResolutionInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private height:Ljava/lang/Long;

.field private width:Ljava/lang/Long;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 224
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public build()Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ResolutionInfo;
    .locals 2

    .line 241
    new-instance v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ResolutionInfo;

    invoke-direct {v0}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ResolutionInfo;-><init>()V

    .line 242
    .local v0, "pigeonReturn":Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ResolutionInfo;
    iget-object v1, p0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ResolutionInfo$Builder;->width:Ljava/lang/Long;

    invoke-virtual {v0, v1}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ResolutionInfo;->setWidth(Ljava/lang/Long;)V

    .line 243
    iget-object v1, p0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ResolutionInfo$Builder;->height:Ljava/lang/Long;

    invoke-virtual {v0, v1}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ResolutionInfo;->setHeight(Ljava/lang/Long;)V

    .line 244
    return-object v0
.end method

.method public setHeight(Ljava/lang/Long;)Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ResolutionInfo$Builder;
    .locals 0
    .param p1, "setterArg"    # Ljava/lang/Long;

    .line 236
    iput-object p1, p0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ResolutionInfo$Builder;->height:Ljava/lang/Long;

    .line 237
    return-object p0
.end method

.method public setWidth(Ljava/lang/Long;)Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ResolutionInfo$Builder;
    .locals 0
    .param p1, "setterArg"    # Ljava/lang/Long;

    .line 229
    iput-object p1, p0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ResolutionInfo$Builder;->width:Ljava/lang/Long;

    .line 230
    return-object p0
.end method
