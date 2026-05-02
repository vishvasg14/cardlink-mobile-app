.class public final Lcom/google/crypto/tink/internal/Field25519;
.super Ljava/lang/Object;
.source "Field25519.java"


# static fields
.field private static final EXPAND_SHIFT:[I

.field private static final EXPAND_START:[I

.field public static final FIELD_LEN:I = 0x20

.field public static final LIMB_CNT:I = 0xa

.field private static final MASK:[I

.field private static final SHIFT:[I

.field private static final TWO_TO_25:J = 0x2000000L

.field private static final TWO_TO_26:J = 0x4000000L


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 65
    const/16 v0, 0xa

    new-array v1, v0, [I

    fill-array-data v1, :array_0

    sput-object v1, Lcom/google/crypto/tink/internal/Field25519;->EXPAND_START:[I

    .line 66
    new-array v0, v0, [I

    fill-array-data v0, :array_1

    sput-object v0, Lcom/google/crypto/tink/internal/Field25519;->EXPAND_SHIFT:[I

    .line 67
    const v0, 0x3ffffff

    const v1, 0x1ffffff

    filled-new-array {v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/google/crypto/tink/internal/Field25519;->MASK:[I

    .line 68
    const/16 v0, 0x1a

    const/16 v1, 0x19

    filled-new-array {v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/google/crypto/tink/internal/Field25519;->SHIFT:[I

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3
        0x6
        0x9
        0xc
        0x10
        0x13
        0x16
        0x19
        0x1c
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x2
        0x3
        0x5
        0x6
        0x0
        0x1
        0x3
        0x4
        0x6
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 594
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static contract([J)[B
    .locals 18
    .param p0, "inputLimbs"    # [J
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "inputLimbs"
        }
    .end annotation

    .line 395
    const/16 v0, 0xa

    move-object/from16 v1, p0

    invoke-static {v1, v0}, Ljava/util/Arrays;->copyOf([JI)[J

    move-result-object v2

    .line 396
    .local v2, "input":[J
    const/4 v3, 0x0

    .local v3, "j":I
    :goto_0
    const/16 v6, 0x19

    const/16 v7, 0x1f

    const/4 v8, 0x2

    const/16 v9, 0x9

    const/4 v10, 0x0

    if-ge v3, v8, :cond_1

    .line 397
    const/4 v8, 0x0

    .local v8, "i":I
    :goto_1
    if-ge v8, v9, :cond_0

    .line 400
    aget-wide v11, v2, v8

    aget-wide v13, v2, v8

    shr-long/2addr v13, v7

    and-long/2addr v11, v13

    sget-object v13, Lcom/google/crypto/tink/internal/Field25519;->SHIFT:[I

    and-int/lit8 v14, v8, 0x1

    aget v13, v13, v14

    shr-long/2addr v11, v13

    long-to-int v11, v11

    neg-int v11, v11

    .line 401
    .local v11, "carry":I
    aget-wide v12, v2, v8

    sget-object v14, Lcom/google/crypto/tink/internal/Field25519;->SHIFT:[I

    and-int/lit8 v15, v8, 0x1

    aget v14, v14, v15

    shl-int v14, v11, v14

    int-to-long v14, v14

    add-long/2addr v12, v14

    aput-wide v12, v2, v8

    .line 402
    add-int/lit8 v12, v8, 0x1

    aget-wide v13, v2, v12

    const-wide/16 v15, 0x13

    int-to-long v4, v11

    sub-long/2addr v13, v4

    aput-wide v13, v2, v12

    .line 397
    .end local v11    # "carry":I
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    :cond_0
    const-wide/16 v15, 0x13

    .line 408
    .end local v8    # "i":I
    aget-wide v4, v2, v9

    aget-wide v11, v2, v9

    shr-long v7, v11, v7

    and-long/2addr v4, v7

    shr-long/2addr v4, v6

    long-to-int v4, v4

    neg-int v4, v4

    .line 409
    .local v4, "carry":I
    aget-wide v5, v2, v9

    shl-int/lit8 v7, v4, 0x19

    int-to-long v7, v7

    add-long/2addr v5, v7

    aput-wide v5, v2, v9

    .line 410
    aget-wide v5, v2, v10

    int-to-long v7, v4

    mul-long/2addr v7, v15

    sub-long/2addr v5, v7

    aput-wide v5, v2, v10

    .line 396
    .end local v4    # "carry":I
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    const-wide/16 v15, 0x13

    .line 429
    .end local v3    # "j":I
    aget-wide v3, v2, v10

    aget-wide v11, v2, v10

    shr-long/2addr v11, v7

    and-long/2addr v3, v11

    const/16 v5, 0x1a

    shr-long/2addr v3, v5

    long-to-int v3, v3

    neg-int v3, v3

    .line 430
    .local v3, "carry":I
    aget-wide v4, v2, v10

    shl-int/lit8 v7, v3, 0x1a

    int-to-long v11, v7

    add-long/2addr v4, v11

    aput-wide v4, v2, v10

    .line 431
    const/4 v4, 0x1

    aget-wide v11, v2, v4

    int-to-long v13, v3

    sub-long/2addr v11, v13

    aput-wide v11, v2, v4

    .line 436
    .end local v3    # "carry":I
    const/4 v3, 0x0

    .local v3, "j":I
    :goto_2
    if-ge v3, v8, :cond_3

    .line 437
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_3
    if-ge v5, v9, :cond_2

    .line 438
    aget-wide v11, v2, v5

    sget-object v7, Lcom/google/crypto/tink/internal/Field25519;->SHIFT:[I

    and-int/lit8 v13, v5, 0x1

    aget v7, v7, v13

    shr-long/2addr v11, v7

    long-to-int v7, v11

    .line 439
    .local v7, "carry":I
    aget-wide v11, v2, v5

    sget-object v13, Lcom/google/crypto/tink/internal/Field25519;->MASK:[I

    and-int/lit8 v14, v5, 0x1

    aget v13, v13, v14

    int-to-long v13, v13

    and-long/2addr v11, v13

    aput-wide v11, v2, v5

    .line 440
    add-int/lit8 v11, v5, 0x1

    aget-wide v12, v2, v11

    move v14, v4

    move/from16 v17, v5

    .end local v5    # "i":I
    .local v17, "i":I
    int-to-long v4, v7

    add-long/2addr v12, v4

    aput-wide v12, v2, v11

    .line 437
    .end local v7    # "carry":I
    add-int/lit8 v5, v17, 0x1

    move v4, v14

    .end local v17    # "i":I
    .restart local v5    # "i":I
    goto :goto_3

    :cond_2
    move v14, v4

    move/from16 v17, v5

    .line 436
    .end local v5    # "i":I
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_3
    move v14, v4

    .line 445
    .end local v3    # "j":I
    aget-wide v3, v2, v9

    shr-long/2addr v3, v6

    long-to-int v3, v3

    .line 446
    .local v3, "carry":I
    aget-wide v4, v2, v9

    const-wide/32 v6, 0x1ffffff

    and-long/2addr v4, v6

    aput-wide v4, v2, v9

    .line 447
    aget-wide v4, v2, v10

    int-to-long v6, v3

    mul-long/2addr v6, v15

    add-long/2addr v4, v6

    aput-wide v4, v2, v10

    .line 460
    .end local v3    # "carry":I
    aget-wide v3, v2, v10

    long-to-int v3, v3

    const v4, 0x3ffffed

    invoke-static {v3, v4}, Lcom/google/crypto/tink/internal/Field25519;->gte(II)I

    move-result v3

    .line 461
    .local v3, "mask":I
    const/4 v5, 0x1

    .restart local v5    # "i":I
    :goto_4
    if-ge v5, v0, :cond_4

    .line 462
    aget-wide v6, v2, v5

    long-to-int v6, v6

    sget-object v7, Lcom/google/crypto/tink/internal/Field25519;->MASK:[I

    and-int/lit8 v9, v5, 0x1

    aget v7, v7, v9

    invoke-static {v6, v7}, Lcom/google/crypto/tink/internal/Field25519;->eq(II)I

    move-result v6

    and-int/2addr v3, v6

    .line 461
    add-int/lit8 v5, v5, 0x1

    goto :goto_4

    .line 467
    .end local v5    # "i":I
    :cond_4
    aget-wide v5, v2, v10

    and-int/2addr v4, v3

    int-to-long v11, v4

    sub-long/2addr v5, v11

    aput-wide v5, v2, v10

    .line 468
    aget-wide v4, v2, v14

    const v6, 0x1ffffff

    and-int v7, v3, v6

    int-to-long v9, v7

    sub-long/2addr v4, v9

    aput-wide v4, v2, v14

    .line 469
    const/4 v4, 0x2

    .local v4, "i":I
    :goto_5
    if-ge v4, v0, :cond_5

    .line 470
    aget-wide v9, v2, v4

    const v5, 0x3ffffff

    and-int/2addr v5, v3

    int-to-long v11, v5

    sub-long/2addr v9, v11

    aput-wide v9, v2, v4

    .line 471
    add-int/lit8 v5, v4, 0x1

    aget-wide v9, v2, v5

    and-int v7, v3, v6

    int-to-long v11, v7

    sub-long/2addr v9, v11

    aput-wide v9, v2, v5

    .line 469
    add-int/lit8 v4, v4, 0x2

    goto :goto_5

    .line 474
    .end local v4    # "i":I
    :cond_5
    const/4 v4, 0x0

    .restart local v4    # "i":I
    :goto_6
    if-ge v4, v0, :cond_6

    .line 475
    aget-wide v5, v2, v4

    sget-object v7, Lcom/google/crypto/tink/internal/Field25519;->EXPAND_SHIFT:[I

    aget v7, v7, v4

    shl-long/2addr v5, v7

    aput-wide v5, v2, v4

    .line 474
    add-int/lit8 v4, v4, 0x1

    goto :goto_6

    .line 477
    .end local v4    # "i":I
    :cond_6
    const/16 v4, 0x20

    new-array v4, v4, [B

    .line 478
    .local v4, "output":[B
    const/4 v5, 0x0

    .restart local v5    # "i":I
    :goto_7
    if-ge v5, v0, :cond_7

    .line 479
    sget-object v6, Lcom/google/crypto/tink/internal/Field25519;->EXPAND_START:[I

    aget v6, v6, v5

    aget-byte v7, v4, v6

    int-to-long v9, v7

    aget-wide v11, v2, v5

    const-wide/16 v15, 0xff

    and-long/2addr v11, v15

    or-long/2addr v9, v11

    long-to-int v7, v9

    int-to-byte v7, v7

    aput-byte v7, v4, v6

    .line 480
    sget-object v6, Lcom/google/crypto/tink/internal/Field25519;->EXPAND_START:[I

    aget v6, v6, v5

    add-int/2addr v6, v14

    aget-byte v7, v4, v6

    int-to-long v9, v7

    aget-wide v11, v2, v5

    const/16 v7, 0x8

    shr-long/2addr v11, v7

    and-long/2addr v11, v15

    or-long/2addr v9, v11

    long-to-int v7, v9

    int-to-byte v7, v7

    aput-byte v7, v4, v6

    .line 481
    sget-object v6, Lcom/google/crypto/tink/internal/Field25519;->EXPAND_START:[I

    aget v6, v6, v5

    add-int/2addr v6, v8

    aget-byte v7, v4, v6

    int-to-long v9, v7

    aget-wide v11, v2, v5

    const/16 v7, 0x10

    shr-long/2addr v11, v7

    and-long/2addr v11, v15

    or-long/2addr v9, v11

    long-to-int v7, v9

    int-to-byte v7, v7

    aput-byte v7, v4, v6

    .line 482
    sget-object v6, Lcom/google/crypto/tink/internal/Field25519;->EXPAND_START:[I

    aget v6, v6, v5

    add-int/lit8 v6, v6, 0x3

    aget-byte v7, v4, v6

    int-to-long v9, v7

    aget-wide v11, v2, v5

    const/16 v7, 0x18

    shr-long/2addr v11, v7

    and-long/2addr v11, v15

    or-long/2addr v9, v11

    long-to-int v7, v9

    int-to-byte v7, v7

    aput-byte v7, v4, v6

    .line 478
    add-int/lit8 v5, v5, 0x1

    goto :goto_7

    .line 484
    .end local v5    # "i":I
    :cond_7
    return-object v4
.end method

.method private static eq(II)I
    .locals 1
    .param p0, "a"    # I
    .param p1, "b"    # I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "a",
            "b"
        }
    .end annotation

    .line 578
    xor-int v0, p0, p1

    not-int p0, v0

    .line 579
    shl-int/lit8 v0, p0, 0x10

    and-int/2addr p0, v0

    .line 580
    shl-int/lit8 v0, p0, 0x8

    and-int/2addr p0, v0

    .line 581
    shl-int/lit8 v0, p0, 0x4

    and-int/2addr p0, v0

    .line 582
    shl-int/lit8 v0, p0, 0x2

    and-int/2addr p0, v0

    .line 583
    shl-int/lit8 v0, p0, 0x1

    and-int/2addr p0, v0

    .line 584
    shr-int/lit8 v0, p0, 0x1f

    return v0
.end method

.method static expand([B)[J
    .locals 8
    .param p0, "input"    # [B
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "input"
        }
    .end annotation

    .line 374
    const/16 v0, 0xa

    new-array v1, v0, [J

    .line 375
    .local v1, "output":[J
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-ge v2, v0, :cond_0

    .line 376
    sget-object v3, Lcom/google/crypto/tink/internal/Field25519;->EXPAND_START:[I

    aget v3, v3, v2

    aget-byte v3, p0, v3

    and-int/lit16 v3, v3, 0xff

    int-to-long v3, v3

    sget-object v5, Lcom/google/crypto/tink/internal/Field25519;->EXPAND_START:[I

    aget v5, v5, v2

    add-int/lit8 v5, v5, 0x1

    aget-byte v5, p0, v5

    and-int/lit16 v5, v5, 0xff

    int-to-long v5, v5

    const/16 v7, 0x8

    shl-long/2addr v5, v7

    or-long/2addr v3, v5

    sget-object v5, Lcom/google/crypto/tink/internal/Field25519;->EXPAND_START:[I

    aget v5, v5, v2

    add-int/lit8 v5, v5, 0x2

    aget-byte v5, p0, v5

    and-int/lit16 v5, v5, 0xff

    int-to-long v5, v5

    const/16 v7, 0x10

    shl-long/2addr v5, v7

    or-long/2addr v3, v5

    sget-object v5, Lcom/google/crypto/tink/internal/Field25519;->EXPAND_START:[I

    aget v5, v5, v2

    add-int/lit8 v5, v5, 0x3

    aget-byte v5, p0, v5

    and-int/lit16 v5, v5, 0xff

    int-to-long v5, v5

    const/16 v7, 0x18

    shl-long/2addr v5, v7

    or-long/2addr v3, v5

    sget-object v5, Lcom/google/crypto/tink/internal/Field25519;->EXPAND_SHIFT:[I

    aget v5, v5, v2

    shr-long/2addr v3, v5

    sget-object v5, Lcom/google/crypto/tink/internal/Field25519;->MASK:[I

    and-int/lit8 v6, v2, 0x1

    aget v5, v5, v6

    int-to-long v5, v5

    and-long/2addr v3, v5

    aput-wide v3, v1, v2

    .line 375
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 384
    .end local v2    # "i":I
    :cond_0
    return-object v1
.end method

.method private static gte(II)I
    .locals 1
    .param p0, "a"    # I
    .param p1, "b"    # I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "a",
            "b"
        }
    .end annotation

    .line 589
    sub-int/2addr p0, p1

    .line 591
    shr-int/lit8 v0, p0, 0x1f

    not-int v0, v0

    return v0
.end method

.method static inverse([J[J)V
    .locals 13
    .param p0, "out"    # [J
    .param p1, "z"    # [J
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "out",
            "z"
        }
    .end annotation

    .line 494
    const/16 v0, 0xa

    new-array v1, v0, [J

    .line 495
    .local v1, "z2":[J
    new-array v2, v0, [J

    .line 496
    .local v2, "z9":[J
    new-array v3, v0, [J

    .line 497
    .local v3, "z11":[J
    new-array v4, v0, [J

    .line 498
    .local v4, "z2To5Minus1":[J
    new-array v5, v0, [J

    .line 499
    .local v5, "z2To10Minus1":[J
    new-array v6, v0, [J

    .line 500
    .local v6, "z2To20Minus1":[J
    new-array v7, v0, [J

    .line 501
    .local v7, "z2To50Minus1":[J
    new-array v8, v0, [J

    .line 502
    .local v8, "z2To100Minus1":[J
    new-array v9, v0, [J

    .line 503
    .local v9, "t0":[J
    new-array v10, v0, [J

    .line 505
    .local v10, "t1":[J
    invoke-static {v1, p1}, Lcom/google/crypto/tink/internal/Field25519;->square([J[J)V

    .line 506
    invoke-static {v10, v1}, Lcom/google/crypto/tink/internal/Field25519;->square([J[J)V

    .line 507
    invoke-static {v9, v10}, Lcom/google/crypto/tink/internal/Field25519;->square([J[J)V

    .line 508
    invoke-static {v2, v9, p1}, Lcom/google/crypto/tink/internal/Field25519;->mult([J[J[J)V

    .line 509
    invoke-static {v3, v2, v1}, Lcom/google/crypto/tink/internal/Field25519;->mult([J[J[J)V

    .line 510
    invoke-static {v9, v3}, Lcom/google/crypto/tink/internal/Field25519;->square([J[J)V

    .line 511
    invoke-static {v4, v9, v2}, Lcom/google/crypto/tink/internal/Field25519;->mult([J[J[J)V

    .line 513
    invoke-static {v9, v4}, Lcom/google/crypto/tink/internal/Field25519;->square([J[J)V

    .line 514
    invoke-static {v10, v9}, Lcom/google/crypto/tink/internal/Field25519;->square([J[J)V

    .line 515
    invoke-static {v9, v10}, Lcom/google/crypto/tink/internal/Field25519;->square([J[J)V

    .line 516
    invoke-static {v10, v9}, Lcom/google/crypto/tink/internal/Field25519;->square([J[J)V

    .line 517
    invoke-static {v9, v10}, Lcom/google/crypto/tink/internal/Field25519;->square([J[J)V

    .line 518
    invoke-static {v5, v9, v4}, Lcom/google/crypto/tink/internal/Field25519;->mult([J[J[J)V

    .line 520
    invoke-static {v9, v5}, Lcom/google/crypto/tink/internal/Field25519;->square([J[J)V

    .line 521
    invoke-static {v10, v9}, Lcom/google/crypto/tink/internal/Field25519;->square([J[J)V

    .line 522
    const/4 v11, 0x2

    .local v11, "i":I
    :goto_0
    if-ge v11, v0, :cond_0

    .line 523
    invoke-static {v9, v10}, Lcom/google/crypto/tink/internal/Field25519;->square([J[J)V

    .line 524
    invoke-static {v10, v9}, Lcom/google/crypto/tink/internal/Field25519;->square([J[J)V

    .line 522
    add-int/lit8 v11, v11, 0x2

    goto :goto_0

    .line 526
    .end local v11    # "i":I
    :cond_0
    invoke-static {v6, v10, v5}, Lcom/google/crypto/tink/internal/Field25519;->mult([J[J[J)V

    .line 528
    invoke-static {v9, v6}, Lcom/google/crypto/tink/internal/Field25519;->square([J[J)V

    .line 529
    invoke-static {v10, v9}, Lcom/google/crypto/tink/internal/Field25519;->square([J[J)V

    .line 530
    const/4 v11, 0x2

    .restart local v11    # "i":I
    :goto_1
    const/16 v12, 0x14

    if-ge v11, v12, :cond_1

    .line 531
    invoke-static {v9, v10}, Lcom/google/crypto/tink/internal/Field25519;->square([J[J)V

    .line 532
    invoke-static {v10, v9}, Lcom/google/crypto/tink/internal/Field25519;->square([J[J)V

    .line 530
    add-int/lit8 v11, v11, 0x2

    goto :goto_1

    .line 534
    .end local v11    # "i":I
    :cond_1
    invoke-static {v9, v10, v6}, Lcom/google/crypto/tink/internal/Field25519;->mult([J[J[J)V

    .line 536
    invoke-static {v10, v9}, Lcom/google/crypto/tink/internal/Field25519;->square([J[J)V

    .line 537
    invoke-static {v9, v10}, Lcom/google/crypto/tink/internal/Field25519;->square([J[J)V

    .line 538
    const/4 v11, 0x2

    .restart local v11    # "i":I
    :goto_2
    if-ge v11, v0, :cond_2

    .line 539
    invoke-static {v10, v9}, Lcom/google/crypto/tink/internal/Field25519;->square([J[J)V

    .line 540
    invoke-static {v9, v10}, Lcom/google/crypto/tink/internal/Field25519;->square([J[J)V

    .line 538
    add-int/lit8 v11, v11, 0x2

    goto :goto_2

    .line 542
    .end local v11    # "i":I
    :cond_2
    invoke-static {v7, v9, v5}, Lcom/google/crypto/tink/internal/Field25519;->mult([J[J[J)V

    .line 544
    invoke-static {v9, v7}, Lcom/google/crypto/tink/internal/Field25519;->square([J[J)V

    .line 545
    invoke-static {v10, v9}, Lcom/google/crypto/tink/internal/Field25519;->square([J[J)V

    .line 546
    const/4 v0, 0x2

    .local v0, "i":I
    :goto_3
    const/16 v11, 0x32

    if-ge v0, v11, :cond_3

    .line 547
    invoke-static {v9, v10}, Lcom/google/crypto/tink/internal/Field25519;->square([J[J)V

    .line 548
    invoke-static {v10, v9}, Lcom/google/crypto/tink/internal/Field25519;->square([J[J)V

    .line 546
    add-int/lit8 v0, v0, 0x2

    goto :goto_3

    .line 550
    .end local v0    # "i":I
    :cond_3
    invoke-static {v8, v10, v7}, Lcom/google/crypto/tink/internal/Field25519;->mult([J[J[J)V

    .line 552
    invoke-static {v10, v8}, Lcom/google/crypto/tink/internal/Field25519;->square([J[J)V

    .line 553
    invoke-static {v9, v10}, Lcom/google/crypto/tink/internal/Field25519;->square([J[J)V

    .line 554
    const/4 v0, 0x2

    .restart local v0    # "i":I
    :goto_4
    const/16 v12, 0x64

    if-ge v0, v12, :cond_4

    .line 555
    invoke-static {v10, v9}, Lcom/google/crypto/tink/internal/Field25519;->square([J[J)V

    .line 556
    invoke-static {v9, v10}, Lcom/google/crypto/tink/internal/Field25519;->square([J[J)V

    .line 554
    add-int/lit8 v0, v0, 0x2

    goto :goto_4

    .line 558
    .end local v0    # "i":I
    :cond_4
    invoke-static {v10, v9, v8}, Lcom/google/crypto/tink/internal/Field25519;->mult([J[J[J)V

    .line 560
    invoke-static {v9, v10}, Lcom/google/crypto/tink/internal/Field25519;->square([J[J)V

    .line 561
    invoke-static {v10, v9}, Lcom/google/crypto/tink/internal/Field25519;->square([J[J)V

    .line 562
    const/4 v0, 0x2

    .restart local v0    # "i":I
    :goto_5
    if-ge v0, v11, :cond_5

    .line 563
    invoke-static {v9, v10}, Lcom/google/crypto/tink/internal/Field25519;->square([J[J)V

    .line 564
    invoke-static {v10, v9}, Lcom/google/crypto/tink/internal/Field25519;->square([J[J)V

    .line 562
    add-int/lit8 v0, v0, 0x2

    goto :goto_5

    .line 566
    .end local v0    # "i":I
    :cond_5
    invoke-static {v9, v10, v7}, Lcom/google/crypto/tink/internal/Field25519;->mult([J[J[J)V

    .line 568
    invoke-static {v10, v9}, Lcom/google/crypto/tink/internal/Field25519;->square([J[J)V

    .line 569
    invoke-static {v9, v10}, Lcom/google/crypto/tink/internal/Field25519;->square([J[J)V

    .line 570
    invoke-static {v10, v9}, Lcom/google/crypto/tink/internal/Field25519;->square([J[J)V

    .line 571
    invoke-static {v9, v10}, Lcom/google/crypto/tink/internal/Field25519;->square([J[J)V

    .line 572
    invoke-static {v10, v9}, Lcom/google/crypto/tink/internal/Field25519;->square([J[J)V

    .line 573
    invoke-static {p0, v10, v3}, Lcom/google/crypto/tink/internal/Field25519;->mult([J[J[J)V

    .line 574
    return-void
.end method

.method static mult([J[J[J)V
    .locals 1
    .param p0, "output"    # [J
    .param p1, "in"    # [J
    .param p2, "in2"    # [J
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "output",
            "in",
            "in2"
        }
    .end annotation

    .line 318
    const/16 v0, 0x13

    new-array v0, v0, [J

    .line 319
    .local v0, "t":[J
    invoke-static {v0, p1, p2}, Lcom/google/crypto/tink/internal/Field25519;->product([J[J[J)V

    .line 321
    invoke-static {v0, p0}, Lcom/google/crypto/tink/internal/Field25519;->reduce([J[J)V

    .line 322
    return-void
.end method

.method static product([J[J[J)V
    .locals 18
    .param p0, "out"    # [J
    .param p1, "in2"    # [J
    .param p2, "in"    # [J
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "out",
            "in2",
            "in"
        }
    .end annotation

    .line 126
    const/4 v0, 0x0

    aget-wide v1, p1, v0

    aget-wide v3, p2, v0

    mul-long/2addr v1, v3

    aput-wide v1, p0, v0

    .line 127
    aget-wide v1, p1, v0

    const/4 v3, 0x1

    aget-wide v4, p2, v3

    mul-long/2addr v1, v4

    aget-wide v4, p1, v3

    aget-wide v6, p2, v0

    mul-long/2addr v4, v6

    add-long/2addr v1, v4

    aput-wide v1, p0, v3

    .line 128
    aget-wide v1, p1, v3

    const-wide/16 v4, 0x2

    mul-long/2addr v1, v4

    aget-wide v6, p2, v3

    mul-long/2addr v1, v6

    aget-wide v6, p1, v0

    const/4 v8, 0x2

    aget-wide v9, p2, v8

    mul-long/2addr v6, v9

    add-long/2addr v1, v6

    aget-wide v6, p1, v8

    aget-wide v9, p2, v0

    mul-long/2addr v6, v9

    add-long/2addr v1, v6

    aput-wide v1, p0, v8

    .line 129
    aget-wide v1, p1, v3

    aget-wide v6, p2, v8

    mul-long/2addr v1, v6

    aget-wide v6, p1, v8

    aget-wide v9, p2, v3

    mul-long/2addr v6, v9

    add-long/2addr v1, v6

    aget-wide v6, p1, v0

    const/4 v9, 0x3

    aget-wide v10, p2, v9

    mul-long/2addr v6, v10

    add-long/2addr v1, v6

    aget-wide v6, p1, v9

    aget-wide v10, p2, v0

    mul-long/2addr v6, v10

    add-long/2addr v1, v6

    aput-wide v1, p0, v9

    .line 130
    aget-wide v1, p1, v8

    aget-wide v6, p2, v8

    mul-long/2addr v1, v6

    aget-wide v6, p1, v3

    aget-wide v10, p2, v9

    mul-long/2addr v6, v10

    aget-wide v10, p1, v9

    aget-wide v12, p2, v3

    mul-long/2addr v10, v12

    add-long/2addr v6, v10

    mul-long/2addr v6, v4

    add-long/2addr v1, v6

    aget-wide v6, p1, v0

    const/4 v10, 0x4

    aget-wide v11, p2, v10

    mul-long/2addr v6, v11

    add-long/2addr v1, v6

    aget-wide v6, p1, v10

    aget-wide v11, p2, v0

    mul-long/2addr v6, v11

    add-long/2addr v1, v6

    aput-wide v1, p0, v10

    .line 132
    aget-wide v1, p1, v8

    aget-wide v6, p2, v9

    mul-long/2addr v1, v6

    aget-wide v6, p1, v9

    aget-wide v11, p2, v8

    mul-long/2addr v6, v11

    add-long/2addr v1, v6

    aget-wide v6, p1, v3

    aget-wide v11, p2, v10

    mul-long/2addr v6, v11

    add-long/2addr v1, v6

    aget-wide v6, p1, v10

    aget-wide v11, p2, v3

    mul-long/2addr v6, v11

    add-long/2addr v1, v6

    aget-wide v6, p1, v0

    const/4 v11, 0x5

    aget-wide v12, p2, v11

    mul-long/2addr v6, v12

    add-long/2addr v1, v6

    aget-wide v6, p1, v11

    aget-wide v12, p2, v0

    mul-long/2addr v6, v12

    add-long/2addr v1, v6

    aput-wide v1, p0, v11

    .line 139
    aget-wide v1, p1, v9

    aget-wide v6, p2, v9

    mul-long/2addr v1, v6

    aget-wide v6, p1, v3

    aget-wide v12, p2, v11

    mul-long/2addr v6, v12

    add-long/2addr v1, v6

    aget-wide v6, p1, v11

    aget-wide v12, p2, v3

    mul-long/2addr v6, v12

    add-long/2addr v1, v6

    mul-long/2addr v1, v4

    aget-wide v6, p1, v8

    aget-wide v12, p2, v10

    mul-long/2addr v6, v12

    add-long/2addr v1, v6

    aget-wide v6, p1, v10

    aget-wide v12, p2, v8

    mul-long/2addr v6, v12

    add-long/2addr v1, v6

    aget-wide v6, p1, v0

    const/4 v12, 0x6

    aget-wide v13, p2, v12

    mul-long/2addr v6, v13

    add-long/2addr v1, v6

    aget-wide v6, p1, v12

    aget-wide v13, p2, v0

    mul-long/2addr v6, v13

    add-long/2addr v1, v6

    aput-wide v1, p0, v12

    .line 145
    aget-wide v1, p1, v9

    aget-wide v6, p2, v10

    mul-long/2addr v1, v6

    aget-wide v6, p1, v10

    aget-wide v13, p2, v9

    mul-long/2addr v6, v13

    add-long/2addr v1, v6

    aget-wide v6, p1, v8

    aget-wide v13, p2, v11

    mul-long/2addr v6, v13

    add-long/2addr v1, v6

    aget-wide v6, p1, v11

    aget-wide v13, p2, v8

    mul-long/2addr v6, v13

    add-long/2addr v1, v6

    aget-wide v6, p1, v3

    aget-wide v13, p2, v12

    mul-long/2addr v6, v13

    add-long/2addr v1, v6

    aget-wide v6, p1, v12

    aget-wide v13, p2, v3

    mul-long/2addr v6, v13

    add-long/2addr v1, v6

    aget-wide v6, p1, v0

    const/4 v13, 0x7

    aget-wide v14, p2, v13

    mul-long/2addr v6, v14

    add-long/2addr v1, v6

    aget-wide v6, p1, v13

    aget-wide v14, p2, v0

    mul-long/2addr v6, v14

    add-long/2addr v1, v6

    aput-wide v1, p0, v13

    .line 154
    aget-wide v1, p1, v10

    aget-wide v6, p2, v10

    mul-long/2addr v1, v6

    aget-wide v6, p1, v9

    aget-wide v14, p2, v11

    mul-long/2addr v6, v14

    aget-wide v14, p1, v11

    aget-wide v16, p2, v9

    mul-long v14, v14, v16

    add-long/2addr v6, v14

    aget-wide v14, p1, v3

    aget-wide v16, p2, v13

    mul-long v14, v14, v16

    add-long/2addr v6, v14

    aget-wide v14, p1, v13

    aget-wide v16, p2, v3

    mul-long v14, v14, v16

    add-long/2addr v6, v14

    mul-long/2addr v6, v4

    add-long/2addr v1, v6

    aget-wide v6, p1, v8

    aget-wide v14, p2, v12

    mul-long/2addr v6, v14

    add-long/2addr v1, v6

    aget-wide v6, p1, v12

    aget-wide v14, p2, v8

    mul-long/2addr v6, v14

    add-long/2addr v1, v6

    aget-wide v6, p1, v0

    const/16 v14, 0x8

    aget-wide v15, p2, v14

    mul-long/2addr v6, v15

    add-long/2addr v1, v6

    aget-wide v6, p1, v14

    aget-wide v15, p2, v0

    mul-long/2addr v6, v15

    add-long/2addr v1, v6

    aput-wide v1, p0, v14

    .line 161
    aget-wide v1, p1, v10

    aget-wide v6, p2, v11

    mul-long/2addr v1, v6

    aget-wide v6, p1, v11

    aget-wide v15, p2, v10

    mul-long/2addr v6, v15

    add-long/2addr v1, v6

    aget-wide v6, p1, v9

    aget-wide v15, p2, v12

    mul-long/2addr v6, v15

    add-long/2addr v1, v6

    aget-wide v6, p1, v12

    aget-wide v15, p2, v9

    mul-long/2addr v6, v15

    add-long/2addr v1, v6

    aget-wide v6, p1, v8

    aget-wide v15, p2, v13

    mul-long/2addr v6, v15

    add-long/2addr v1, v6

    aget-wide v6, p1, v13

    aget-wide v15, p2, v8

    mul-long/2addr v6, v15

    add-long/2addr v1, v6

    aget-wide v6, p1, v3

    aget-wide v15, p2, v14

    mul-long/2addr v6, v15

    add-long/2addr v1, v6

    aget-wide v6, p1, v14

    aget-wide v15, p2, v3

    mul-long/2addr v6, v15

    add-long/2addr v1, v6

    aget-wide v6, p1, v0

    const/16 v15, 0x9

    aget-wide v16, p2, v15

    mul-long v6, v6, v16

    add-long/2addr v1, v6

    aget-wide v6, p1, v15

    aget-wide v16, p2, v0

    mul-long v6, v6, v16

    add-long/2addr v1, v6

    aput-wide v1, p0, v15

    .line 172
    aget-wide v0, p1, v11

    aget-wide v6, p2, v11

    mul-long/2addr v0, v6

    aget-wide v6, p1, v9

    aget-wide v16, p2, v13

    mul-long v6, v6, v16

    add-long/2addr v0, v6

    aget-wide v6, p1, v13

    aget-wide v16, p2, v9

    mul-long v6, v6, v16

    add-long/2addr v0, v6

    aget-wide v6, p1, v3

    aget-wide v16, p2, v15

    mul-long v6, v6, v16

    add-long/2addr v0, v6

    aget-wide v6, p1, v15

    aget-wide v2, p2, v3

    mul-long/2addr v6, v2

    add-long/2addr v0, v6

    mul-long/2addr v0, v4

    aget-wide v2, p1, v10

    aget-wide v6, p2, v12

    mul-long/2addr v2, v6

    add-long/2addr v0, v2

    aget-wide v2, p1, v12

    aget-wide v6, p2, v10

    mul-long/2addr v2, v6

    add-long/2addr v0, v2

    aget-wide v2, p1, v8

    aget-wide v6, p2, v14

    mul-long/2addr v2, v6

    add-long/2addr v0, v2

    aget-wide v2, p1, v14

    aget-wide v6, p2, v8

    mul-long/2addr v2, v6

    add-long/2addr v0, v2

    const/16 v2, 0xa

    aput-wide v0, p0, v2

    .line 178
    aget-wide v0, p1, v11

    aget-wide v2, p2, v12

    mul-long/2addr v0, v2

    aget-wide v2, p1, v12

    aget-wide v6, p2, v11

    mul-long/2addr v2, v6

    add-long/2addr v0, v2

    aget-wide v2, p1, v10

    aget-wide v6, p2, v13

    mul-long/2addr v2, v6

    add-long/2addr v0, v2

    aget-wide v2, p1, v13

    aget-wide v6, p2, v10

    mul-long/2addr v2, v6

    add-long/2addr v0, v2

    aget-wide v2, p1, v9

    aget-wide v6, p2, v14

    mul-long/2addr v2, v6

    add-long/2addr v0, v2

    aget-wide v2, p1, v14

    aget-wide v6, p2, v9

    mul-long/2addr v2, v6

    add-long/2addr v0, v2

    aget-wide v2, p1, v8

    aget-wide v6, p2, v15

    mul-long/2addr v2, v6

    add-long/2addr v0, v2

    aget-wide v2, p1, v15

    aget-wide v6, p2, v8

    mul-long/2addr v2, v6

    add-long/2addr v0, v2

    const/16 v2, 0xb

    aput-wide v0, p0, v2

    .line 187
    aget-wide v0, p1, v12

    aget-wide v2, p2, v12

    mul-long/2addr v0, v2

    aget-wide v2, p1, v11

    aget-wide v6, p2, v13

    mul-long/2addr v2, v6

    aget-wide v6, p1, v13

    aget-wide v16, p2, v11

    mul-long v6, v6, v16

    add-long/2addr v2, v6

    aget-wide v6, p1, v9

    aget-wide v16, p2, v15

    mul-long v6, v6, v16

    add-long/2addr v2, v6

    aget-wide v6, p1, v15

    aget-wide v8, p2, v9

    mul-long/2addr v6, v8

    add-long/2addr v2, v6

    mul-long/2addr v2, v4

    add-long/2addr v0, v2

    aget-wide v2, p1, v10

    aget-wide v6, p2, v14

    mul-long/2addr v2, v6

    add-long/2addr v0, v2

    aget-wide v2, p1, v14

    aget-wide v6, p2, v10

    mul-long/2addr v2, v6

    add-long/2addr v0, v2

    const/16 v2, 0xc

    aput-wide v0, p0, v2

    .line 192
    aget-wide v0, p1, v12

    aget-wide v2, p2, v13

    mul-long/2addr v0, v2

    aget-wide v2, p1, v13

    aget-wide v6, p2, v12

    mul-long/2addr v2, v6

    add-long/2addr v0, v2

    aget-wide v2, p1, v11

    aget-wide v6, p2, v14

    mul-long/2addr v2, v6

    add-long/2addr v0, v2

    aget-wide v2, p1, v14

    aget-wide v6, p2, v11

    mul-long/2addr v2, v6

    add-long/2addr v0, v2

    aget-wide v2, p1, v10

    aget-wide v6, p2, v15

    mul-long/2addr v2, v6

    add-long/2addr v0, v2

    aget-wide v2, p1, v15

    aget-wide v6, p2, v10

    mul-long/2addr v2, v6

    add-long/2addr v0, v2

    const/16 v2, 0xd

    aput-wide v0, p0, v2

    .line 199
    aget-wide v0, p1, v13

    aget-wide v2, p2, v13

    mul-long/2addr v0, v2

    aget-wide v2, p1, v11

    aget-wide v6, p2, v15

    mul-long/2addr v2, v6

    add-long/2addr v0, v2

    aget-wide v2, p1, v15

    aget-wide v6, p2, v11

    mul-long/2addr v2, v6

    add-long/2addr v0, v2

    mul-long/2addr v0, v4

    aget-wide v2, p1, v12

    aget-wide v6, p2, v14

    mul-long/2addr v2, v6

    add-long/2addr v0, v2

    aget-wide v2, p1, v14

    aget-wide v6, p2, v12

    mul-long/2addr v2, v6

    add-long/2addr v0, v2

    const/16 v2, 0xe

    aput-wide v0, p0, v2

    .line 201
    aget-wide v0, p1, v13

    aget-wide v2, p2, v14

    mul-long/2addr v0, v2

    aget-wide v2, p1, v14

    aget-wide v6, p2, v13

    mul-long/2addr v2, v6

    add-long/2addr v0, v2

    aget-wide v2, p1, v12

    aget-wide v6, p2, v15

    mul-long/2addr v2, v6

    add-long/2addr v0, v2

    aget-wide v2, p1, v15

    aget-wide v6, p2, v12

    mul-long/2addr v2, v6

    add-long/2addr v0, v2

    const/16 v2, 0xf

    aput-wide v0, p0, v2

    .line 202
    aget-wide v0, p1, v14

    aget-wide v2, p2, v14

    mul-long/2addr v0, v2

    aget-wide v2, p1, v13

    aget-wide v6, p2, v15

    mul-long/2addr v2, v6

    aget-wide v6, p1, v15

    aget-wide v8, p2, v13

    mul-long/2addr v6, v8

    add-long/2addr v2, v6

    mul-long/2addr v2, v4

    add-long/2addr v0, v2

    const/16 v2, 0x10

    aput-wide v0, p0, v2

    .line 203
    aget-wide v0, p1, v14

    aget-wide v2, p2, v15

    mul-long/2addr v0, v2

    aget-wide v2, p1, v15

    aget-wide v6, p2, v14

    mul-long/2addr v2, v6

    add-long/2addr v0, v2

    const/16 v2, 0x11

    aput-wide v0, p0, v2

    .line 204
    aget-wide v0, p1, v15

    mul-long/2addr v0, v4

    aget-wide v2, p2, v15

    mul-long/2addr v0, v2

    const/16 v2, 0x12

    aput-wide v0, p0, v2

    .line 205
    return-void
.end method

.method static reduce([J[J)V
    .locals 3
    .param p0, "input"    # [J
    .param p1, "output"    # [J
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "input",
            "output"
        }
    .end annotation

    .line 216
    array-length v0, p0

    const/4 v1, 0x0

    const/16 v2, 0x13

    if-ne v0, v2, :cond_0

    .line 217
    move-object v0, p0

    .local v0, "tmp":[J
    goto :goto_0

    .line 219
    .end local v0    # "tmp":[J
    :cond_0
    new-array v0, v2, [J

    .line 220
    .restart local v0    # "tmp":[J
    array-length v2, p0

    invoke-static {p0, v1, v0, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 222
    :goto_0
    invoke-static {v0}, Lcom/google/crypto/tink/internal/Field25519;->reduceSizeByModularReduction([J)V

    .line 223
    invoke-static {v0}, Lcom/google/crypto/tink/internal/Field25519;->reduceCoefficients([J)V

    .line 224
    const/16 v2, 0xa

    invoke-static {v0, v1, p1, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 225
    return-void
.end method

.method static reduceCoefficients([J)V
    .locals 12
    .param p0, "output"    # [J
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "output"
        }
    .end annotation

    .line 275
    const/16 v0, 0xa

    const-wide/16 v1, 0x0

    aput-wide v1, p0, v0

    .line 277
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    const/16 v4, 0x1a

    const-wide/32 v5, 0x4000000

    if-ge v3, v0, :cond_0

    .line 278
    aget-wide v7, p0, v3

    div-long/2addr v7, v5

    .line 282
    .local v7, "over":J
    aget-wide v5, p0, v3

    shl-long v9, v7, v4

    sub-long/2addr v5, v9

    aput-wide v5, p0, v3

    .line 283
    add-int/lit8 v4, v3, 0x1

    aget-wide v5, p0, v4

    add-long/2addr v5, v7

    aput-wide v5, p0, v4

    .line 290
    add-int/lit8 v4, v3, 0x1

    aget-wide v4, p0, v4

    const-wide/32 v9, 0x2000000

    div-long/2addr v4, v9

    .line 291
    .end local v7    # "over":J
    .local v4, "over":J
    add-int/lit8 v6, v3, 0x1

    aget-wide v7, p0, v6

    const/16 v9, 0x19

    shl-long v9, v4, v9

    sub-long/2addr v7, v9

    aput-wide v7, p0, v6

    .line 292
    add-int/lit8 v6, v3, 0x2

    aget-wide v7, p0, v6

    add-long/2addr v7, v4

    aput-wide v7, p0, v6

    .line 277
    .end local v4    # "over":J
    add-int/lit8 v3, v3, 0x2

    goto :goto_0

    .line 295
    .end local v3    # "i":I
    :cond_0
    const/4 v3, 0x0

    aget-wide v7, p0, v3

    aget-wide v9, p0, v0

    const/4 v11, 0x4

    shl-long/2addr v9, v11

    add-long/2addr v7, v9

    aput-wide v7, p0, v3

    .line 296
    aget-wide v7, p0, v3

    aget-wide v9, p0, v0

    const/4 v11, 0x1

    shl-long/2addr v9, v11

    add-long/2addr v7, v9

    aput-wide v7, p0, v3

    .line 297
    aget-wide v7, p0, v3

    aget-wide v9, p0, v0

    add-long/2addr v7, v9

    aput-wide v7, p0, v3

    .line 299
    aput-wide v1, p0, v0

    .line 302
    aget-wide v0, p0, v3

    div-long/2addr v0, v5

    .line 303
    .local v0, "over":J
    aget-wide v5, p0, v3

    shl-long v7, v0, v4

    sub-long/2addr v5, v7

    aput-wide v5, p0, v3

    .line 304
    aget-wide v2, p0, v11

    add-long/2addr v2, v0

    aput-wide v2, p0, v11

    .line 307
    return-void
.end method

.method static reduceSizeByModularReduction([J)V
    .locals 8
    .param p0, "output"    # [J
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "output"
        }
    .end annotation

    .line 240
    const/16 v0, 0x8

    aget-wide v1, p0, v0

    const/16 v3, 0x12

    aget-wide v4, p0, v3

    const/4 v6, 0x4

    shl-long/2addr v4, v6

    add-long/2addr v1, v4

    aput-wide v1, p0, v0

    .line 241
    aget-wide v1, p0, v0

    aget-wide v4, p0, v3

    const/4 v7, 0x1

    shl-long/2addr v4, v7

    add-long/2addr v1, v4

    aput-wide v1, p0, v0

    .line 242
    aget-wide v1, p0, v0

    aget-wide v3, p0, v3

    add-long/2addr v1, v3

    aput-wide v1, p0, v0

    .line 243
    const/4 v0, 0x7

    aget-wide v1, p0, v0

    const/16 v3, 0x11

    aget-wide v4, p0, v3

    shl-long/2addr v4, v6

    add-long/2addr v1, v4

    aput-wide v1, p0, v0

    .line 244
    aget-wide v1, p0, v0

    aget-wide v4, p0, v3

    shl-long/2addr v4, v7

    add-long/2addr v1, v4

    aput-wide v1, p0, v0

    .line 245
    aget-wide v1, p0, v0

    aget-wide v3, p0, v3

    add-long/2addr v1, v3

    aput-wide v1, p0, v0

    .line 246
    const/4 v0, 0x6

    aget-wide v1, p0, v0

    const/16 v3, 0x10

    aget-wide v4, p0, v3

    shl-long/2addr v4, v6

    add-long/2addr v1, v4

    aput-wide v1, p0, v0

    .line 247
    aget-wide v1, p0, v0

    aget-wide v4, p0, v3

    shl-long/2addr v4, v7

    add-long/2addr v1, v4

    aput-wide v1, p0, v0

    .line 248
    aget-wide v1, p0, v0

    aget-wide v3, p0, v3

    add-long/2addr v1, v3

    aput-wide v1, p0, v0

    .line 249
    const/4 v0, 0x5

    aget-wide v1, p0, v0

    const/16 v3, 0xf

    aget-wide v4, p0, v3

    shl-long/2addr v4, v6

    add-long/2addr v1, v4

    aput-wide v1, p0, v0

    .line 250
    aget-wide v1, p0, v0

    aget-wide v4, p0, v3

    shl-long/2addr v4, v7

    add-long/2addr v1, v4

    aput-wide v1, p0, v0

    .line 251
    aget-wide v1, p0, v0

    aget-wide v3, p0, v3

    add-long/2addr v1, v3

    aput-wide v1, p0, v0

    .line 252
    aget-wide v0, p0, v6

    const/16 v2, 0xe

    aget-wide v3, p0, v2

    shl-long/2addr v3, v6

    add-long/2addr v0, v3

    aput-wide v0, p0, v6

    .line 253
    aget-wide v0, p0, v6

    aget-wide v3, p0, v2

    shl-long/2addr v3, v7

    add-long/2addr v0, v3

    aput-wide v0, p0, v6

    .line 254
    aget-wide v0, p0, v6

    aget-wide v2, p0, v2

    add-long/2addr v0, v2

    aput-wide v0, p0, v6

    .line 255
    const/4 v0, 0x3

    aget-wide v1, p0, v0

    const/16 v3, 0xd

    aget-wide v4, p0, v3

    shl-long/2addr v4, v6

    add-long/2addr v1, v4

    aput-wide v1, p0, v0

    .line 256
    aget-wide v1, p0, v0

    aget-wide v4, p0, v3

    shl-long/2addr v4, v7

    add-long/2addr v1, v4

    aput-wide v1, p0, v0

    .line 257
    aget-wide v1, p0, v0

    aget-wide v3, p0, v3

    add-long/2addr v1, v3

    aput-wide v1, p0, v0

    .line 258
    const/4 v0, 0x2

    aget-wide v1, p0, v0

    const/16 v3, 0xc

    aget-wide v4, p0, v3

    shl-long/2addr v4, v6

    add-long/2addr v1, v4

    aput-wide v1, p0, v0

    .line 259
    aget-wide v1, p0, v0

    aget-wide v4, p0, v3

    shl-long/2addr v4, v7

    add-long/2addr v1, v4

    aput-wide v1, p0, v0

    .line 260
    aget-wide v1, p0, v0

    aget-wide v3, p0, v3

    add-long/2addr v1, v3

    aput-wide v1, p0, v0

    .line 261
    aget-wide v0, p0, v7

    const/16 v2, 0xb

    aget-wide v3, p0, v2

    shl-long/2addr v3, v6

    add-long/2addr v0, v3

    aput-wide v0, p0, v7

    .line 262
    aget-wide v0, p0, v7

    aget-wide v3, p0, v2

    shl-long/2addr v3, v7

    add-long/2addr v0, v3

    aput-wide v0, p0, v7

    .line 263
    aget-wide v0, p0, v7

    aget-wide v2, p0, v2

    add-long/2addr v0, v2

    aput-wide v0, p0, v7

    .line 264
    const/4 v0, 0x0

    aget-wide v1, p0, v0

    const/16 v3, 0xa

    aget-wide v4, p0, v3

    shl-long/2addr v4, v6

    add-long/2addr v1, v4

    aput-wide v1, p0, v0

    .line 265
    aget-wide v1, p0, v0

    aget-wide v4, p0, v3

    shl-long/2addr v4, v7

    add-long/2addr v1, v4

    aput-wide v1, p0, v0

    .line 266
    aget-wide v1, p0, v0

    aget-wide v3, p0, v3

    add-long/2addr v1, v3

    aput-wide v1, p0, v0

    .line 267
    return-void
.end method

.method static scalarProduct([J[JJ)V
    .locals 3
    .param p0, "output"    # [J
    .param p1, "in"    # [J
    .param p2, "scalar"    # J
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "output",
            "in",
            "scalar"
        }
    .end annotation

    .line 112
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    const/16 v1, 0xa

    if-ge v0, v1, :cond_0

    .line 113
    aget-wide v1, p1, v0

    mul-long/2addr v1, p2

    aput-wide v1, p0, v0

    .line 112
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 115
    .end local v0    # "i":I
    :cond_0
    return-void
.end method

.method static square([J[J)V
    .locals 1
    .param p0, "output"    # [J
    .param p1, "in"    # [J
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "output",
            "in"
        }
    .end annotation

    .line 365
    const/16 v0, 0x13

    new-array v0, v0, [J

    .line 366
    .local v0, "t":[J
    invoke-static {v0, p1}, Lcom/google/crypto/tink/internal/Field25519;->squareInner([J[J)V

    .line 369
    invoke-static {v0, p0}, Lcom/google/crypto/tink/internal/Field25519;->reduce([J[J)V

    .line 370
    return-void
.end method

.method private static squareInner([J[J)V
    .locals 23
    .param p0, "out"    # [J
    .param p1, "in"    # [J
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "out",
            "in"
        }
    .end annotation

    .line 333
    const/4 v0, 0x0

    aget-wide v1, p1, v0

    aget-wide v3, p1, v0

    mul-long/2addr v1, v3

    aput-wide v1, p0, v0

    .line 334
    aget-wide v1, p1, v0

    const-wide/16 v3, 0x2

    mul-long/2addr v1, v3

    const/4 v5, 0x1

    aget-wide v6, p1, v5

    mul-long/2addr v1, v6

    aput-wide v1, p0, v5

    .line 335
    aget-wide v1, p1, v5

    aget-wide v6, p1, v5

    mul-long/2addr v1, v6

    aget-wide v6, p1, v0

    const/4 v8, 0x2

    aget-wide v9, p1, v8

    mul-long/2addr v6, v9

    add-long/2addr v1, v6

    mul-long/2addr v1, v3

    aput-wide v1, p0, v8

    .line 336
    aget-wide v1, p1, v5

    aget-wide v6, p1, v8

    mul-long/2addr v1, v6

    aget-wide v6, p1, v0

    const/4 v9, 0x3

    aget-wide v10, p1, v9

    mul-long/2addr v6, v10

    add-long/2addr v1, v6

    mul-long/2addr v1, v3

    aput-wide v1, p0, v9

    .line 337
    aget-wide v1, p1, v8

    aget-wide v6, p1, v8

    mul-long/2addr v1, v6

    aget-wide v6, p1, v5

    const-wide/16 v10, 0x4

    mul-long/2addr v6, v10

    aget-wide v12, p1, v9

    mul-long/2addr v6, v12

    add-long/2addr v1, v6

    aget-wide v6, p1, v0

    mul-long/2addr v6, v3

    const/4 v12, 0x4

    aget-wide v13, p1, v12

    mul-long/2addr v6, v13

    add-long/2addr v1, v6

    aput-wide v1, p0, v12

    .line 338
    aget-wide v1, p1, v8

    aget-wide v6, p1, v9

    mul-long/2addr v1, v6

    aget-wide v6, p1, v5

    aget-wide v13, p1, v12

    mul-long/2addr v6, v13

    add-long/2addr v1, v6

    aget-wide v6, p1, v0

    const/4 v13, 0x5

    aget-wide v14, p1, v13

    mul-long/2addr v6, v14

    add-long/2addr v1, v6

    mul-long/2addr v1, v3

    aput-wide v1, p0, v13

    .line 339
    aget-wide v1, p1, v9

    aget-wide v6, p1, v9

    mul-long/2addr v1, v6

    aget-wide v6, p1, v8

    aget-wide v14, p1, v12

    mul-long/2addr v6, v14

    add-long/2addr v1, v6

    aget-wide v6, p1, v0

    const/4 v14, 0x6

    aget-wide v15, p1, v14

    mul-long/2addr v6, v15

    add-long/2addr v1, v6

    aget-wide v6, p1, v5

    mul-long/2addr v6, v3

    aget-wide v15, p1, v13

    mul-long/2addr v6, v15

    add-long/2addr v1, v6

    mul-long/2addr v1, v3

    aput-wide v1, p0, v14

    .line 340
    aget-wide v1, p1, v9

    aget-wide v6, p1, v12

    mul-long/2addr v1, v6

    aget-wide v6, p1, v8

    aget-wide v15, p1, v13

    mul-long/2addr v6, v15

    add-long/2addr v1, v6

    aget-wide v6, p1, v5

    aget-wide v15, p1, v14

    mul-long/2addr v6, v15

    add-long/2addr v1, v6

    aget-wide v6, p1, v0

    const/4 v15, 0x7

    aget-wide v16, p1, v15

    mul-long v6, v6, v16

    add-long/2addr v1, v6

    mul-long/2addr v1, v3

    aput-wide v1, p0, v15

    .line 341
    aget-wide v1, p1, v12

    aget-wide v6, p1, v12

    mul-long/2addr v1, v6

    aget-wide v6, p1, v8

    aget-wide v16, p1, v14

    mul-long v6, v6, v16

    aget-wide v16, p1, v0

    const/16 v18, 0x8

    aget-wide v19, p1, v18

    mul-long v16, v16, v19

    add-long v6, v6, v16

    aget-wide v16, p1, v5

    aget-wide v19, p1, v15

    mul-long v16, v16, v19

    aget-wide v19, p1, v9

    aget-wide v21, p1, v13

    mul-long v19, v19, v21

    add-long v16, v16, v19

    mul-long v16, v16, v3

    add-long v6, v6, v16

    mul-long/2addr v6, v3

    add-long/2addr v1, v6

    aput-wide v1, p0, v18

    .line 343
    aget-wide v1, p1, v12

    aget-wide v6, p1, v13

    mul-long/2addr v1, v6

    aget-wide v6, p1, v9

    aget-wide v16, p1, v14

    mul-long v6, v6, v16

    add-long/2addr v1, v6

    aget-wide v6, p1, v8

    aget-wide v16, p1, v15

    mul-long v6, v6, v16

    add-long/2addr v1, v6

    aget-wide v6, p1, v5

    aget-wide v16, p1, v18

    mul-long v6, v6, v16

    add-long/2addr v1, v6

    aget-wide v6, p1, v0

    const/16 v0, 0x9

    aget-wide v16, p1, v0

    mul-long v6, v6, v16

    add-long/2addr v1, v6

    mul-long/2addr v1, v3

    aput-wide v1, p0, v0

    .line 344
    aget-wide v1, p1, v13

    aget-wide v6, p1, v13

    mul-long/2addr v1, v6

    aget-wide v6, p1, v12

    aget-wide v16, p1, v14

    mul-long v6, v6, v16

    add-long/2addr v1, v6

    aget-wide v6, p1, v8

    aget-wide v16, p1, v18

    mul-long v6, v6, v16

    add-long/2addr v1, v6

    aget-wide v6, p1, v9

    aget-wide v16, p1, v15

    mul-long v6, v6, v16

    aget-wide v16, p1, v5

    aget-wide v19, p1, v0

    mul-long v16, v16, v19

    add-long v6, v6, v16

    mul-long/2addr v6, v3

    add-long/2addr v1, v6

    mul-long/2addr v1, v3

    const/16 v5, 0xa

    aput-wide v1, p0, v5

    .line 346
    aget-wide v1, p1, v13

    aget-wide v5, p1, v14

    mul-long/2addr v1, v5

    aget-wide v5, p1, v12

    aget-wide v16, p1, v15

    mul-long v5, v5, v16

    add-long/2addr v1, v5

    aget-wide v5, p1, v9

    aget-wide v16, p1, v18

    mul-long v5, v5, v16

    add-long/2addr v1, v5

    aget-wide v5, p1, v8

    aget-wide v7, p1, v0

    mul-long/2addr v5, v7

    add-long/2addr v1, v5

    mul-long/2addr v1, v3

    const/16 v5, 0xb

    aput-wide v1, p0, v5

    .line 347
    aget-wide v1, p1, v14

    aget-wide v5, p1, v14

    mul-long/2addr v1, v5

    aget-wide v5, p1, v12

    aget-wide v7, p1, v18

    mul-long/2addr v5, v7

    aget-wide v7, p1, v13

    aget-wide v16, p1, v15

    mul-long v7, v7, v16

    aget-wide v16, p1, v9

    aget-wide v19, p1, v0

    mul-long v16, v16, v19

    add-long v7, v7, v16

    mul-long/2addr v7, v3

    add-long/2addr v5, v7

    mul-long/2addr v5, v3

    add-long/2addr v1, v5

    const/16 v5, 0xc

    aput-wide v1, p0, v5

    .line 348
    aget-wide v1, p1, v14

    aget-wide v5, p1, v15

    mul-long/2addr v1, v5

    aget-wide v5, p1, v13

    aget-wide v7, p1, v18

    mul-long/2addr v5, v7

    add-long/2addr v1, v5

    aget-wide v5, p1, v12

    aget-wide v7, p1, v0

    mul-long/2addr v5, v7

    add-long/2addr v1, v5

    mul-long/2addr v1, v3

    const/16 v5, 0xd

    aput-wide v1, p0, v5

    .line 349
    aget-wide v1, p1, v15

    aget-wide v5, p1, v15

    mul-long/2addr v1, v5

    aget-wide v5, p1, v14

    aget-wide v7, p1, v18

    mul-long/2addr v5, v7

    add-long/2addr v1, v5

    aget-wide v5, p1, v13

    mul-long/2addr v5, v3

    aget-wide v7, p1, v0

    mul-long/2addr v5, v7

    add-long/2addr v1, v5

    mul-long/2addr v1, v3

    const/16 v5, 0xe

    aput-wide v1, p0, v5

    .line 350
    aget-wide v1, p1, v15

    aget-wide v5, p1, v18

    mul-long/2addr v1, v5

    aget-wide v5, p1, v14

    aget-wide v7, p1, v0

    mul-long/2addr v5, v7

    add-long/2addr v1, v5

    mul-long/2addr v1, v3

    const/16 v5, 0xf

    aput-wide v1, p0, v5

    .line 351
    aget-wide v1, p1, v18

    aget-wide v5, p1, v18

    mul-long/2addr v1, v5

    aget-wide v5, p1, v15

    mul-long/2addr v5, v10

    aget-wide v7, p1, v0

    mul-long/2addr v5, v7

    add-long/2addr v1, v5

    const/16 v5, 0x10

    aput-wide v1, p0, v5

    .line 352
    aget-wide v1, p1, v18

    mul-long/2addr v1, v3

    aget-wide v5, p1, v0

    mul-long/2addr v1, v5

    const/16 v5, 0x11

    aput-wide v1, p0, v5

    .line 353
    aget-wide v1, p1, v0

    mul-long/2addr v1, v3

    aget-wide v3, p1, v0

    mul-long/2addr v1, v3

    const/16 v0, 0x12

    aput-wide v1, p0, v0

    .line 354
    return-void
.end method

.method static sub([J[J)V
    .locals 0
    .param p0, "output"    # [J
    .param p1, "in"    # [J
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "output",
            "in"
        }
    .end annotation

    .line 107
    invoke-static {p0, p1, p0}, Lcom/google/crypto/tink/internal/Field25519;->sub([J[J[J)V

    .line 108
    return-void
.end method

.method static sub([J[J[J)V
    .locals 5
    .param p0, "output"    # [J
    .param p1, "in1"    # [J
    .param p2, "in2"    # [J
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "output",
            "in1",
            "in2"
        }
    .end annotation

    .line 96
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    const/16 v1, 0xa

    if-ge v0, v1, :cond_0

    .line 97
    aget-wide v1, p1, v0

    aget-wide v3, p2, v0

    sub-long/2addr v1, v3

    aput-wide v1, p0, v0

    .line 96
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 99
    .end local v0    # "i":I
    :cond_0
    return-void
.end method

.method static sum([J[J)V
    .locals 0
    .param p0, "output"    # [J
    .param p1, "in"    # [J
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "output",
            "in"
        }
    .end annotation

    .line 87
    invoke-static {p0, p0, p1}, Lcom/google/crypto/tink/internal/Field25519;->sum([J[J[J)V

    .line 88
    return-void
.end method

.method static sum([J[J[J)V
    .locals 5
    .param p0, "output"    # [J
    .param p1, "in1"    # [J
    .param p2, "in2"    # [J
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "output",
            "in1",
            "in2"
        }
    .end annotation

    .line 76
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    const/16 v1, 0xa

    if-ge v0, v1, :cond_0

    .line 77
    aget-wide v1, p1, v0

    aget-wide v3, p2, v0

    add-long/2addr v1, v3

    aput-wide v1, p0, v0

    .line 76
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 79
    .end local v0    # "i":I
    :cond_0
    return-void
.end method
