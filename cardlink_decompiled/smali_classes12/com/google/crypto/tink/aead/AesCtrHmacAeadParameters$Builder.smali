.class public final Lcom/google/crypto/tink/aead/AesCtrHmacAeadParameters$Builder;
.super Ljava/lang/Object;
.source "AesCtrHmacAeadParameters.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/crypto/tink/aead/AesCtrHmacAeadParameters;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private aesKeySizeBytes:Ljava/lang/Integer;
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end field

.field private hashType:Lcom/google/crypto/tink/aead/AesCtrHmacAeadParameters$HashType;

.field private hmacKeySizeBytes:Ljava/lang/Integer;
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end field

.field private tagSizeBytes:Ljava/lang/Integer;
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end field

.field private variant:Lcom/google/crypto/tink/aead/AesCtrHmacAeadParameters$Variant;


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 83
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 77
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/google/crypto/tink/aead/AesCtrHmacAeadParameters$Builder;->aesKeySizeBytes:Ljava/lang/Integer;

    .line 78
    iput-object v0, p0, Lcom/google/crypto/tink/aead/AesCtrHmacAeadParameters$Builder;->hmacKeySizeBytes:Ljava/lang/Integer;

    .line 79
    iput-object v0, p0, Lcom/google/crypto/tink/aead/AesCtrHmacAeadParameters$Builder;->tagSizeBytes:Ljava/lang/Integer;

    .line 80
    iput-object v0, p0, Lcom/google/crypto/tink/aead/AesCtrHmacAeadParameters$Builder;->hashType:Lcom/google/crypto/tink/aead/AesCtrHmacAeadParameters$HashType;

    .line 81
    sget-object v0, Lcom/google/crypto/tink/aead/AesCtrHmacAeadParameters$Variant;->NO_PREFIX:Lcom/google/crypto/tink/aead/AesCtrHmacAeadParameters$Variant;

    iput-object v0, p0, Lcom/google/crypto/tink/aead/AesCtrHmacAeadParameters$Builder;->variant:Lcom/google/crypto/tink/aead/AesCtrHmacAeadParameters$Variant;

    .line 83
    return-void
.end method

.method synthetic constructor <init>(Lcom/google/crypto/tink/aead/AesCtrHmacAeadParameters$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/google/crypto/tink/aead/AesCtrHmacAeadParameters$1;

    .line 76
    invoke-direct {p0}, Lcom/google/crypto/tink/aead/AesCtrHmacAeadParameters$Builder;-><init>()V

    return-void
.end method

.method private static validateTagSizeBytes(ILcom/google/crypto/tink/aead/AesCtrHmacAeadParameters$HashType;)V
    .locals 3
    .param p0, "tagSizeBytes"    # I
    .param p1, "hashType"    # Lcom/google/crypto/tink/aead/AesCtrHmacAeadParameters$HashType;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "tagSizeBytes",
            "hashType"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/GeneralSecurityException;
        }
    .end annotation

    .line 135
    sget-object v0, Lcom/google/crypto/tink/aead/AesCtrHmacAeadParameters$HashType;->SHA1:Lcom/google/crypto/tink/aead/AesCtrHmacAeadParameters$HashType;

    if-ne p1, v0, :cond_1

    .line 136
    const/16 v0, 0x14

    if-gt p0, v0, :cond_0

    .line 141
    return-void

    .line 137
    :cond_0
    new-instance v0, Ljava/security/GeneralSecurityException;

    .line 139
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    .line 138
    const-string v2, "Invalid tag size in bytes %d; can be at most 20 bytes for SHA1"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/security/GeneralSecurityException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 143
    :cond_1
    sget-object v0, Lcom/google/crypto/tink/aead/AesCtrHmacAeadParameters$HashType;->SHA224:Lcom/google/crypto/tink/aead/AesCtrHmacAeadParameters$HashType;

    if-ne p1, v0, :cond_3

    .line 144
    const/16 v0, 0x1c

    if-gt p0, v0, :cond_2

    .line 150
    return-void

    .line 145
    :cond_2
    new-instance v0, Ljava/security/GeneralSecurityException;

    .line 148
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    .line 146
    const-string v2, "Invalid tag size in bytes %d; can be at most 28 bytes for SHA224"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/security/GeneralSecurityException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 152
    :cond_3
    sget-object v0, Lcom/google/crypto/tink/aead/AesCtrHmacAeadParameters$HashType;->SHA256:Lcom/google/crypto/tink/aead/AesCtrHmacAeadParameters$HashType;

    if-ne p1, v0, :cond_5

    .line 153
    const/16 v0, 0x20

    if-gt p0, v0, :cond_4

    .line 159
    return-void

    .line 154
    :cond_4
    new-instance v0, Ljava/security/GeneralSecurityException;

    .line 157
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    .line 155
    const-string v2, "Invalid tag size in bytes %d; can be at most 32 bytes for SHA256"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/security/GeneralSecurityException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 161
    :cond_5
    sget-object v0, Lcom/google/crypto/tink/aead/AesCtrHmacAeadParameters$HashType;->SHA384:Lcom/google/crypto/tink/aead/AesCtrHmacAeadParameters$HashType;

    if-ne p1, v0, :cond_7

    .line 162
    const/16 v0, 0x30

    if-gt p0, v0, :cond_6

    .line 168
    return-void

    .line 163
    :cond_6
    new-instance v0, Ljava/security/GeneralSecurityException;

    .line 166
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    .line 164
    const-string v2, "Invalid tag size in bytes %d; can be at most 48 bytes for SHA384"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/security/GeneralSecurityException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 170
    :cond_7
    sget-object v0, Lcom/google/crypto/tink/aead/AesCtrHmacAeadParameters$HashType;->SHA512:Lcom/google/crypto/tink/aead/AesCtrHmacAeadParameters$HashType;

    if-ne p1, v0, :cond_9

    .line 171
    const/16 v0, 0x40

    if-gt p0, v0, :cond_8

    .line 177
    return-void

    .line 172
    :cond_8
    new-instance v0, Ljava/security/GeneralSecurityException;

    .line 175
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    .line 173
    const-string v2, "Invalid tag size in bytes %d; can be at most 64 bytes for SHA512"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/security/GeneralSecurityException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 179
    :cond_9
    new-instance v0, Ljava/security/GeneralSecurityException;

    const-string v1, "unknown hash type; must be SHA1, SHA224, SHA256, SHA384 or SHA512"

    invoke-direct {v0, v1}, Ljava/security/GeneralSecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public build()Lcom/google/crypto/tink/aead/AesCtrHmacAeadParameters;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/GeneralSecurityException;
        }
    .end annotation

    .line 184
    iget-object v0, p0, Lcom/google/crypto/tink/aead/AesCtrHmacAeadParameters$Builder;->aesKeySizeBytes:Ljava/lang/Integer;

    if-eqz v0, :cond_4

    .line 187
    iget-object v0, p0, Lcom/google/crypto/tink/aead/AesCtrHmacAeadParameters$Builder;->hmacKeySizeBytes:Ljava/lang/Integer;

    if-eqz v0, :cond_3

    .line 190
    iget-object v0, p0, Lcom/google/crypto/tink/aead/AesCtrHmacAeadParameters$Builder;->tagSizeBytes:Ljava/lang/Integer;

    if-eqz v0, :cond_2

    .line 193
    iget-object v0, p0, Lcom/google/crypto/tink/aead/AesCtrHmacAeadParameters$Builder;->hashType:Lcom/google/crypto/tink/aead/AesCtrHmacAeadParameters$HashType;

    if-eqz v0, :cond_1

    .line 196
    iget-object v0, p0, Lcom/google/crypto/tink/aead/AesCtrHmacAeadParameters$Builder;->variant:Lcom/google/crypto/tink/aead/AesCtrHmacAeadParameters$Variant;

    if-eqz v0, :cond_0

    .line 199
    iget-object v0, p0, Lcom/google/crypto/tink/aead/AesCtrHmacAeadParameters$Builder;->tagSizeBytes:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iget-object v1, p0, Lcom/google/crypto/tink/aead/AesCtrHmacAeadParameters$Builder;->hashType:Lcom/google/crypto/tink/aead/AesCtrHmacAeadParameters$HashType;

    invoke-static {v0, v1}, Lcom/google/crypto/tink/aead/AesCtrHmacAeadParameters$Builder;->validateTagSizeBytes(ILcom/google/crypto/tink/aead/AesCtrHmacAeadParameters$HashType;)V

    .line 200
    new-instance v2, Lcom/google/crypto/tink/aead/AesCtrHmacAeadParameters;

    iget-object v0, p0, Lcom/google/crypto/tink/aead/AesCtrHmacAeadParameters$Builder;->aesKeySizeBytes:Ljava/lang/Integer;

    .line 201
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v3

    iget-object v0, p0, Lcom/google/crypto/tink/aead/AesCtrHmacAeadParameters$Builder;->hmacKeySizeBytes:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v4

    iget-object v0, p0, Lcom/google/crypto/tink/aead/AesCtrHmacAeadParameters$Builder;->tagSizeBytes:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v5

    iget-object v6, p0, Lcom/google/crypto/tink/aead/AesCtrHmacAeadParameters$Builder;->variant:Lcom/google/crypto/tink/aead/AesCtrHmacAeadParameters$Variant;

    iget-object v7, p0, Lcom/google/crypto/tink/aead/AesCtrHmacAeadParameters$Builder;->hashType:Lcom/google/crypto/tink/aead/AesCtrHmacAeadParameters$HashType;

    const/4 v8, 0x0

    invoke-direct/range {v2 .. v8}, Lcom/google/crypto/tink/aead/AesCtrHmacAeadParameters;-><init>(IIILcom/google/crypto/tink/aead/AesCtrHmacAeadParameters$Variant;Lcom/google/crypto/tink/aead/AesCtrHmacAeadParameters$HashType;Lcom/google/crypto/tink/aead/AesCtrHmacAeadParameters$1;)V

    .line 200
    return-object v2

    .line 197
    :cond_0
    new-instance v0, Ljava/security/GeneralSecurityException;

    const-string v1, "variant is not set"

    invoke-direct {v0, v1}, Ljava/security/GeneralSecurityException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 194
    :cond_1
    new-instance v0, Ljava/security/GeneralSecurityException;

    const-string v1, "hash type is not set"

    invoke-direct {v0, v1}, Ljava/security/GeneralSecurityException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 191
    :cond_2
    new-instance v0, Ljava/security/GeneralSecurityException;

    const-string v1, "tag size is not set"

    invoke-direct {v0, v1}, Ljava/security/GeneralSecurityException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 188
    :cond_3
    new-instance v0, Ljava/security/GeneralSecurityException;

    const-string v1, "HMAC key size is not set"

    invoke-direct {v0, v1}, Ljava/security/GeneralSecurityException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 185
    :cond_4
    new-instance v0, Ljava/security/GeneralSecurityException;

    const-string v1, "AES key size is not set"

    invoke-direct {v0, v1}, Ljava/security/GeneralSecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setAesKeySizeBytes(I)Lcom/google/crypto/tink/aead/AesCtrHmacAeadParameters$Builder;
    .locals 3
    .param p1, "aesKeySizeBytes"    # I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "aesKeySizeBytes"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/GeneralSecurityException;
        }
    .end annotation

    .line 88
    const/16 v0, 0x10

    if-eq p1, v0, :cond_1

    const/16 v0, 0x18

    if-eq p1, v0, :cond_1

    const/16 v0, 0x20

    if-ne p1, v0, :cond_0

    goto :goto_0

    .line 89
    :cond_0
    new-instance v0, Ljava/security/InvalidAlgorithmParameterException;

    .line 92
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    .line 90
    const-string v2, "Invalid key size %d; only 16-byte, 24-byte and 32-byte AES keys are supported"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/security/InvalidAlgorithmParameterException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 94
    :cond_1
    :goto_0
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lcom/google/crypto/tink/aead/AesCtrHmacAeadParameters$Builder;->aesKeySizeBytes:Ljava/lang/Integer;

    .line 95
    return-object p0
.end method

.method public setHashType(Lcom/google/crypto/tink/aead/AesCtrHmacAeadParameters$HashType;)Lcom/google/crypto/tink/aead/AesCtrHmacAeadParameters$Builder;
    .locals 0
    .param p1, "hashType"    # Lcom/google/crypto/tink/aead/AesCtrHmacAeadParameters$HashType;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "hashType"
        }
    .end annotation

    .line 129
    iput-object p1, p0, Lcom/google/crypto/tink/aead/AesCtrHmacAeadParameters$Builder;->hashType:Lcom/google/crypto/tink/aead/AesCtrHmacAeadParameters$HashType;

    .line 130
    return-object p0
.end method

.method public setHmacKeySizeBytes(I)Lcom/google/crypto/tink/aead/AesCtrHmacAeadParameters$Builder;
    .locals 3
    .param p1, "hmacKeySizeBytes"    # I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "hmacKeySizeBytes"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/GeneralSecurityException;
        }
    .end annotation

    .line 101
    const/16 v0, 0x10

    if-lt p1, v0, :cond_0

    .line 107
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lcom/google/crypto/tink/aead/AesCtrHmacAeadParameters$Builder;->hmacKeySizeBytes:Ljava/lang/Integer;

    .line 108
    return-object p0

    .line 102
    :cond_0
    new-instance v0, Ljava/security/InvalidAlgorithmParameterException;

    .line 105
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    .line 103
    const-string v2, "Invalid key size in bytes %d; HMAC key must be at least 16 bytes"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/security/InvalidAlgorithmParameterException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setTagSizeBytes(I)Lcom/google/crypto/tink/aead/AesCtrHmacAeadParameters$Builder;
    .locals 3
    .param p1, "tagSizeBytes"    # I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "tagSizeBytes"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/GeneralSecurityException;
        }
    .end annotation

    .line 113
    const/16 v0, 0xa

    if-lt p1, v0, :cond_0

    .line 117
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lcom/google/crypto/tink/aead/AesCtrHmacAeadParameters$Builder;->tagSizeBytes:Ljava/lang/Integer;

    .line 118
    return-object p0

    .line 114
    :cond_0
    new-instance v0, Ljava/security/GeneralSecurityException;

    .line 115
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "Invalid tag size in bytes %d; must be at least 10 bytes"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/security/GeneralSecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setVariant(Lcom/google/crypto/tink/aead/AesCtrHmacAeadParameters$Variant;)Lcom/google/crypto/tink/aead/AesCtrHmacAeadParameters$Builder;
    .locals 0
    .param p1, "variant"    # Lcom/google/crypto/tink/aead/AesCtrHmacAeadParameters$Variant;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "variant"
        }
    .end annotation

    .line 123
    iput-object p1, p0, Lcom/google/crypto/tink/aead/AesCtrHmacAeadParameters$Builder;->variant:Lcom/google/crypto/tink/aead/AesCtrHmacAeadParameters$Variant;

    .line 124
    return-object p0
.end method
