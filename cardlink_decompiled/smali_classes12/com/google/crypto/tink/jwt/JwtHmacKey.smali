.class public Lcom/google/crypto/tink/jwt/JwtHmacKey;
.super Lcom/google/crypto/tink/jwt/JwtMacKey;
.source "JwtHmacKey.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/crypto/tink/jwt/JwtHmacKey$Builder;
    }
.end annotation


# instance fields
.field private final idRequirement:Ljava/util/Optional;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Optional<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final key:Lcom/google/crypto/tink/util/SecretBytes;

.field private final kid:Ljava/util/Optional;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Optional<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final parameters:Lcom/google/crypto/tink/jwt/JwtHmacParameters;


# direct methods
.method private constructor <init>(Lcom/google/crypto/tink/jwt/JwtHmacParameters;Lcom/google/crypto/tink/util/SecretBytes;Ljava/util/Optional;Ljava/util/Optional;)V
    .locals 0
    .param p1, "parameters"    # Lcom/google/crypto/tink/jwt/JwtHmacParameters;
    .param p2, "key"    # Lcom/google/crypto/tink/util/SecretBytes;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "parameters",
            "key",
            "idRequirement",
            "kid"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/crypto/tink/jwt/JwtHmacParameters;",
            "Lcom/google/crypto/tink/util/SecretBytes;",
            "Ljava/util/Optional<",
            "Ljava/lang/Integer;",
            ">;",
            "Ljava/util/Optional<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 136
    .local p3, "idRequirement":Ljava/util/Optional;, "Ljava/util/Optional<Ljava/lang/Integer;>;"
    .local p4, "kid":Ljava/util/Optional;, "Ljava/util/Optional<Ljava/lang/String;>;"
    invoke-direct {p0}, Lcom/google/crypto/tink/jwt/JwtMacKey;-><init>()V

    .line 137
    iput-object p1, p0, Lcom/google/crypto/tink/jwt/JwtHmacKey;->parameters:Lcom/google/crypto/tink/jwt/JwtHmacParameters;

    .line 138
    iput-object p2, p0, Lcom/google/crypto/tink/jwt/JwtHmacKey;->key:Lcom/google/crypto/tink/util/SecretBytes;

    .line 139
    iput-object p3, p0, Lcom/google/crypto/tink/jwt/JwtHmacKey;->idRequirement:Ljava/util/Optional;

    .line 140
    iput-object p4, p0, Lcom/google/crypto/tink/jwt/JwtHmacKey;->kid:Ljava/util/Optional;

    .line 141
    return-void
.end method

.method synthetic constructor <init>(Lcom/google/crypto/tink/jwt/JwtHmacParameters;Lcom/google/crypto/tink/util/SecretBytes;Ljava/util/Optional;Ljava/util/Optional;Lcom/google/crypto/tink/jwt/JwtHmacKey$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/google/crypto/tink/jwt/JwtHmacParameters;
    .param p2, "x1"    # Lcom/google/crypto/tink/util/SecretBytes;
    .param p3, "x2"    # Ljava/util/Optional;
    .param p4, "x3"    # Ljava/util/Optional;
    .param p5, "x4"    # Lcom/google/crypto/tink/jwt/JwtHmacKey$1;

    .line 31
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/google/crypto/tink/jwt/JwtHmacKey;-><init>(Lcom/google/crypto/tink/jwt/JwtHmacParameters;Lcom/google/crypto/tink/util/SecretBytes;Ljava/util/Optional;Ljava/util/Optional;)V

    return-void
.end method

.method public static builder()Lcom/google/crypto/tink/jwt/JwtHmacKey$Builder;
    .locals 2

    .line 129
    new-instance v0, Lcom/google/crypto/tink/jwt/JwtHmacKey$Builder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/crypto/tink/jwt/JwtHmacKey$Builder;-><init>(Lcom/google/crypto/tink/jwt/JwtHmacKey$1;)V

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

    .line 179
    instance-of v0, p1, Lcom/google/crypto/tink/jwt/JwtHmacKey;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 180
    return v1

    .line 182
    :cond_0
    move-object v0, p1

    check-cast v0, Lcom/google/crypto/tink/jwt/JwtHmacKey;

    .line 183
    .local v0, "that":Lcom/google/crypto/tink/jwt/JwtHmacKey;
    iget-object v2, v0, Lcom/google/crypto/tink/jwt/JwtHmacKey;->parameters:Lcom/google/crypto/tink/jwt/JwtHmacParameters;

    iget-object v3, p0, Lcom/google/crypto/tink/jwt/JwtHmacKey;->parameters:Lcom/google/crypto/tink/jwt/JwtHmacParameters;

    invoke-virtual {v2, v3}, Lcom/google/crypto/tink/jwt/JwtHmacParameters;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v2, v0, Lcom/google/crypto/tink/jwt/JwtHmacKey;->key:Lcom/google/crypto/tink/util/SecretBytes;

    iget-object v3, p0, Lcom/google/crypto/tink/jwt/JwtHmacKey;->key:Lcom/google/crypto/tink/util/SecretBytes;

    .line 184
    invoke-virtual {v2, v3}, Lcom/google/crypto/tink/util/SecretBytes;->equalsSecretBytes(Lcom/google/crypto/tink/util/SecretBytes;)Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v2, v0, Lcom/google/crypto/tink/jwt/JwtHmacKey;->kid:Ljava/util/Optional;

    iget-object v3, p0, Lcom/google/crypto/tink/jwt/JwtHmacKey;->kid:Ljava/util/Optional;

    .line 185
    invoke-virtual {v2, v3}, Ljava/util/Optional;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v2, v0, Lcom/google/crypto/tink/jwt/JwtHmacKey;->idRequirement:Ljava/util/Optional;

    iget-object v3, p0, Lcom/google/crypto/tink/jwt/JwtHmacKey;->idRequirement:Ljava/util/Optional;

    .line 186
    invoke-virtual {v2, v3}, Ljava/util/Optional;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    nop

    .line 183
    :goto_0
    return v1
.end method

.method public getIdRequirementOrNull()Ljava/lang/Integer;
    .locals 2
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation

    .line 169
    iget-object v0, p0, Lcom/google/crypto/tink/jwt/JwtHmacKey;->idRequirement:Ljava/util/Optional;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    return-object v0
.end method

.method public getKeyBytes()Lcom/google/crypto/tink/util/SecretBytes;
    .locals 1

    .line 149
    iget-object v0, p0, Lcom/google/crypto/tink/jwt/JwtHmacKey;->key:Lcom/google/crypto/tink/util/SecretBytes;

    return-object v0
.end method

.method public getKid()Ljava/util/Optional;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Optional<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 163
    iget-object v0, p0, Lcom/google/crypto/tink/jwt/JwtHmacKey;->kid:Ljava/util/Optional;

    return-object v0
.end method

.method public bridge synthetic getParameters()Lcom/google/crypto/tink/Parameters;
    .locals 1

    .line 31
    invoke-virtual {p0}, Lcom/google/crypto/tink/jwt/JwtHmacKey;->getParameters()Lcom/google/crypto/tink/jwt/JwtHmacParameters;

    move-result-object v0

    return-object v0
.end method

.method public getParameters()Lcom/google/crypto/tink/jwt/JwtHmacParameters;
    .locals 1

    .line 174
    iget-object v0, p0, Lcom/google/crypto/tink/jwt/JwtHmacKey;->parameters:Lcom/google/crypto/tink/jwt/JwtHmacParameters;

    return-object v0
.end method

.method public bridge synthetic getParameters()Lcom/google/crypto/tink/jwt/JwtMacParameters;
    .locals 1

    .line 31
    invoke-virtual {p0}, Lcom/google/crypto/tink/jwt/JwtHmacKey;->getParameters()Lcom/google/crypto/tink/jwt/JwtHmacParameters;

    move-result-object v0

    return-object v0
.end method
