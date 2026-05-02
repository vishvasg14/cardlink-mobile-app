.class public Lcom/google/crypto/tink/daead/AesSivKey$Builder;
.super Ljava/lang/Object;
.source "AesSivKey.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/crypto/tink/daead/AesSivKey;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field private idRequirement:Ljava/lang/Integer;
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end field

.field private keyBytes:Lcom/google/crypto/tink/util/SecretBytes;
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end field

.field private parameters:Lcom/google/crypto/tink/daead/AesSivParameters;
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end field


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/google/crypto/tink/daead/AesSivKey$Builder;->parameters:Lcom/google/crypto/tink/daead/AesSivParameters;

    .line 50
    iput-object v0, p0, Lcom/google/crypto/tink/daead/AesSivKey$Builder;->keyBytes:Lcom/google/crypto/tink/util/SecretBytes;

    .line 51
    iput-object v0, p0, Lcom/google/crypto/tink/daead/AesSivKey$Builder;->idRequirement:Ljava/lang/Integer;

    .line 53
    return-void
.end method

.method synthetic constructor <init>(Lcom/google/crypto/tink/daead/AesSivKey$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/google/crypto/tink/daead/AesSivKey$1;

    .line 48
    invoke-direct {p0}, Lcom/google/crypto/tink/daead/AesSivKey$Builder;-><init>()V

    return-void
.end method

.method private getOutputPrefix()Lcom/google/crypto/tink/util/Bytes;
    .locals 4

    .line 96
    iget-object v0, p0, Lcom/google/crypto/tink/daead/AesSivKey$Builder;->parameters:Lcom/google/crypto/tink/daead/AesSivParameters;

    invoke-virtual {v0}, Lcom/google/crypto/tink/daead/AesSivParameters;->getVariant()Lcom/google/crypto/tink/daead/AesSivParameters$Variant;

    move-result-object v0

    sget-object v1, Lcom/google/crypto/tink/daead/AesSivParameters$Variant;->NO_PREFIX:Lcom/google/crypto/tink/daead/AesSivParameters$Variant;

    const/4 v2, 0x0

    if-ne v0, v1, :cond_0

    .line 97
    new-array v0, v2, [B

    invoke-static {v0}, Lcom/google/crypto/tink/util/Bytes;->copyFrom([B)Lcom/google/crypto/tink/util/Bytes;

    move-result-object v0

    return-object v0

    .line 99
    :cond_0
    iget-object v0, p0, Lcom/google/crypto/tink/daead/AesSivKey$Builder;->parameters:Lcom/google/crypto/tink/daead/AesSivParameters;

    invoke-virtual {v0}, Lcom/google/crypto/tink/daead/AesSivParameters;->getVariant()Lcom/google/crypto/tink/daead/AesSivParameters$Variant;

    move-result-object v0

    sget-object v1, Lcom/google/crypto/tink/daead/AesSivParameters$Variant;->CRUNCHY:Lcom/google/crypto/tink/daead/AesSivParameters$Variant;

    const/4 v3, 0x5

    if-ne v0, v1, :cond_1

    .line 100
    invoke-static {v3}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v0

    iget-object v1, p0, Lcom/google/crypto/tink/daead/AesSivKey$Builder;->idRequirement:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    invoke-static {v0}, Lcom/google/crypto/tink/util/Bytes;->copyFrom([B)Lcom/google/crypto/tink/util/Bytes;

    move-result-object v0

    return-object v0

    .line 102
    :cond_1
    iget-object v0, p0, Lcom/google/crypto/tink/daead/AesSivKey$Builder;->parameters:Lcom/google/crypto/tink/daead/AesSivParameters;

    invoke-virtual {v0}, Lcom/google/crypto/tink/daead/AesSivParameters;->getVariant()Lcom/google/crypto/tink/daead/AesSivParameters$Variant;

    move-result-object v0

    sget-object v1, Lcom/google/crypto/tink/daead/AesSivParameters$Variant;->TINK:Lcom/google/crypto/tink/daead/AesSivParameters$Variant;

    if-ne v0, v1, :cond_2

    .line 103
    invoke-static {v3}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v0

    iget-object v1, p0, Lcom/google/crypto/tink/daead/AesSivKey$Builder;->idRequirement:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    invoke-static {v0}, Lcom/google/crypto/tink/util/Bytes;->copyFrom([B)Lcom/google/crypto/tink/util/Bytes;

    move-result-object v0

    return-object v0

    .line 105
    :cond_2
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unknown AesSivParameters.Variant: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/google/crypto/tink/daead/AesSivKey$Builder;->parameters:Lcom/google/crypto/tink/daead/AesSivParameters;

    .line 106
    invoke-virtual {v2}, Lcom/google/crypto/tink/daead/AesSivParameters;->getVariant()Lcom/google/crypto/tink/daead/AesSivParameters$Variant;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public build()Lcom/google/crypto/tink/daead/AesSivKey;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/GeneralSecurityException;
        }
    .end annotation

    .line 74
    iget-object v0, p0, Lcom/google/crypto/tink/daead/AesSivKey$Builder;->parameters:Lcom/google/crypto/tink/daead/AesSivParameters;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/google/crypto/tink/daead/AesSivKey$Builder;->keyBytes:Lcom/google/crypto/tink/util/SecretBytes;

    if-eqz v0, :cond_5

    .line 78
    iget-object v0, p0, Lcom/google/crypto/tink/daead/AesSivKey$Builder;->parameters:Lcom/google/crypto/tink/daead/AesSivParameters;

    invoke-virtual {v0}, Lcom/google/crypto/tink/daead/AesSivParameters;->getKeySizeBytes()I

    move-result v0

    iget-object v1, p0, Lcom/google/crypto/tink/daead/AesSivKey$Builder;->keyBytes:Lcom/google/crypto/tink/util/SecretBytes;

    invoke-virtual {v1}, Lcom/google/crypto/tink/util/SecretBytes;->size()I

    move-result v1

    if-ne v0, v1, :cond_4

    .line 82
    iget-object v0, p0, Lcom/google/crypto/tink/daead/AesSivKey$Builder;->parameters:Lcom/google/crypto/tink/daead/AesSivParameters;

    invoke-virtual {v0}, Lcom/google/crypto/tink/daead/AesSivParameters;->hasIdRequirement()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/google/crypto/tink/daead/AesSivKey$Builder;->idRequirement:Ljava/lang/Integer;

    if-eqz v0, :cond_0

    goto :goto_0

    .line 83
    :cond_0
    new-instance v0, Ljava/security/GeneralSecurityException;

    const-string v1, "Cannot create key without ID requirement with parameters with ID requirement"

    invoke-direct {v0, v1}, Ljava/security/GeneralSecurityException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 87
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/google/crypto/tink/daead/AesSivKey$Builder;->parameters:Lcom/google/crypto/tink/daead/AesSivParameters;

    invoke-virtual {v0}, Lcom/google/crypto/tink/daead/AesSivParameters;->hasIdRequirement()Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/google/crypto/tink/daead/AesSivKey$Builder;->idRequirement:Ljava/lang/Integer;

    if-nez v0, :cond_2

    goto :goto_1

    .line 88
    :cond_2
    new-instance v0, Ljava/security/GeneralSecurityException;

    const-string v1, "Cannot create key with ID requirement with parameters without ID requirement"

    invoke-direct {v0, v1}, Ljava/security/GeneralSecurityException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 91
    :cond_3
    :goto_1
    invoke-direct {p0}, Lcom/google/crypto/tink/daead/AesSivKey$Builder;->getOutputPrefix()Lcom/google/crypto/tink/util/Bytes;

    move-result-object v5

    .line 92
    .local v5, "outputPrefix":Lcom/google/crypto/tink/util/Bytes;
    new-instance v2, Lcom/google/crypto/tink/daead/AesSivKey;

    iget-object v3, p0, Lcom/google/crypto/tink/daead/AesSivKey$Builder;->parameters:Lcom/google/crypto/tink/daead/AesSivParameters;

    iget-object v4, p0, Lcom/google/crypto/tink/daead/AesSivKey$Builder;->keyBytes:Lcom/google/crypto/tink/util/SecretBytes;

    iget-object v6, p0, Lcom/google/crypto/tink/daead/AesSivKey$Builder;->idRequirement:Ljava/lang/Integer;

    const/4 v7, 0x0

    invoke-direct/range {v2 .. v7}, Lcom/google/crypto/tink/daead/AesSivKey;-><init>(Lcom/google/crypto/tink/daead/AesSivParameters;Lcom/google/crypto/tink/util/SecretBytes;Lcom/google/crypto/tink/util/Bytes;Ljava/lang/Integer;Lcom/google/crypto/tink/daead/AesSivKey$1;)V

    return-object v2

    .line 79
    .end local v5    # "outputPrefix":Lcom/google/crypto/tink/util/Bytes;
    :cond_4
    new-instance v0, Ljava/security/GeneralSecurityException;

    const-string v1, "Key size mismatch"

    invoke-direct {v0, v1}, Ljava/security/GeneralSecurityException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 75
    :cond_5
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Cannot build without parameters and/or key material"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setIdRequirement(Ljava/lang/Integer;)Lcom/google/crypto/tink/daead/AesSivKey$Builder;
    .locals 0
    .param p1, "idRequirement"    # Ljava/lang/Integer;
        .annotation runtime Ljavax/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "idRequirement"
        }
    .end annotation

    .line 69
    iput-object p1, p0, Lcom/google/crypto/tink/daead/AesSivKey$Builder;->idRequirement:Ljava/lang/Integer;

    .line 70
    return-object p0
.end method

.method public setKeyBytes(Lcom/google/crypto/tink/util/SecretBytes;)Lcom/google/crypto/tink/daead/AesSivKey$Builder;
    .locals 0
    .param p1, "keyBytes"    # Lcom/google/crypto/tink/util/SecretBytes;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "keyBytes"
        }
    .end annotation

    .line 63
    iput-object p1, p0, Lcom/google/crypto/tink/daead/AesSivKey$Builder;->keyBytes:Lcom/google/crypto/tink/util/SecretBytes;

    .line 64
    return-object p0
.end method

.method public setParameters(Lcom/google/crypto/tink/daead/AesSivParameters;)Lcom/google/crypto/tink/daead/AesSivKey$Builder;
    .locals 0
    .param p1, "parameters"    # Lcom/google/crypto/tink/daead/AesSivParameters;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "parameters"
        }
    .end annotation

    .line 57
    iput-object p1, p0, Lcom/google/crypto/tink/daead/AesSivKey$Builder;->parameters:Lcom/google/crypto/tink/daead/AesSivParameters;

    .line 58
    return-object p0
.end method
