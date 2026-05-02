.class public final Lcom/google/crypto/tink/signature/Ed25519PrivateKey;
.super Lcom/google/crypto/tink/signature/SignaturePrivateKey;
.source "Ed25519PrivateKey.java"


# annotations
.annotation runtime Lcom/google/errorprone/annotations/Immutable;
.end annotation


# instance fields
.field private final privateKeyBytes:Lcom/google/crypto/tink/util/SecretBytes;

.field private final publicKey:Lcom/google/crypto/tink/signature/Ed25519PublicKey;


# direct methods
.method private constructor <init>(Lcom/google/crypto/tink/signature/Ed25519PublicKey;Lcom/google/crypto/tink/util/SecretBytes;)V
    .locals 0
    .param p1, "publicKey"    # Lcom/google/crypto/tink/signature/Ed25519PublicKey;
    .param p2, "privateKeyBytes"    # Lcom/google/crypto/tink/util/SecretBytes;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "publicKey",
            "privateKeyBytes"
        }
    .end annotation

    .line 42
    invoke-direct {p0}, Lcom/google/crypto/tink/signature/SignaturePrivateKey;-><init>()V

    .line 43
    iput-object p1, p0, Lcom/google/crypto/tink/signature/Ed25519PrivateKey;->publicKey:Lcom/google/crypto/tink/signature/Ed25519PublicKey;

    .line 44
    iput-object p2, p0, Lcom/google/crypto/tink/signature/Ed25519PrivateKey;->privateKeyBytes:Lcom/google/crypto/tink/util/SecretBytes;

    .line 45
    return-void
.end method

.method public static create(Lcom/google/crypto/tink/signature/Ed25519PublicKey;Lcom/google/crypto/tink/util/SecretBytes;)Lcom/google/crypto/tink/signature/Ed25519PrivateKey;
    .locals 5
    .param p0, "publicKey"    # Lcom/google/crypto/tink/signature/Ed25519PublicKey;
    .param p1, "privateKeyBytes"    # Lcom/google/crypto/tink/util/SecretBytes;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "publicKey",
            "privateKeyBytes"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/GeneralSecurityException;
        }
    .end annotation

    .line 55
    if-eqz p0, :cond_2

    .line 59
    invoke-virtual {p1}, Lcom/google/crypto/tink/util/SecretBytes;->size()I

    move-result v0

    const/16 v1, 0x20

    if-ne v0, v1, :cond_1

    .line 66
    invoke-virtual {p0}, Lcom/google/crypto/tink/signature/Ed25519PublicKey;->getPublicKeyBytes()Lcom/google/crypto/tink/util/Bytes;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/crypto/tink/util/Bytes;->toByteArray()[B

    move-result-object v0

    .line 67
    .local v0, "publicKeyBytes":[B
    invoke-static {}, Lcom/google/crypto/tink/InsecureSecretKeyAccess;->get()Lcom/google/crypto/tink/SecretKeyAccess;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/google/crypto/tink/util/SecretBytes;->toByteArray(Lcom/google/crypto/tink/SecretKeyAccess;)[B

    move-result-object v1

    .line 68
    .local v1, "secretSeed":[B
    nop

    .line 69
    invoke-static {v1}, Lcom/google/crypto/tink/internal/Ed25519;->getHashedScalar([B)[B

    move-result-object v2

    invoke-static {v2}, Lcom/google/crypto/tink/internal/Ed25519;->scalarMultWithBaseToBytes([B)[B

    move-result-object v2

    .line 71
    .local v2, "expectedPublicKeyBytes":[B
    invoke-static {v0, v2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 75
    new-instance v3, Lcom/google/crypto/tink/signature/Ed25519PrivateKey;

    invoke-direct {v3, p0, p1}, Lcom/google/crypto/tink/signature/Ed25519PrivateKey;-><init>(Lcom/google/crypto/tink/signature/Ed25519PublicKey;Lcom/google/crypto/tink/util/SecretBytes;)V

    return-object v3

    .line 72
    :cond_0
    new-instance v3, Ljava/security/GeneralSecurityException;

    const-string v4, "Ed25519 keys mismatch"

    invoke-direct {v3, v4}, Ljava/security/GeneralSecurityException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 60
    .end local v0    # "publicKeyBytes":[B
    .end local v1    # "secretSeed":[B
    .end local v2    # "expectedPublicKeyBytes":[B
    :cond_1
    new-instance v0, Ljava/security/GeneralSecurityException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Ed25519 key must be constructed with key of length 32 bytes, not "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 62
    invoke-virtual {p1}, Lcom/google/crypto/tink/util/SecretBytes;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/security/GeneralSecurityException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 56
    :cond_2
    new-instance v0, Ljava/security/GeneralSecurityException;

    const-string v1, "Ed25519 key cannot be constructed without an Ed25519 public key"

    invoke-direct {v0, v1}, Ljava/security/GeneralSecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public equalsKey(Lcom/google/crypto/tink/Key;)Z
    .locals 4
    .param p1, "o"    # Lcom/google/crypto/tink/Key;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "o"
        }
    .end annotation

    .line 99
    instance-of v0, p1, Lcom/google/crypto/tink/signature/Ed25519PrivateKey;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 100
    return v1

    .line 102
    :cond_0
    move-object v0, p1

    check-cast v0, Lcom/google/crypto/tink/signature/Ed25519PrivateKey;

    .line 103
    .local v0, "that":Lcom/google/crypto/tink/signature/Ed25519PrivateKey;
    iget-object v2, v0, Lcom/google/crypto/tink/signature/Ed25519PrivateKey;->publicKey:Lcom/google/crypto/tink/signature/Ed25519PublicKey;

    iget-object v3, p0, Lcom/google/crypto/tink/signature/Ed25519PrivateKey;->publicKey:Lcom/google/crypto/tink/signature/Ed25519PublicKey;

    invoke-virtual {v2, v3}, Lcom/google/crypto/tink/signature/Ed25519PublicKey;->equalsKey(Lcom/google/crypto/tink/Key;)Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v2, p0, Lcom/google/crypto/tink/signature/Ed25519PrivateKey;->privateKeyBytes:Lcom/google/crypto/tink/util/SecretBytes;

    iget-object v3, v0, Lcom/google/crypto/tink/signature/Ed25519PrivateKey;->privateKeyBytes:Lcom/google/crypto/tink/util/SecretBytes;

    .line 104
    invoke-virtual {v2, v3}, Lcom/google/crypto/tink/util/SecretBytes;->equalsSecretBytes(Lcom/google/crypto/tink/util/SecretBytes;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    nop

    .line 103
    :goto_0
    return v1
.end method

.method public bridge synthetic getParameters()Lcom/google/crypto/tink/Parameters;
    .locals 1

    .line 36
    invoke-virtual {p0}, Lcom/google/crypto/tink/signature/Ed25519PrivateKey;->getParameters()Lcom/google/crypto/tink/signature/Ed25519Parameters;

    move-result-object v0

    return-object v0
.end method

.method public getParameters()Lcom/google/crypto/tink/signature/Ed25519Parameters;
    .locals 1

    .line 80
    iget-object v0, p0, Lcom/google/crypto/tink/signature/Ed25519PrivateKey;->publicKey:Lcom/google/crypto/tink/signature/Ed25519PublicKey;

    invoke-virtual {v0}, Lcom/google/crypto/tink/signature/Ed25519PublicKey;->getParameters()Lcom/google/crypto/tink/signature/Ed25519Parameters;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getParameters()Lcom/google/crypto/tink/signature/SignatureParameters;
    .locals 1

    .line 36
    invoke-virtual {p0}, Lcom/google/crypto/tink/signature/Ed25519PrivateKey;->getParameters()Lcom/google/crypto/tink/signature/Ed25519Parameters;

    move-result-object v0

    return-object v0
.end method

.method public getPrivateKeyBytes()Lcom/google/crypto/tink/util/SecretBytes;
    .locals 1

    .line 94
    iget-object v0, p0, Lcom/google/crypto/tink/signature/Ed25519PrivateKey;->privateKeyBytes:Lcom/google/crypto/tink/util/SecretBytes;

    return-object v0
.end method

.method public bridge synthetic getPublicKey()Lcom/google/crypto/tink/Key;
    .locals 1

    .line 36
    invoke-virtual {p0}, Lcom/google/crypto/tink/signature/Ed25519PrivateKey;->getPublicKey()Lcom/google/crypto/tink/signature/Ed25519PublicKey;

    move-result-object v0

    return-object v0
.end method

.method public getPublicKey()Lcom/google/crypto/tink/signature/Ed25519PublicKey;
    .locals 1

    .line 85
    iget-object v0, p0, Lcom/google/crypto/tink/signature/Ed25519PrivateKey;->publicKey:Lcom/google/crypto/tink/signature/Ed25519PublicKey;

    return-object v0
.end method

.method public bridge synthetic getPublicKey()Lcom/google/crypto/tink/signature/SignaturePublicKey;
    .locals 1

    .line 36
    invoke-virtual {p0}, Lcom/google/crypto/tink/signature/Ed25519PrivateKey;->getPublicKey()Lcom/google/crypto/tink/signature/Ed25519PublicKey;

    move-result-object v0

    return-object v0
.end method
