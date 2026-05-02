.class public final Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQualityData$Builder;
.super Ljava/lang/Object;
.source "GeneratedCameraXLibrary.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQualityData;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private quality:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQuality;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 546
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public build()Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQualityData;
    .locals 2

    .line 556
    new-instance v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQualityData;

    invoke-direct {v0}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQualityData;-><init>()V

    .line 557
    .local v0, "pigeonReturn":Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQualityData;
    iget-object v1, p0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQualityData$Builder;->quality:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQuality;

    invoke-virtual {v0, v1}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQualityData;->setQuality(Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQuality;)V

    .line 558
    return-object v0
.end method

.method public setQuality(Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQuality;)Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQualityData$Builder;
    .locals 0
    .param p1, "setterArg"    # Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQuality;

    .line 551
    iput-object p1, p0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQualityData$Builder;->quality:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$VideoQuality;

    .line 552
    return-object p0
.end method
