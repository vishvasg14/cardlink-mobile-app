.class Lio/flutter/plugins/camerax/CameraXLibraryPigeonCodec;
.super Lio/flutter/plugin/common/StandardMessageCodec;
.source "CameraXLibrary.g.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nCameraXLibrary.g.kt\nKotlin\n*S Kotlin\n*F\n+ 1 CameraXLibrary.g.kt\nio/flutter/plugins/camerax/CameraXLibraryPigeonCodec\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,7681:1\n1#2:7682\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000,\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0005\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u0012\u0018\u00002\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u001a\u0010\u0004\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\tH\u0014J\u001a\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\r2\u0008\u0010\u000e\u001a\u0004\u0018\u00010\u0005H\u0014\u00a8\u0006\u000f"
    }
    d2 = {
        "Lio/flutter/plugins/camerax/CameraXLibraryPigeonCodec;",
        "Lio/flutter/plugin/common/StandardMessageCodec;",
        "<init>",
        "()V",
        "readValueOfType",
        "",
        "type",
        "",
        "buffer",
        "Ljava/nio/ByteBuffer;",
        "writeValue",
        "",
        "stream",
        "Ljava/io/ByteArrayOutputStream;",
        "value",
        "camera_android_camerax_debug"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1527
    invoke-direct {p0}, Lio/flutter/plugin/common/StandardMessageCodec;-><init>()V

    return-void
.end method


# virtual methods
.method protected readValueOfType(BLjava/nio/ByteBuffer;)Ljava/lang/Object;
    .locals 5
    .param p1, "type"    # B
    .param p2, "buffer"    # Ljava/nio/ByteBuffer;

    const-string v0, "buffer"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1529
    nop

    .line 1530
    const/16 v0, -0x7f

    const/4 v1, 0x0

    if-ne p1, v0, :cond_1

    .line 1531
    invoke-virtual {p0, p2}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonCodec;->readValue(Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    if-eqz v0, :cond_0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    .line 7682
    .local v0, "it":J
    const/4 v2, 0x0

    .line 1531
    .local v2, "$i$a$-let-CameraXLibraryPigeonCodec$readValueOfType$1":I
    sget-object v3, Lio/flutter/plugins/camerax/InfoSupportedHardwareLevel;->Companion:Lio/flutter/plugins/camerax/InfoSupportedHardwareLevel$Companion;

    long-to-int v4, v0

    invoke-virtual {v3, v4}, Lio/flutter/plugins/camerax/InfoSupportedHardwareLevel$Companion;->ofRaw(I)Lio/flutter/plugins/camerax/InfoSupportedHardwareLevel;

    move-result-object v1

    .end local v0    # "it":J
    .end local v2    # "$i$a$-let-CameraXLibraryPigeonCodec$readValueOfType$1":I
    :cond_0
    return-object v1

    .line 1533
    :cond_1
    const/16 v0, -0x7e

    if-ne p1, v0, :cond_3

    .line 1534
    invoke-virtual {p0, p2}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonCodec;->readValue(Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    if-eqz v0, :cond_2

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    .line 7682
    .restart local v0    # "it":J
    const/4 v2, 0x0

    .line 1534
    .local v2, "$i$a$-let-CameraXLibraryPigeonCodec$readValueOfType$2":I
    sget-object v3, Lio/flutter/plugins/camerax/AspectRatio;->Companion:Lio/flutter/plugins/camerax/AspectRatio$Companion;

    long-to-int v4, v0

    invoke-virtual {v3, v4}, Lio/flutter/plugins/camerax/AspectRatio$Companion;->ofRaw(I)Lio/flutter/plugins/camerax/AspectRatio;

    move-result-object v1

    .end local v0    # "it":J
    .end local v2    # "$i$a$-let-CameraXLibraryPigeonCodec$readValueOfType$2":I
    :cond_2
    return-object v1

    .line 1536
    :cond_3
    const/16 v0, -0x7d

    if-ne p1, v0, :cond_5

    .line 1537
    invoke-virtual {p0, p2}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonCodec;->readValue(Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    if-eqz v0, :cond_4

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    .line 7682
    .restart local v0    # "it":J
    const/4 v2, 0x0

    .line 1537
    .local v2, "$i$a$-let-CameraXLibraryPigeonCodec$readValueOfType$3":I
    sget-object v3, Lio/flutter/plugins/camerax/CameraStateType;->Companion:Lio/flutter/plugins/camerax/CameraStateType$Companion;

    long-to-int v4, v0

    invoke-virtual {v3, v4}, Lio/flutter/plugins/camerax/CameraStateType$Companion;->ofRaw(I)Lio/flutter/plugins/camerax/CameraStateType;

    move-result-object v1

    .end local v0    # "it":J
    .end local v2    # "$i$a$-let-CameraXLibraryPigeonCodec$readValueOfType$3":I
    :cond_4
    return-object v1

    .line 1539
    :cond_5
    const/16 v0, -0x7c

    if-ne p1, v0, :cond_7

    .line 1540
    invoke-virtual {p0, p2}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonCodec;->readValue(Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    if-eqz v0, :cond_6

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    .line 7682
    .restart local v0    # "it":J
    const/4 v2, 0x0

    .line 1540
    .local v2, "$i$a$-let-CameraXLibraryPigeonCodec$readValueOfType$4":I
    sget-object v3, Lio/flutter/plugins/camerax/LiveDataSupportedType;->Companion:Lio/flutter/plugins/camerax/LiveDataSupportedType$Companion;

    long-to-int v4, v0

    invoke-virtual {v3, v4}, Lio/flutter/plugins/camerax/LiveDataSupportedType$Companion;->ofRaw(I)Lio/flutter/plugins/camerax/LiveDataSupportedType;

    move-result-object v1

    .end local v0    # "it":J
    .end local v2    # "$i$a$-let-CameraXLibraryPigeonCodec$readValueOfType$4":I
    :cond_6
    return-object v1

    .line 1542
    :cond_7
    const/16 v0, -0x7b

    if-ne p1, v0, :cond_9

    .line 1543
    invoke-virtual {p0, p2}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonCodec;->readValue(Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    if-eqz v0, :cond_8

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    .line 7682
    .restart local v0    # "it":J
    const/4 v2, 0x0

    .line 1543
    .local v2, "$i$a$-let-CameraXLibraryPigeonCodec$readValueOfType$5":I
    sget-object v3, Lio/flutter/plugins/camerax/VideoQuality;->Companion:Lio/flutter/plugins/camerax/VideoQuality$Companion;

    long-to-int v4, v0

    invoke-virtual {v3, v4}, Lio/flutter/plugins/camerax/VideoQuality$Companion;->ofRaw(I)Lio/flutter/plugins/camerax/VideoQuality;

    move-result-object v1

    .end local v0    # "it":J
    .end local v2    # "$i$a$-let-CameraXLibraryPigeonCodec$readValueOfType$5":I
    :cond_8
    return-object v1

    .line 1545
    :cond_9
    const/16 v0, -0x7a

    if-ne p1, v0, :cond_b

    .line 1546
    invoke-virtual {p0, p2}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonCodec;->readValue(Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    if-eqz v0, :cond_a

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    .line 7682
    .restart local v0    # "it":J
    const/4 v2, 0x0

    .line 1546
    .local v2, "$i$a$-let-CameraXLibraryPigeonCodec$readValueOfType$6":I
    sget-object v3, Lio/flutter/plugins/camerax/MeteringMode;->Companion:Lio/flutter/plugins/camerax/MeteringMode$Companion;

    long-to-int v4, v0

    invoke-virtual {v3, v4}, Lio/flutter/plugins/camerax/MeteringMode$Companion;->ofRaw(I)Lio/flutter/plugins/camerax/MeteringMode;

    move-result-object v1

    .end local v0    # "it":J
    .end local v2    # "$i$a$-let-CameraXLibraryPigeonCodec$readValueOfType$6":I
    :cond_a
    return-object v1

    .line 1548
    :cond_b
    const/16 v0, -0x79

    if-ne p1, v0, :cond_d

    .line 1549
    invoke-virtual {p0, p2}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonCodec;->readValue(Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    if-eqz v0, :cond_c

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    .line 7682
    .restart local v0    # "it":J
    const/4 v2, 0x0

    .line 1549
    .local v2, "$i$a$-let-CameraXLibraryPigeonCodec$readValueOfType$7":I
    sget-object v3, Lio/flutter/plugins/camerax/LensFacing;->Companion:Lio/flutter/plugins/camerax/LensFacing$Companion;

    long-to-int v4, v0

    invoke-virtual {v3, v4}, Lio/flutter/plugins/camerax/LensFacing$Companion;->ofRaw(I)Lio/flutter/plugins/camerax/LensFacing;

    move-result-object v1

    .end local v0    # "it":J
    .end local v2    # "$i$a$-let-CameraXLibraryPigeonCodec$readValueOfType$7":I
    :cond_c
    return-object v1

    .line 1551
    :cond_d
    const/16 v0, -0x78

    if-ne p1, v0, :cond_f

    .line 1552
    invoke-virtual {p0, p2}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonCodec;->readValue(Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    if-eqz v0, :cond_e

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    .line 7682
    .restart local v0    # "it":J
    const/4 v2, 0x0

    .line 1552
    .local v2, "$i$a$-let-CameraXLibraryPigeonCodec$readValueOfType$8":I
    sget-object v3, Lio/flutter/plugins/camerax/CameraXFlashMode;->Companion:Lio/flutter/plugins/camerax/CameraXFlashMode$Companion;

    long-to-int v4, v0

    invoke-virtual {v3, v4}, Lio/flutter/plugins/camerax/CameraXFlashMode$Companion;->ofRaw(I)Lio/flutter/plugins/camerax/CameraXFlashMode;

    move-result-object v1

    .end local v0    # "it":J
    .end local v2    # "$i$a$-let-CameraXLibraryPigeonCodec$readValueOfType$8":I
    :cond_e
    return-object v1

    .line 1554
    :cond_f
    const/16 v0, -0x77

    if-ne p1, v0, :cond_11

    .line 1555
    invoke-virtual {p0, p2}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonCodec;->readValue(Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    if-eqz v0, :cond_10

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    .restart local v0    # "it":J
    const/4 v2, 0x0

    .line 1556
    .local v2, "$i$a$-let-CameraXLibraryPigeonCodec$readValueOfType$9":I
    sget-object v3, Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;->Companion:Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule$Companion;

    long-to-int v4, v0

    invoke-virtual {v3, v4}, Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule$Companion;->ofRaw(I)Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;

    move-result-object v1

    .line 1555
    .end local v0    # "it":J
    .end local v2    # "$i$a$-let-CameraXLibraryPigeonCodec$readValueOfType$9":I
    nop

    :cond_10
    return-object v1

    .line 1559
    :cond_11
    const/16 v0, -0x76

    if-ne p1, v0, :cond_13

    .line 1560
    invoke-virtual {p0, p2}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonCodec;->readValue(Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    if-eqz v0, :cond_12

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    .restart local v0    # "it":J
    const/4 v2, 0x0

    .line 1561
    .local v2, "$i$a$-let-CameraXLibraryPigeonCodec$readValueOfType$10":I
    sget-object v3, Lio/flutter/plugins/camerax/AspectRatioStrategyFallbackRule;->Companion:Lio/flutter/plugins/camerax/AspectRatioStrategyFallbackRule$Companion;

    long-to-int v4, v0

    invoke-virtual {v3, v4}, Lio/flutter/plugins/camerax/AspectRatioStrategyFallbackRule$Companion;->ofRaw(I)Lio/flutter/plugins/camerax/AspectRatioStrategyFallbackRule;

    move-result-object v1

    .line 1560
    .end local v0    # "it":J
    .end local v2    # "$i$a$-let-CameraXLibraryPigeonCodec$readValueOfType$10":I
    nop

    :cond_12
    return-object v1

    .line 1564
    :cond_13
    const/16 v0, -0x75

    if-ne p1, v0, :cond_15

    .line 1565
    invoke-virtual {p0, p2}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonCodec;->readValue(Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    if-eqz v0, :cond_14

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    .line 7682
    .restart local v0    # "it":J
    const/4 v2, 0x0

    .line 1565
    .local v2, "$i$a$-let-CameraXLibraryPigeonCodec$readValueOfType$11":I
    sget-object v3, Lio/flutter/plugins/camerax/CameraStateErrorCode;->Companion:Lio/flutter/plugins/camerax/CameraStateErrorCode$Companion;

    long-to-int v4, v0

    invoke-virtual {v3, v4}, Lio/flutter/plugins/camerax/CameraStateErrorCode$Companion;->ofRaw(I)Lio/flutter/plugins/camerax/CameraStateErrorCode;

    move-result-object v1

    .end local v0    # "it":J
    .end local v2    # "$i$a$-let-CameraXLibraryPigeonCodec$readValueOfType$11":I
    :cond_14
    return-object v1

    .line 1567
    :cond_15
    invoke-super {p0, p1, p2}, Lio/flutter/plugin/common/StandardMessageCodec;->readValueOfType(BLjava/nio/ByteBuffer;)Ljava/lang/Object;

    move-result-object v0

    .line 1529
    return-object v0
.end method

.method protected writeValue(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V
    .locals 2
    .param p1, "stream"    # Ljava/io/ByteArrayOutputStream;
    .param p2, "value"    # Ljava/lang/Object;

    const-string v0, "stream"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1572
    nop

    .line 1573
    instance-of v0, p2, Lio/flutter/plugins/camerax/InfoSupportedHardwareLevel;

    if-eqz v0, :cond_0

    .line 1574
    const/16 v0, 0x81

    invoke-virtual {p1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 1575
    move-object v0, p2

    check-cast v0, Lio/flutter/plugins/camerax/InfoSupportedHardwareLevel;

    invoke-virtual {v0}, Lio/flutter/plugins/camerax/InfoSupportedHardwareLevel;->getRaw()I

    move-result v0

    int-to-long v0, v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonCodec;->writeValue(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 1577
    :cond_0
    instance-of v0, p2, Lio/flutter/plugins/camerax/AspectRatio;

    if-eqz v0, :cond_1

    .line 1578
    const/16 v0, 0x82

    invoke-virtual {p1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 1579
    move-object v0, p2

    check-cast v0, Lio/flutter/plugins/camerax/AspectRatio;

    invoke-virtual {v0}, Lio/flutter/plugins/camerax/AspectRatio;->getRaw()I

    move-result v0

    int-to-long v0, v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonCodec;->writeValue(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 1581
    :cond_1
    instance-of v0, p2, Lio/flutter/plugins/camerax/CameraStateType;

    if-eqz v0, :cond_2

    .line 1582
    const/16 v0, 0x83

    invoke-virtual {p1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 1583
    move-object v0, p2

    check-cast v0, Lio/flutter/plugins/camerax/CameraStateType;

    invoke-virtual {v0}, Lio/flutter/plugins/camerax/CameraStateType;->getRaw()I

    move-result v0

    int-to-long v0, v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonCodec;->writeValue(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 1585
    :cond_2
    instance-of v0, p2, Lio/flutter/plugins/camerax/LiveDataSupportedType;

    if-eqz v0, :cond_3

    .line 1586
    const/16 v0, 0x84

    invoke-virtual {p1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 1587
    move-object v0, p2

    check-cast v0, Lio/flutter/plugins/camerax/LiveDataSupportedType;

    invoke-virtual {v0}, Lio/flutter/plugins/camerax/LiveDataSupportedType;->getRaw()I

    move-result v0

    int-to-long v0, v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonCodec;->writeValue(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 1589
    :cond_3
    instance-of v0, p2, Lio/flutter/plugins/camerax/VideoQuality;

    if-eqz v0, :cond_4

    .line 1590
    const/16 v0, 0x85

    invoke-virtual {p1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 1591
    move-object v0, p2

    check-cast v0, Lio/flutter/plugins/camerax/VideoQuality;

    invoke-virtual {v0}, Lio/flutter/plugins/camerax/VideoQuality;->getRaw()I

    move-result v0

    int-to-long v0, v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonCodec;->writeValue(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 1593
    :cond_4
    instance-of v0, p2, Lio/flutter/plugins/camerax/MeteringMode;

    if-eqz v0, :cond_5

    .line 1594
    const/16 v0, 0x86

    invoke-virtual {p1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 1595
    move-object v0, p2

    check-cast v0, Lio/flutter/plugins/camerax/MeteringMode;

    invoke-virtual {v0}, Lio/flutter/plugins/camerax/MeteringMode;->getRaw()I

    move-result v0

    int-to-long v0, v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonCodec;->writeValue(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 1597
    :cond_5
    instance-of v0, p2, Lio/flutter/plugins/camerax/LensFacing;

    if-eqz v0, :cond_6

    .line 1598
    const/16 v0, 0x87

    invoke-virtual {p1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 1599
    move-object v0, p2

    check-cast v0, Lio/flutter/plugins/camerax/LensFacing;

    invoke-virtual {v0}, Lio/flutter/plugins/camerax/LensFacing;->getRaw()I

    move-result v0

    int-to-long v0, v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonCodec;->writeValue(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V

    goto :goto_0

    .line 1601
    :cond_6
    instance-of v0, p2, Lio/flutter/plugins/camerax/CameraXFlashMode;

    if-eqz v0, :cond_7

    .line 1602
    const/16 v0, 0x88

    invoke-virtual {p1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 1603
    move-object v0, p2

    check-cast v0, Lio/flutter/plugins/camerax/CameraXFlashMode;

    invoke-virtual {v0}, Lio/flutter/plugins/camerax/CameraXFlashMode;->getRaw()I

    move-result v0

    int-to-long v0, v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonCodec;->writeValue(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V

    goto :goto_0

    .line 1605
    :cond_7
    instance-of v0, p2, Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;

    if-eqz v0, :cond_8

    .line 1606
    const/16 v0, 0x89

    invoke-virtual {p1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 1607
    move-object v0, p2

    check-cast v0, Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;

    invoke-virtual {v0}, Lio/flutter/plugins/camerax/ResolutionStrategyFallbackRule;->getRaw()I

    move-result v0

    int-to-long v0, v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonCodec;->writeValue(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V

    goto :goto_0

    .line 1609
    :cond_8
    instance-of v0, p2, Lio/flutter/plugins/camerax/AspectRatioStrategyFallbackRule;

    if-eqz v0, :cond_9

    .line 1610
    const/16 v0, 0x8a

    invoke-virtual {p1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 1611
    move-object v0, p2

    check-cast v0, Lio/flutter/plugins/camerax/AspectRatioStrategyFallbackRule;

    invoke-virtual {v0}, Lio/flutter/plugins/camerax/AspectRatioStrategyFallbackRule;->getRaw()I

    move-result v0

    int-to-long v0, v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonCodec;->writeValue(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V

    goto :goto_0

    .line 1613
    :cond_9
    instance-of v0, p2, Lio/flutter/plugins/camerax/CameraStateErrorCode;

    if-eqz v0, :cond_a

    .line 1614
    const/16 v0, 0x8b

    invoke-virtual {p1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 1615
    move-object v0, p2

    check-cast v0, Lio/flutter/plugins/camerax/CameraStateErrorCode;

    invoke-virtual {v0}, Lio/flutter/plugins/camerax/CameraStateErrorCode;->getRaw()I

    move-result v0

    int-to-long v0, v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonCodec;->writeValue(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V

    goto :goto_0

    .line 1617
    :cond_a
    invoke-super {p0, p1, p2}, Lio/flutter/plugin/common/StandardMessageCodec;->writeValue(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V

    .line 1619
    :goto_0
    return-void
.end method
