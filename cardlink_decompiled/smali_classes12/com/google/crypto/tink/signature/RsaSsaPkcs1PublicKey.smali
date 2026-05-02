.class public final Lcom/google/crypto/tink/signature/RsaSsaPkcs1PublicKey;
.super Lcom/google/crypto/tink/signature/SignaturePublicKey;
.source "RsaSsaPkcs1PublicKey.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/crypto/tink/signature/RsaSsaPkcs1PublicKey$Builder;
    }
.end annotation


# instance fields
.field private final idRequirement:Ljava/lang/Integer;
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end field

.field private final modulus:Ljava/math/BigInteger;

.field private final outputPrefix:Lcom/google/crypto/tink/util/Bytes;

.field private final parameters:Lcom/google/crypto/tink/signature/RsaSsaPkcs1Parameters;


# direct methods
.method private constructor <init>(Lcom/google/crypto/tink/signature/RsaSsaPkcs1Parameters;Ljava/math/BigInteger;Lcom/google/crypto/tink/util/Bytes;Ljava/lang/Integer;)V
    .locals 0
    .param p1, "parameters"    # Lcom/google/crypto/tink/signature/RsaSsaPkcs1Parameters;
    .param p2, "modulus"    # Ljava/math/BigInteger;
    .param p3, "outputPrefix"    # Lcom/google/crypto/tink/util/Bytes;
    .param p4, "idRequirement"    # Ljava/lang/Integer;
        .annotation runtime Ljavax/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "parameters",
            "modulus",
            "outputPrefix",
            "idRequirement"
        }
    .end annotation

    .line 125
    invoke-direct {p0}, Lcom/google/crypto/tink/signature/SignaturePublicKey;-><init>()V

    .line 126
    iput-object p1, p0, Lcom/google/crypto/tink/signature/RsaSsaPkcs1PublicKey;->parameters:Lcom/google/crypto/tink/signature/RsaSsaPkcs1Parameters;

    .line 127
    iput-object p2, p0, Lcom/google/crypto/tink/signature/RsaSsaPkcs1PublicKey;->modulus:Ljava/math/BigInteger;

    .line 128
    iput-object p3, p0, Lcom/google/crypto/tink/signature/RsaSsaPkcs1PublicKey;->outputPrefix:Lcom/google/crypto/tink/util/Bytes;

    .line 129
    iput-object p4, p0, Lcom/google/crypto/tink/signature/RsaSsaPkcs1PublicKey;->idRequirement:Ljava/lang/Integer;

    .line 130
    return-void
.end method

.method synthetic constructor <init>(Lcom/google/crypto/tink/signature/RsaSsaPkcs1Parameters;Ljava/math/BigInteger;Lcom/google/crypto/tink/util/Bytes;Ljava/lang/Integer;Lcom/google/crypto/tink/signature/RsaSsaPkcs1PublicKey$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/google/crypto/tink/signature/RsaSsaPkcs1Parameters;
    .param p2, "x1"    # Ljava/math/BigInteger;
    .param p3, "x2"    # Lcom/google/crypto/tink/util/Bytes;
    .param p4, "x3"    # Ljava/lang/Integer;
    .param p5, "x4"    # Lcom/google/crypto/tink/signature/RsaSsaPkcs1PublicKey$1;

    .line 40
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/google/crypto/tink/signature/RsaSsaPkcs1PublicKey;-><init>(Lcom/google/crypto/tink/signature/RsaSsaPkcs1Parameters;Ljava/math/BigInteger;Lcom/google/crypto/tink/util/Bytes;Ljava/lang/Integer;)V

    return-void
.end method

.method public static builder()Lcom/google/crypto/tink/signature/RsaSsaPkcs1PublicKey$Builder;
    .locals 2

    .line 138
    new-instance v0, Lcom/google/crypto/tink/signature/RsaSsaPkcs1PublicKey$Builder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/crypto/tink/signature/RsaSsaPkcs1PublicKey$Builder;-><init>(Lcom/google/crypto/tink/signature/RsaSsaPkcs1PublicKey$1;)V

    return-object v0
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

    .line 169
    instance-of v0, p1, Lcom/google/crypto/tink/signature/RsaSsaPkcs1PublicKey;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 170
    return v1

    .line 172
    :cond_0
    move-object v0, p1

    check-cast v0, Lcom/google/crypto/tink/signature/RsaSsaPkcs1PublicKey;

    .line 174
    .local v0, "that":Lcom/google/crypto/tink/signature/RsaSsaPkcs1PublicKey;
    iget-object v2, v0, Lcom/google/crypto/tink/signature/RsaSsaPkcs1PublicKey;->parameters:Lcom/google/crypto/tink/signature/RsaSsaPkcs1Parameters;

    iget-object v3, p0, Lcom/google/crypto/tink/signature/RsaSsaPkcs1PublicKey;->parameters:Lcom/google/crypto/tink/signature/RsaSsaPkcs1Parameters;

    invoke-virtual {v2, v3}, Lcom/google/crypto/tink/signature/RsaSsaPkcs1Parameters;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v2, v0, Lcom/google/crypto/tink/signature/RsaSsaPkcs1PublicKey;->modulus:Ljava/math/BigInteger;

    iget-object v3, p0, Lcom/google/crypto/tink/signature/RsaSsaPkcs1PublicKey;->modulus:Ljava/math/BigInteger;

    .line 175
    invoke-virtual {v2, v3}, Ljava/math/BigInteger;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v2, v0, Lcom/google/crypto/tink/signature/RsaSsaPkcs1PublicKey;->idRequirement:Ljava/lang/Integer;

    iget-object v3, p0, Lcom/google/crypto/tink/signature/RsaSsaPkcs1PublicKey;->idRequirement:Ljava/lang/Integer;

    .line 176
    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    nop

    .line 174
    :goto_0
    return v1
.end method

.method public getIdRequirementOrNull()Ljava/lang/Integer;
    .locals 1
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation

    .line 164
    iget-object v0, p0, Lcom/google/crypto/tink/signature/RsaSsaPkcs1PublicKey;->idRequirement:Ljava/lang/Integer;

    return-object v0
.end method

.method public getModulus()Ljava/math/BigInteger;
    .locals 1

    .line 148
    iget-object v0, p0, Lcom/google/crypto/tink/signature/RsaSsaPkcs1PublicKey;->modulus:Ljava/math/BigInteger;

    return-object v0
.end method

.method public getOutputPrefix()Lcom/google/crypto/tink/util/Bytes;
    .locals 1

    .line 153
    iget-object v0, p0, Lcom/google/crypto/tink/signature/RsaSsaPkcs1PublicKey;->outputPrefix:Lcom/google/crypto/tink/util/Bytes;

    return-object v0
.end method

.method public bridge synthetic getParameters()Lcom/google/crypto/tink/Parameters;
    .locals 1

    .line 39
    invoke-virtual {p0}, Lcom/google/crypto/tink/signature/RsaSsaPkcs1PublicKey;->getParameters()Lcom/google/crypto/tink/signature/RsaSsaPkcs1Parameters;

    move-result-object v0

    return-object v0
.end method

.method public getParameters()Lcom/google/crypto/tink/signature/RsaSsaPkcs1Parameters;
    .locals 1

    .line 158
    iget-object v0, p0, Lcom/google/crypto/tink/signature/RsaSsaPkcs1PublicKey;->parameters:Lcom/google/crypto/tink/signature/RsaSsaPkcs1Parameters;

    return-object v0
.end method

.method public bridge synthetic getParameters()Lcom/google/crypto/tink/signature/SignatureParameters;
    .locals 1

    .line 39
    invoke-virtual {p0}, Lcom/google/crypto/tink/signature/RsaSsaPkcs1PublicKey;->getParameters()Lcom/google/crypto/tink/signature/RsaSsaPkcs1Parameters;

    move-result-object v0

    return-object v0
.end method
