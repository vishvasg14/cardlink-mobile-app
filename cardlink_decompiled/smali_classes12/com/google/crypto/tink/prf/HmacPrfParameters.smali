.class public final Lcom/google/crypto/tink/prf/HmacPrfParameters;
.super Lcom/google/crypto/tink/prf/PrfParameters;
.source "HmacPrfParameters.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/crypto/tink/prf/HmacPrfParameters$Builder;,
        Lcom/google/crypto/tink/prf/HmacPrfParameters$HashType;
    }
.end annotation


# static fields
.field private static final MIN_KEY_SIZE:I = 0x10


# instance fields
.field private final hashType:Lcom/google/crypto/tink/prf/HmacPrfParameters$HashType;

.field private final keySizeBytes:I


# direct methods
.method private constructor <init>(ILcom/google/crypto/tink/prf/HmacPrfParameters$HashType;)V
    .locals 0
    .param p1, "keySizeBytes"    # I
    .param p2, "hashType"    # Lcom/google/crypto/tink/prf/HmacPrfParameters$HashType;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "keySizeBytes",
            "hashType"
        }
    .end annotation

    .line 96
    invoke-direct {p0}, Lcom/google/crypto/tink/prf/PrfParameters;-><init>()V

    .line 97
    iput p1, p0, Lcom/google/crypto/tink/prf/HmacPrfParameters;->keySizeBytes:I

    .line 98
    iput-object p2, p0, Lcom/google/crypto/tink/prf/HmacPrfParameters;->hashType:Lcom/google/crypto/tink/prf/HmacPrfParameters$HashType;

    .line 99
    return-void
.end method

.method synthetic constructor <init>(ILcom/google/crypto/tink/prf/HmacPrfParameters$HashType;Lcom/google/crypto/tink/prf/HmacPrfParameters$1;)V
    .locals 0
    .param p1, "x0"    # I
    .param p2, "x1"    # Lcom/google/crypto/tink/prf/HmacPrfParameters$HashType;
    .param p3, "x2"    # Lcom/google/crypto/tink/prf/HmacPrfParameters$1;

    .line 34
    invoke-direct {p0, p1, p2}, Lcom/google/crypto/tink/prf/HmacPrfParameters;-><init>(ILcom/google/crypto/tink/prf/HmacPrfParameters$HashType;)V

    return-void
.end method

.method public static builder()Lcom/google/crypto/tink/prf/HmacPrfParameters$Builder;
    .locals 2

    .line 102
    new-instance v0, Lcom/google/crypto/tink/prf/HmacPrfParameters$Builder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/crypto/tink/prf/HmacPrfParameters$Builder;-><init>(Lcom/google/crypto/tink/prf/HmacPrfParameters$1;)V

    return-object v0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 4
    .param p1, "o"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "o"
        }
    .end annotation

    .line 115
    instance-of v0, p1, Lcom/google/crypto/tink/prf/HmacPrfParameters;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 116
    return v1

    .line 118
    :cond_0
    move-object v0, p1

    check-cast v0, Lcom/google/crypto/tink/prf/HmacPrfParameters;

    .line 119
    .local v0, "that":Lcom/google/crypto/tink/prf/HmacPrfParameters;
    invoke-virtual {v0}, Lcom/google/crypto/tink/prf/HmacPrfParameters;->getKeySizeBytes()I

    move-result v2

    invoke-virtual {p0}, Lcom/google/crypto/tink/prf/HmacPrfParameters;->getKeySizeBytes()I

    move-result v3

    if-ne v2, v3, :cond_1

    invoke-virtual {v0}, Lcom/google/crypto/tink/prf/HmacPrfParameters;->getHashType()Lcom/google/crypto/tink/prf/HmacPrfParameters$HashType;

    move-result-object v2

    invoke-virtual {p0}, Lcom/google/crypto/tink/prf/HmacPrfParameters;->getHashType()Lcom/google/crypto/tink/prf/HmacPrfParameters$HashType;

    move-result-object v3

    if-ne v2, v3, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1
.end method

.method public getHashType()Lcom/google/crypto/tink/prf/HmacPrfParameters$HashType;
    .locals 1

    .line 110
    iget-object v0, p0, Lcom/google/crypto/tink/prf/HmacPrfParameters;->hashType:Lcom/google/crypto/tink/prf/HmacPrfParameters$HashType;

    return-object v0
.end method

.method public getKeySizeBytes()I
    .locals 1

    .line 106
    iget v0, p0, Lcom/google/crypto/tink/prf/HmacPrfParameters;->keySizeBytes:I

    return v0
.end method

.method public hasIdRequirement()Z
    .locals 1

    .line 129
    const/4 v0, 0x0

    return v0
.end method

.method public hashCode()I
    .locals 3

    .line 124
    iget v0, p0, Lcom/google/crypto/tink/prf/HmacPrfParameters;->keySizeBytes:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v1, p0, Lcom/google/crypto/tink/prf/HmacPrfParameters;->hashType:Lcom/google/crypto/tink/prf/HmacPrfParameters$HashType;

    const-class v2, Lcom/google/crypto/tink/prf/HmacPrfParameters;

    filled-new-array {v2, v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 134
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "HMAC PRF Parameters (hashType: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/google/crypto/tink/prf/HmacPrfParameters;->hashType:Lcom/google/crypto/tink/prf/HmacPrfParameters$HashType;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " and "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/google/crypto/tink/prf/HmacPrfParameters;->keySizeBytes:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "-byte key)"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
