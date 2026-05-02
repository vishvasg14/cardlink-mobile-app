.class Lcom/google/crypto/tink/internal/Ed25519$CachedXYT;
.super Ljava/lang/Object;
.source "Ed25519.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/crypto/tink/internal/Ed25519;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "CachedXYT"
.end annotation


# instance fields
.field final t2d:[J

.field final yMinusX:[J

.field final yPlusX:[J


# direct methods
.method constructor <init>()V
    .locals 3

    .line 300
    const/16 v0, 0xa

    new-array v1, v0, [J

    new-array v2, v0, [J

    new-array v0, v0, [J

    invoke-direct {p0, v1, v2, v0}, Lcom/google/crypto/tink/internal/Ed25519$CachedXYT;-><init>([J[J[J)V

    .line 304
    return-void
.end method

.method constructor <init>(Lcom/google/crypto/tink/internal/Ed25519$CachedXYT;)V
    .locals 2
    .param p1, "other"    # Lcom/google/crypto/tink/internal/Ed25519$CachedXYT;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "other"
        }
    .end annotation

    .line 319
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 320
    iget-object v0, p1, Lcom/google/crypto/tink/internal/Ed25519$CachedXYT;->yPlusX:[J

    const/16 v1, 0xa

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([JI)[J

    move-result-object v0

    iput-object v0, p0, Lcom/google/crypto/tink/internal/Ed25519$CachedXYT;->yPlusX:[J

    .line 321
    iget-object v0, p1, Lcom/google/crypto/tink/internal/Ed25519$CachedXYT;->yMinusX:[J

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([JI)[J

    move-result-object v0

    iput-object v0, p0, Lcom/google/crypto/tink/internal/Ed25519$CachedXYT;->yMinusX:[J

    .line 322
    iget-object v0, p1, Lcom/google/crypto/tink/internal/Ed25519$CachedXYT;->t2d:[J

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([JI)[J

    move-result-object v0

    iput-object v0, p0, Lcom/google/crypto/tink/internal/Ed25519$CachedXYT;->t2d:[J

    .line 323
    return-void
.end method

.method constructor <init>([J[J[J)V
    .locals 0
    .param p1, "yPlusX"    # [J
    .param p2, "yMinusX"    # [J
    .param p3, "t2d"    # [J
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "yPlusX",
            "yMinusX",
            "t2d"
        }
    .end annotation

    .line 313
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 314
    iput-object p1, p0, Lcom/google/crypto/tink/internal/Ed25519$CachedXYT;->yPlusX:[J

    .line 315
    iput-object p2, p0, Lcom/google/crypto/tink/internal/Ed25519$CachedXYT;->yMinusX:[J

    .line 316
    iput-object p3, p0, Lcom/google/crypto/tink/internal/Ed25519$CachedXYT;->t2d:[J

    .line 317
    return-void
.end method


# virtual methods
.method copyConditional(Lcom/google/crypto/tink/internal/Ed25519$CachedXYT;I)V
    .locals 2
    .param p1, "other"    # Lcom/google/crypto/tink/internal/Ed25519$CachedXYT;
    .param p2, "icopy"    # I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "other",
            "icopy"
        }
    .end annotation

    .line 334
    iget-object v0, p0, Lcom/google/crypto/tink/internal/Ed25519$CachedXYT;->yPlusX:[J

    iget-object v1, p1, Lcom/google/crypto/tink/internal/Ed25519$CachedXYT;->yPlusX:[J

    invoke-static {v0, v1, p2}, Lcom/google/crypto/tink/internal/Curve25519;->copyConditional([J[JI)V

    .line 335
    iget-object v0, p0, Lcom/google/crypto/tink/internal/Ed25519$CachedXYT;->yMinusX:[J

    iget-object v1, p1, Lcom/google/crypto/tink/internal/Ed25519$CachedXYT;->yMinusX:[J

    invoke-static {v0, v1, p2}, Lcom/google/crypto/tink/internal/Curve25519;->copyConditional([J[JI)V

    .line 336
    iget-object v0, p0, Lcom/google/crypto/tink/internal/Ed25519$CachedXYT;->t2d:[J

    iget-object v1, p1, Lcom/google/crypto/tink/internal/Ed25519$CachedXYT;->t2d:[J

    invoke-static {v0, v1, p2}, Lcom/google/crypto/tink/internal/Curve25519;->copyConditional([J[JI)V

    .line 337
    return-void
.end method

.method multByZ([J[J)V
    .locals 2
    .param p1, "output"    # [J
    .param p2, "in"    # [J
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

    .line 327
    const/4 v0, 0x0

    const/16 v1, 0xa

    invoke-static {p2, v0, p1, v0, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 328
    return-void
.end method
