.class public Lio/flutter/plugins/camerax/ImageProxyUtils;
.super Ljava/lang/Object;
.source "ImageProxyUtils.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static planesToNV21(Ljava/util/List;II)Ljava/nio/ByteBuffer;
    .locals 25
    .param p1, "width"    # I
    .param p2, "height"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroidx/camera/core/ImageProxy$PlaneProxy;",
            ">;II)",
            "Ljava/nio/ByteBuffer;"
        }
    .end annotation

    .line 21
    .local p0, "planes":Ljava/util/List;, "Ljava/util/List<Landroidx/camera/core/ImageProxy$PlaneProxy;>;"
    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    const/4 v4, 0x3

    if-lt v3, v4, :cond_5

    .line 26
    const/4 v3, 0x0

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroidx/camera/core/ImageProxy$PlaneProxy;

    .line 27
    .local v4, "yPlane":Landroidx/camera/core/ImageProxy$PlaneProxy;
    const/4 v5, 0x1

    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroidx/camera/core/ImageProxy$PlaneProxy;

    .line 28
    .local v5, "uPlane":Landroidx/camera/core/ImageProxy$PlaneProxy;
    const/4 v6, 0x2

    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroidx/camera/core/ImageProxy$PlaneProxy;

    .line 30
    .local v7, "vPlane":Landroidx/camera/core/ImageProxy$PlaneProxy;
    invoke-interface {v4}, Landroidx/camera/core/ImageProxy$PlaneProxy;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v8

    .line 31
    .local v8, "yBuffer":Ljava/nio/ByteBuffer;
    invoke-interface {v5}, Landroidx/camera/core/ImageProxy$PlaneProxy;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v9

    .line 32
    .local v9, "uBuffer":Ljava/nio/ByteBuffer;
    invoke-interface {v7}, Landroidx/camera/core/ImageProxy$PlaneProxy;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v10

    .line 35
    .local v10, "vBuffer":Ljava/nio/ByteBuffer;
    invoke-virtual {v8}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 36
    invoke-virtual {v9}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 37
    invoke-virtual {v10}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 44
    invoke-virtual {v8}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v11

    .line 45
    .local v11, "ySize":I
    mul-int v12, v1, v2

    div-int/2addr v12, v6

    add-int/2addr v12, v11

    new-array v6, v12, [B

    .line 46
    .local v6, "nv21Bytes":[B
    const/4 v12, 0x0

    .line 48
    .local v12, "position":I
    invoke-interface {v4}, Landroidx/camera/core/ImageProxy$PlaneProxy;->getRowStride()I

    move-result v13

    .line 49
    .local v13, "yRowStride":I
    if-ne v13, v1, :cond_0

    .line 51
    invoke-virtual {v8, v6, v3, v11}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    .line 52
    move v12, v11

    goto :goto_1

    .line 55
    :cond_0
    new-array v14, v1, [B

    .line 56
    .local v14, "row":[B
    const/4 v15, 0x0

    .local v15, "rowIndex":I
    :goto_0
    if-ge v15, v2, :cond_2

    .line 57
    invoke-virtual {v8, v14, v3, v1}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    .line 58
    invoke-static {v14, v3, v6, v12, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 59
    add-int/2addr v12, v1

    .line 63
    add-int/lit8 v3, v2, -0x1

    if-ge v15, v3, :cond_1

    .line 64
    invoke-virtual {v8}, Ljava/nio/ByteBuffer;->position()I

    move-result v3

    sub-int/2addr v3, v1

    add-int/2addr v3, v13

    invoke-virtual {v8, v3}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 56
    :cond_1
    add-int/lit8 v15, v15, 0x1

    const/4 v3, 0x0

    goto :goto_0

    .line 69
    .end local v14    # "row":[B
    .end local v15    # "rowIndex":I
    :cond_2
    :goto_1
    invoke-interface {v5}, Landroidx/camera/core/ImageProxy$PlaneProxy;->getRowStride()I

    move-result v3

    .line 70
    .local v3, "uRowStride":I
    invoke-interface {v7}, Landroidx/camera/core/ImageProxy$PlaneProxy;->getRowStride()I

    move-result v14

    .line 71
    .local v14, "vRowStride":I
    invoke-interface {v5}, Landroidx/camera/core/ImageProxy$PlaneProxy;->getPixelStride()I

    move-result v15

    .line 72
    .local v15, "uPixelStride":I
    invoke-interface {v7}, Landroidx/camera/core/ImageProxy$PlaneProxy;->getPixelStride()I

    move-result v17

    .line 74
    .local v17, "vPixelStride":I
    new-array v0, v3, [B

    .line 75
    .local v0, "uRowBuffer":[B
    new-array v1, v14, [B

    .line 78
    .local v1, "vRowBuffer":[B
    const/16 v18, 0x0

    move/from16 v2, v18

    .local v2, "row":I
    :goto_2
    move-object/from16 v18, v4

    .end local v4    # "yPlane":Landroidx/camera/core/ImageProxy$PlaneProxy;
    .local v18, "yPlane":Landroidx/camera/core/ImageProxy$PlaneProxy;
    div-int/lit8 v4, p2, 0x2

    if-ge v2, v4, :cond_4

    .line 79
    invoke-virtual {v9}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v4

    invoke-static {v4, v3}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 80
    .local v4, "uRemaining":I
    move/from16 v19, v2

    .end local v2    # "row":I
    .local v19, "row":I
    invoke-virtual {v10}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v2

    invoke-static {v2, v14}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 82
    .local v2, "vRemaining":I
    move/from16 v20, v3

    const/4 v3, 0x0

    .end local v3    # "uRowStride":I
    .local v20, "uRowStride":I
    invoke-virtual {v9, v0, v3, v4}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    .line 83
    invoke-virtual {v10, v1, v3, v2}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    .line 87
    const/16 v16, 0x0

    move/from16 v3, v16

    .local v3, "col":I
    :goto_3
    move-object/from16 v21, v0

    .end local v0    # "uRowBuffer":[B
    .local v21, "uRowBuffer":[B
    div-int/lit8 v0, p1, 0x2

    if-ge v3, v0, :cond_3

    .line 88
    mul-int v0, v3, v17

    .line 89
    .local v0, "vIndex":I
    mul-int v22, v3, v15

    .line 90
    .local v22, "uIndex":I
    add-int/lit8 v23, v12, 0x1

    .end local v12    # "position":I
    .local v23, "position":I
    aget-byte v24, v1, v0

    aput-byte v24, v6, v12

    .line 91
    add-int/lit8 v12, v23, 0x1

    .end local v23    # "position":I
    .restart local v12    # "position":I
    aget-byte v24, v21, v22

    aput-byte v24, v6, v23

    .line 87
    .end local v0    # "vIndex":I
    .end local v22    # "uIndex":I
    add-int/lit8 v3, v3, 0x1

    move-object/from16 v0, v21

    goto :goto_3

    .line 78
    .end local v2    # "vRemaining":I
    .end local v3    # "col":I
    .end local v4    # "uRemaining":I
    :cond_3
    add-int/lit8 v2, v19, 0x1

    move-object/from16 v4, v18

    move/from16 v3, v20

    move-object/from16 v0, v21

    .end local v19    # "row":I
    .local v2, "row":I
    goto :goto_2

    .end local v20    # "uRowStride":I
    .end local v21    # "uRowBuffer":[B
    .local v0, "uRowBuffer":[B
    .local v3, "uRowStride":I
    :cond_4
    move-object/from16 v21, v0

    .line 95
    .end local v0    # "uRowBuffer":[B
    .end local v2    # "row":I
    .restart local v21    # "uRowBuffer":[B
    invoke-static {v6}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0

    .line 22
    .end local v1    # "vRowBuffer":[B
    .end local v3    # "uRowStride":I
    .end local v5    # "uPlane":Landroidx/camera/core/ImageProxy$PlaneProxy;
    .end local v6    # "nv21Bytes":[B
    .end local v7    # "vPlane":Landroidx/camera/core/ImageProxy$PlaneProxy;
    .end local v8    # "yBuffer":Ljava/nio/ByteBuffer;
    .end local v9    # "uBuffer":Ljava/nio/ByteBuffer;
    .end local v10    # "vBuffer":Ljava/nio/ByteBuffer;
    .end local v11    # "ySize":I
    .end local v12    # "position":I
    .end local v13    # "yRowStride":I
    .end local v14    # "vRowStride":I
    .end local v15    # "uPixelStride":I
    .end local v17    # "vPixelStride":I
    .end local v18    # "yPlane":Landroidx/camera/core/ImageProxy$PlaneProxy;
    .end local v21    # "uRowBuffer":[B
    :cond_5
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "The plane list must contain at least 3 planes (Y, U, V)."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
