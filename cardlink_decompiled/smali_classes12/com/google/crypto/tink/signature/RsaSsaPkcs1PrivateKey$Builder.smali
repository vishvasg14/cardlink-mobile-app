.class public Lcom/google/crypto/tink/signature/RsaSsaPkcs1PrivateKey$Builder;
.super Ljava/lang/Object;
.source "RsaSsaPkcs1PrivateKey.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/crypto/tink/signature/RsaSsaPkcs1PrivateKey;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# static fields
.field private static final PRIME_CERTAINTY:I = 0xa


# instance fields
.field private d:Lcom/google/crypto/tink/util/SecretBigInteger;
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end field

.field private dP:Lcom/google/crypto/tink/util/SecretBigInteger;
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end field

.field private dQ:Lcom/google/crypto/tink/util/SecretBigInteger;
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end field

.field private p:Lcom/google/crypto/tink/util/SecretBigInteger;
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end field

.field private publicKey:Lcom/google/crypto/tink/signature/RsaSsaPkcs1PublicKey;
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end field

.field private q:Lcom/google/crypto/tink/util/SecretBigInteger;
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end field

.field private qInv:Lcom/google/crypto/tink/util/SecretBigInteger;
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end field


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/google/crypto/tink/signature/RsaSsaPkcs1PrivateKey$Builder;->publicKey:Lcom/google/crypto/tink/signature/RsaSsaPkcs1PublicKey;

    .line 51
    iput-object v0, p0, Lcom/google/crypto/tink/signature/RsaSsaPkcs1PrivateKey$Builder;->d:Lcom/google/crypto/tink/util/SecretBigInteger;

    .line 52
    iput-object v0, p0, Lcom/google/crypto/tink/signature/RsaSsaPkcs1PrivateKey$Builder;->p:Lcom/google/crypto/tink/util/SecretBigInteger;

    .line 53
    iput-object v0, p0, Lcom/google/crypto/tink/signature/RsaSsaPkcs1PrivateKey$Builder;->q:Lcom/google/crypto/tink/util/SecretBigInteger;

    .line 54
    iput-object v0, p0, Lcom/google/crypto/tink/signature/RsaSsaPkcs1PrivateKey$Builder;->dP:Lcom/google/crypto/tink/util/SecretBigInteger;

    .line 55
    iput-object v0, p0, Lcom/google/crypto/tink/signature/RsaSsaPkcs1PrivateKey$Builder;->dQ:Lcom/google/crypto/tink/util/SecretBigInteger;

    .line 56
    iput-object v0, p0, Lcom/google/crypto/tink/signature/RsaSsaPkcs1PrivateKey$Builder;->qInv:Lcom/google/crypto/tink/util/SecretBigInteger;

    .line 58
    return-void
.end method

.method synthetic constructor <init>(Lcom/google/crypto/tink/signature/RsaSsaPkcs1PrivateKey$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/google/crypto/tink/signature/RsaSsaPkcs1PrivateKey$1;

    .line 49
    invoke-direct {p0}, Lcom/google/crypto/tink/signature/RsaSsaPkcs1PrivateKey$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public build()Lcom/google/crypto/tink/signature/RsaSsaPkcs1PrivateKey;
    .locals 23
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/GeneralSecurityException;
        }
    .end annotation

    .line 125
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/google/crypto/tink/signature/RsaSsaPkcs1PrivateKey$Builder;->publicKey:Lcom/google/crypto/tink/signature/RsaSsaPkcs1PublicKey;

    if-eqz v1, :cond_b

    .line 128
    iget-object v1, v0, Lcom/google/crypto/tink/signature/RsaSsaPkcs1PrivateKey$Builder;->p:Lcom/google/crypto/tink/util/SecretBigInteger;

    if-eqz v1, :cond_a

    iget-object v1, v0, Lcom/google/crypto/tink/signature/RsaSsaPkcs1PrivateKey$Builder;->q:Lcom/google/crypto/tink/util/SecretBigInteger;

    if-eqz v1, :cond_a

    .line 131
    iget-object v1, v0, Lcom/google/crypto/tink/signature/RsaSsaPkcs1PrivateKey$Builder;->d:Lcom/google/crypto/tink/util/SecretBigInteger;

    if-eqz v1, :cond_9

    .line 134
    iget-object v1, v0, Lcom/google/crypto/tink/signature/RsaSsaPkcs1PrivateKey$Builder;->dP:Lcom/google/crypto/tink/util/SecretBigInteger;

    if-eqz v1, :cond_8

    iget-object v1, v0, Lcom/google/crypto/tink/signature/RsaSsaPkcs1PrivateKey$Builder;->dQ:Lcom/google/crypto/tink/util/SecretBigInteger;

    if-eqz v1, :cond_8

    .line 137
    iget-object v1, v0, Lcom/google/crypto/tink/signature/RsaSsaPkcs1PrivateKey$Builder;->qInv:Lcom/google/crypto/tink/util/SecretBigInteger;

    if-eqz v1, :cond_7

    .line 140
    iget-object v1, v0, Lcom/google/crypto/tink/signature/RsaSsaPkcs1PrivateKey$Builder;->publicKey:Lcom/google/crypto/tink/signature/RsaSsaPkcs1PublicKey;

    invoke-virtual {v1}, Lcom/google/crypto/tink/signature/RsaSsaPkcs1PublicKey;->getParameters()Lcom/google/crypto/tink/signature/RsaSsaPkcs1Parameters;

    move-result-object v1

    invoke-virtual {v1}, Lcom/google/crypto/tink/signature/RsaSsaPkcs1Parameters;->getPublicExponent()Ljava/math/BigInteger;

    move-result-object v1

    .line 141
    .local v1, "e":Ljava/math/BigInteger;
    iget-object v2, v0, Lcom/google/crypto/tink/signature/RsaSsaPkcs1PrivateKey$Builder;->publicKey:Lcom/google/crypto/tink/signature/RsaSsaPkcs1PublicKey;

    invoke-virtual {v2}, Lcom/google/crypto/tink/signature/RsaSsaPkcs1PublicKey;->getModulus()Ljava/math/BigInteger;

    move-result-object v2

    .line 143
    .local v2, "n":Ljava/math/BigInteger;
    iget-object v3, v0, Lcom/google/crypto/tink/signature/RsaSsaPkcs1PrivateKey$Builder;->p:Lcom/google/crypto/tink/util/SecretBigInteger;

    invoke-static {}, Lcom/google/crypto/tink/InsecureSecretKeyAccess;->get()Lcom/google/crypto/tink/SecretKeyAccess;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/google/crypto/tink/util/SecretBigInteger;->getBigInteger(Lcom/google/crypto/tink/SecretKeyAccess;)Ljava/math/BigInteger;

    move-result-object v3

    .line 144
    .local v3, "ip":Ljava/math/BigInteger;
    iget-object v4, v0, Lcom/google/crypto/tink/signature/RsaSsaPkcs1PrivateKey$Builder;->q:Lcom/google/crypto/tink/util/SecretBigInteger;

    invoke-static {}, Lcom/google/crypto/tink/InsecureSecretKeyAccess;->get()Lcom/google/crypto/tink/SecretKeyAccess;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/google/crypto/tink/util/SecretBigInteger;->getBigInteger(Lcom/google/crypto/tink/SecretKeyAccess;)Ljava/math/BigInteger;

    move-result-object v4

    .line 145
    .local v4, "iq":Ljava/math/BigInteger;
    iget-object v5, v0, Lcom/google/crypto/tink/signature/RsaSsaPkcs1PrivateKey$Builder;->d:Lcom/google/crypto/tink/util/SecretBigInteger;

    invoke-static {}, Lcom/google/crypto/tink/InsecureSecretKeyAccess;->get()Lcom/google/crypto/tink/SecretKeyAccess;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/google/crypto/tink/util/SecretBigInteger;->getBigInteger(Lcom/google/crypto/tink/SecretKeyAccess;)Ljava/math/BigInteger;

    move-result-object v5

    .line 146
    .local v5, "id":Ljava/math/BigInteger;
    iget-object v6, v0, Lcom/google/crypto/tink/signature/RsaSsaPkcs1PrivateKey$Builder;->dP:Lcom/google/crypto/tink/util/SecretBigInteger;

    invoke-static {}, Lcom/google/crypto/tink/InsecureSecretKeyAccess;->get()Lcom/google/crypto/tink/SecretKeyAccess;

    move-result-object v7

    invoke-virtual {v6, v7}, Lcom/google/crypto/tink/util/SecretBigInteger;->getBigInteger(Lcom/google/crypto/tink/SecretKeyAccess;)Ljava/math/BigInteger;

    move-result-object v6

    .line 147
    .local v6, "idP":Ljava/math/BigInteger;
    iget-object v7, v0, Lcom/google/crypto/tink/signature/RsaSsaPkcs1PrivateKey$Builder;->dQ:Lcom/google/crypto/tink/util/SecretBigInteger;

    invoke-static {}, Lcom/google/crypto/tink/InsecureSecretKeyAccess;->get()Lcom/google/crypto/tink/SecretKeyAccess;

    move-result-object v8

    invoke-virtual {v7, v8}, Lcom/google/crypto/tink/util/SecretBigInteger;->getBigInteger(Lcom/google/crypto/tink/SecretKeyAccess;)Ljava/math/BigInteger;

    move-result-object v7

    .line 148
    .local v7, "idQ":Ljava/math/BigInteger;
    iget-object v8, v0, Lcom/google/crypto/tink/signature/RsaSsaPkcs1PrivateKey$Builder;->qInv:Lcom/google/crypto/tink/util/SecretBigInteger;

    invoke-static {}, Lcom/google/crypto/tink/InsecureSecretKeyAccess;->get()Lcom/google/crypto/tink/SecretKeyAccess;

    move-result-object v9

    invoke-virtual {v8, v9}, Lcom/google/crypto/tink/util/SecretBigInteger;->getBigInteger(Lcom/google/crypto/tink/SecretKeyAccess;)Ljava/math/BigInteger;

    move-result-object v8

    .line 150
    .local v8, "iqInv":Ljava/math/BigInteger;
    const/16 v9, 0xa

    invoke-virtual {v3, v9}, Ljava/math/BigInteger;->isProbablePrime(I)Z

    move-result v10

    if-eqz v10, :cond_6

    .line 153
    invoke-virtual {v4, v9}, Ljava/math/BigInteger;->isProbablePrime(I)Z

    move-result v9

    if-eqz v9, :cond_5

    .line 156
    invoke-virtual {v3, v4}, Ljava/math/BigInteger;->multiply(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v9

    invoke-virtual {v9, v2}, Ljava/math/BigInteger;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_4

    .line 161
    sget-object v9, Ljava/math/BigInteger;->ONE:Ljava/math/BigInteger;

    invoke-virtual {v3, v9}, Ljava/math/BigInteger;->subtract(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v9

    .line 162
    .local v9, "pMinusOne":Ljava/math/BigInteger;
    sget-object v10, Ljava/math/BigInteger;->ONE:Ljava/math/BigInteger;

    invoke-virtual {v4, v10}, Ljava/math/BigInteger;->subtract(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v10

    .line 163
    .local v10, "qMinusOne":Ljava/math/BigInteger;
    invoke-virtual {v9, v10}, Ljava/math/BigInteger;->gcd(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v11

    invoke-virtual {v9, v11}, Ljava/math/BigInteger;->divide(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v11

    invoke-virtual {v11, v10}, Ljava/math/BigInteger;->multiply(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v11

    .line 164
    .local v11, "lambda":Ljava/math/BigInteger;
    invoke-virtual {v1, v5}, Ljava/math/BigInteger;->multiply(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v12

    invoke-virtual {v12, v11}, Ljava/math/BigInteger;->mod(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v12

    sget-object v13, Ljava/math/BigInteger;->ONE:Ljava/math/BigInteger;

    invoke-virtual {v12, v13}, Ljava/math/BigInteger;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_3

    .line 167
    invoke-virtual {v1, v6}, Ljava/math/BigInteger;->multiply(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v12

    invoke-virtual {v12, v9}, Ljava/math/BigInteger;->mod(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v12

    sget-object v13, Ljava/math/BigInteger;->ONE:Ljava/math/BigInteger;

    invoke-virtual {v12, v13}, Ljava/math/BigInteger;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_2

    .line 170
    invoke-virtual {v1, v7}, Ljava/math/BigInteger;->multiply(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v12

    invoke-virtual {v12, v10}, Ljava/math/BigInteger;->mod(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v12

    sget-object v13, Ljava/math/BigInteger;->ONE:Ljava/math/BigInteger;

    invoke-virtual {v12, v13}, Ljava/math/BigInteger;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_1

    .line 173
    invoke-virtual {v4, v8}, Ljava/math/BigInteger;->multiply(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v12

    invoke-virtual {v12, v3}, Ljava/math/BigInteger;->mod(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v12

    sget-object v13, Ljava/math/BigInteger;->ONE:Ljava/math/BigInteger;

    invoke-virtual {v12, v13}, Ljava/math/BigInteger;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_0

    .line 176
    new-instance v13, Lcom/google/crypto/tink/signature/RsaSsaPkcs1PrivateKey;

    iget-object v14, v0, Lcom/google/crypto/tink/signature/RsaSsaPkcs1PrivateKey$Builder;->publicKey:Lcom/google/crypto/tink/signature/RsaSsaPkcs1PublicKey;

    iget-object v15, v0, Lcom/google/crypto/tink/signature/RsaSsaPkcs1PrivateKey$Builder;->p:Lcom/google/crypto/tink/util/SecretBigInteger;

    iget-object v12, v0, Lcom/google/crypto/tink/signature/RsaSsaPkcs1PrivateKey$Builder;->q:Lcom/google/crypto/tink/util/SecretBigInteger;

    move-object/from16 v22, v1

    .end local v1    # "e":Ljava/math/BigInteger;
    .local v22, "e":Ljava/math/BigInteger;
    iget-object v1, v0, Lcom/google/crypto/tink/signature/RsaSsaPkcs1PrivateKey$Builder;->d:Lcom/google/crypto/tink/util/SecretBigInteger;

    move-object/from16 v17, v1

    iget-object v1, v0, Lcom/google/crypto/tink/signature/RsaSsaPkcs1PrivateKey$Builder;->dP:Lcom/google/crypto/tink/util/SecretBigInteger;

    move-object/from16 v18, v1

    iget-object v1, v0, Lcom/google/crypto/tink/signature/RsaSsaPkcs1PrivateKey$Builder;->dQ:Lcom/google/crypto/tink/util/SecretBigInteger;

    move-object/from16 v19, v1

    iget-object v1, v0, Lcom/google/crypto/tink/signature/RsaSsaPkcs1PrivateKey$Builder;->qInv:Lcom/google/crypto/tink/util/SecretBigInteger;

    const/16 v21, 0x0

    move-object/from16 v20, v1

    move-object/from16 v16, v12

    invoke-direct/range {v13 .. v21}, Lcom/google/crypto/tink/signature/RsaSsaPkcs1PrivateKey;-><init>(Lcom/google/crypto/tink/signature/RsaSsaPkcs1PublicKey;Lcom/google/crypto/tink/util/SecretBigInteger;Lcom/google/crypto/tink/util/SecretBigInteger;Lcom/google/crypto/tink/util/SecretBigInteger;Lcom/google/crypto/tink/util/SecretBigInteger;Lcom/google/crypto/tink/util/SecretBigInteger;Lcom/google/crypto/tink/util/SecretBigInteger;Lcom/google/crypto/tink/signature/RsaSsaPkcs1PrivateKey$1;)V

    return-object v13

    .line 174
    .end local v22    # "e":Ljava/math/BigInteger;
    .restart local v1    # "e":Ljava/math/BigInteger;
    :cond_0
    move-object/from16 v22, v1

    .end local v1    # "e":Ljava/math/BigInteger;
    .restart local v22    # "e":Ljava/math/BigInteger;
    new-instance v1, Ljava/security/GeneralSecurityException;

    const-string v12, "qInv is invalid."

    invoke-direct {v1, v12}, Ljava/security/GeneralSecurityException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 171
    .end local v22    # "e":Ljava/math/BigInteger;
    .restart local v1    # "e":Ljava/math/BigInteger;
    :cond_1
    move-object/from16 v22, v1

    .end local v1    # "e":Ljava/math/BigInteger;
    .restart local v22    # "e":Ljava/math/BigInteger;
    new-instance v1, Ljava/security/GeneralSecurityException;

    const-string v12, "dQ is invalid."

    invoke-direct {v1, v12}, Ljava/security/GeneralSecurityException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 168
    .end local v22    # "e":Ljava/math/BigInteger;
    .restart local v1    # "e":Ljava/math/BigInteger;
    :cond_2
    move-object/from16 v22, v1

    .end local v1    # "e":Ljava/math/BigInteger;
    .restart local v22    # "e":Ljava/math/BigInteger;
    new-instance v1, Ljava/security/GeneralSecurityException;

    const-string v12, "dP is invalid."

    invoke-direct {v1, v12}, Ljava/security/GeneralSecurityException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 165
    .end local v22    # "e":Ljava/math/BigInteger;
    .restart local v1    # "e":Ljava/math/BigInteger;
    :cond_3
    move-object/from16 v22, v1

    .end local v1    # "e":Ljava/math/BigInteger;
    .restart local v22    # "e":Ljava/math/BigInteger;
    new-instance v1, Ljava/security/GeneralSecurityException;

    const-string v12, "D is invalid."

    invoke-direct {v1, v12}, Ljava/security/GeneralSecurityException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 157
    .end local v9    # "pMinusOne":Ljava/math/BigInteger;
    .end local v10    # "qMinusOne":Ljava/math/BigInteger;
    .end local v11    # "lambda":Ljava/math/BigInteger;
    .end local v22    # "e":Ljava/math/BigInteger;
    .restart local v1    # "e":Ljava/math/BigInteger;
    :cond_4
    move-object/from16 v22, v1

    .end local v1    # "e":Ljava/math/BigInteger;
    .restart local v22    # "e":Ljava/math/BigInteger;
    new-instance v1, Ljava/security/GeneralSecurityException;

    const-string v9, "Prime p times prime q is not equal to the public key\'s modulus"

    invoke-direct {v1, v9}, Ljava/security/GeneralSecurityException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 154
    .end local v22    # "e":Ljava/math/BigInteger;
    .restart local v1    # "e":Ljava/math/BigInteger;
    :cond_5
    move-object/from16 v22, v1

    .end local v1    # "e":Ljava/math/BigInteger;
    .restart local v22    # "e":Ljava/math/BigInteger;
    new-instance v1, Ljava/security/GeneralSecurityException;

    const-string v9, "q is not a prime"

    invoke-direct {v1, v9}, Ljava/security/GeneralSecurityException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 151
    .end local v22    # "e":Ljava/math/BigInteger;
    .restart local v1    # "e":Ljava/math/BigInteger;
    :cond_6
    move-object/from16 v22, v1

    .end local v1    # "e":Ljava/math/BigInteger;
    .restart local v22    # "e":Ljava/math/BigInteger;
    new-instance v1, Ljava/security/GeneralSecurityException;

    const-string v9, "p is not a prime"

    invoke-direct {v1, v9}, Ljava/security/GeneralSecurityException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 138
    .end local v2    # "n":Ljava/math/BigInteger;
    .end local v3    # "ip":Ljava/math/BigInteger;
    .end local v4    # "iq":Ljava/math/BigInteger;
    .end local v5    # "id":Ljava/math/BigInteger;
    .end local v6    # "idP":Ljava/math/BigInteger;
    .end local v7    # "idQ":Ljava/math/BigInteger;
    .end local v8    # "iqInv":Ljava/math/BigInteger;
    .end local v22    # "e":Ljava/math/BigInteger;
    :cond_7
    new-instance v1, Ljava/security/GeneralSecurityException;

    const-string v2, "Cannot build without CRT coefficient"

    invoke-direct {v1, v2}, Ljava/security/GeneralSecurityException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 135
    :cond_8
    new-instance v1, Ljava/security/GeneralSecurityException;

    const-string v2, "Cannot build without prime exponents"

    invoke-direct {v1, v2}, Ljava/security/GeneralSecurityException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 132
    :cond_9
    new-instance v1, Ljava/security/GeneralSecurityException;

    const-string v2, "Cannot build without private exponent"

    invoke-direct {v1, v2}, Ljava/security/GeneralSecurityException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 129
    :cond_a
    new-instance v1, Ljava/security/GeneralSecurityException;

    const-string v2, "Cannot build without prime factors"

    invoke-direct {v1, v2}, Ljava/security/GeneralSecurityException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 126
    :cond_b
    new-instance v1, Ljava/security/GeneralSecurityException;

    const-string v2, "Cannot build without a RSA SSA PKCS1 public key"

    invoke-direct {v1, v2}, Ljava/security/GeneralSecurityException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public setCrtCoefficient(Lcom/google/crypto/tink/util/SecretBigInteger;)Lcom/google/crypto/tink/signature/RsaSsaPkcs1PrivateKey$Builder;
    .locals 0
    .param p1, "qInv"    # Lcom/google/crypto/tink/util/SecretBigInteger;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "qInv"
        }
    .end annotation

    .line 117
    iput-object p1, p0, Lcom/google/crypto/tink/signature/RsaSsaPkcs1PrivateKey$Builder;->qInv:Lcom/google/crypto/tink/util/SecretBigInteger;

    .line 118
    return-object p0
.end method

.method public setPrimeExponents(Lcom/google/crypto/tink/util/SecretBigInteger;Lcom/google/crypto/tink/util/SecretBigInteger;)Lcom/google/crypto/tink/signature/RsaSsaPkcs1PrivateKey$Builder;
    .locals 0
    .param p1, "dP"    # Lcom/google/crypto/tink/util/SecretBigInteger;
    .param p2, "dQ"    # Lcom/google/crypto/tink/util/SecretBigInteger;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "dP",
            "dQ"
        }
    .end annotation

    .line 103
    iput-object p1, p0, Lcom/google/crypto/tink/signature/RsaSsaPkcs1PrivateKey$Builder;->dP:Lcom/google/crypto/tink/util/SecretBigInteger;

    .line 104
    iput-object p2, p0, Lcom/google/crypto/tink/signature/RsaSsaPkcs1PrivateKey$Builder;->dQ:Lcom/google/crypto/tink/util/SecretBigInteger;

    .line 105
    return-object p0
.end method

.method public setPrimes(Lcom/google/crypto/tink/util/SecretBigInteger;Lcom/google/crypto/tink/util/SecretBigInteger;)Lcom/google/crypto/tink/signature/RsaSsaPkcs1PrivateKey$Builder;
    .locals 0
    .param p1, "p"    # Lcom/google/crypto/tink/util/SecretBigInteger;
    .param p2, "q"    # Lcom/google/crypto/tink/util/SecretBigInteger;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "p",
            "q"
        }
    .end annotation

    .line 78
    iput-object p1, p0, Lcom/google/crypto/tink/signature/RsaSsaPkcs1PrivateKey$Builder;->p:Lcom/google/crypto/tink/util/SecretBigInteger;

    .line 79
    iput-object p2, p0, Lcom/google/crypto/tink/signature/RsaSsaPkcs1PrivateKey$Builder;->q:Lcom/google/crypto/tink/util/SecretBigInteger;

    .line 80
    return-object p0
.end method

.method public setPrivateExponent(Lcom/google/crypto/tink/util/SecretBigInteger;)Lcom/google/crypto/tink/signature/RsaSsaPkcs1PrivateKey$Builder;
    .locals 0
    .param p1, "d"    # Lcom/google/crypto/tink/util/SecretBigInteger;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "d"
        }
    .end annotation

    .line 90
    iput-object p1, p0, Lcom/google/crypto/tink/signature/RsaSsaPkcs1PrivateKey$Builder;->d:Lcom/google/crypto/tink/util/SecretBigInteger;

    .line 91
    return-object p0
.end method

.method public setPublicKey(Lcom/google/crypto/tink/signature/RsaSsaPkcs1PublicKey;)Lcom/google/crypto/tink/signature/RsaSsaPkcs1PrivateKey$Builder;
    .locals 0
    .param p1, "publicKey"    # Lcom/google/crypto/tink/signature/RsaSsaPkcs1PublicKey;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "publicKey"
        }
    .end annotation

    .line 67
    iput-object p1, p0, Lcom/google/crypto/tink/signature/RsaSsaPkcs1PrivateKey$Builder;->publicKey:Lcom/google/crypto/tink/signature/RsaSsaPkcs1PublicKey;

    .line 68
    return-object p0
.end method
