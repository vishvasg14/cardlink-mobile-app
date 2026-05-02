.class public final Lcom/google/crypto/tink/daead/AesSivKey;
.super Lcom/google/crypto/tink/daead/DeterministicAeadKey;
.source "AesSivKey.java"


# annotations
.annotation runtime Lcom/google/errorprone/annotations/Immutable;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/crypto/tink/daead/AesSivKey$Builder;
    }
.end annotation


# instance fields
.field private final idRequirement:Ljava/lang/Integer;
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end field

.field private final keyBytes:Lcom/google/crypto/tink/util/SecretBytes;

.field private final outputPrefix:Lcom/google/crypto/tink/util/Bytes;

.field private final parameters:Lcom/google/crypto/tink/daead/AesSivParameters;


# direct methods
.method private constructor <init>(Lcom/google/crypto/tink/daead/AesSivParameters;Lcom/google/crypto/tink/util/SecretBytes;Lcom/google/crypto/tink/util/Bytes;Ljava/lang/Integer;)V
    .locals 0
    .param p1, "parameters"    # Lcom/google/crypto/tink/daead/AesSivParameters;
    .param p2, "keyBytes"    # Lcom/google/crypto/tink/util/SecretBytes;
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
            "keyBytes",
            "outputPrefix",
            "idRequirement"
        }
    .end annotation

    .line 114
    invoke-direct {p0}, Lcom/google/crypto/tink/daead/DeterministicAeadKey;-><init>()V

    .line 115
    iput-object p1, p0, Lcom/google/crypto/tink/daead/AesSivKey;->parameters:Lcom/google/crypto/tink/daead/AesSivParameters;

    .line 116
    iput-object p2, p0, Lcom/google/crypto/tink/daead/AesSivKey;->keyBytes:Lcom/google/crypto/tink/util/SecretBytes;

    .line 117
    iput-object p3, p0, Lcom/google/crypto/tink/daead/AesSivKey;->outputPrefix:Lcom/google/crypto/tink/util/Bytes;

    .line 118
    iput-object p4, p0, Lcom/google/crypto/tink/daead/AesSivKey;->idRequirement:Ljava/lang/Integer;

    .line 119
    return-void
.end method

.method synthetic constructor <init>(Lcom/google/crypto/tink/daead/AesSivParameters;Lcom/google/crypto/tink/util/SecretBytes;Lcom/google/crypto/tink/util/Bytes;Ljava/lang/Integer;Lcom/google/crypto/tink/daead/AesSivKey$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/google/crypto/tink/daead/AesSivParameters;
    .param p2, "x1"    # Lcom/google/crypto/tink/util/SecretBytes;
    .param p3, "x2"    # Lcom/google/crypto/tink/util/Bytes;
    .param p4, "x3"    # Ljava/lang/Integer;
    .param p5, "x4"    # Lcom/google/crypto/tink/daead/AesSivKey$1;

    .line 41
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/google/crypto/tink/daead/AesSivKey;-><init>(Lcom/google/crypto/tink/daead/AesSivParameters;Lcom/google/crypto/tink/util/SecretBytes;Lcom/google/crypto/tink/util/Bytes;Ljava/lang/Integer;)V

    return-void
.end method

.method public static builder()Lcom/google/crypto/tink/daead/AesSivKey$Builder;
    .locals 2

    .line 127
    new-instance v0, Lcom/google/crypto/tink/daead/AesSivKey$Builder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/crypto/tink/daead/AesSivKey$Builder;-><init>(Lcom/google/crypto/tink/daead/AesSivKey$1;)V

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

    .line 158
    instance-of v0, p1, Lcom/google/crypto/tink/daead/AesSivKey;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 159
    return v1

    .line 161
    :cond_0
    move-object v0, p1

    check-cast v0, Lcom/google/crypto/tink/daead/AesSivKey;

    .line 163
    .local v0, "that":Lcom/google/crypto/tink/daead/AesSivKey;
    iget-object v2, v0, Lcom/google/crypto/tink/daead/AesSivKey;->parameters:Lcom/google/crypto/tink/daead/AesSivParameters;

    iget-object v3, p0, Lcom/google/crypto/tink/daead/AesSivKey;->parameters:Lcom/google/crypto/tink/daead/AesSivParameters;

    invoke-virtual {v2, v3}, Lcom/google/crypto/tink/daead/AesSivParameters;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v2, v0, Lcom/google/crypto/tink/daead/AesSivKey;->keyBytes:Lcom/google/crypto/tink/util/SecretBytes;

    iget-object v3, p0, Lcom/google/crypto/tink/daead/AesSivKey;->keyBytes:Lcom/google/crypto/tink/util/SecretBytes;

    .line 164
    invoke-virtual {v2, v3}, Lcom/google/crypto/tink/util/SecretBytes;->equalsSecretBytes(Lcom/google/crypto/tink/util/SecretBytes;)Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v2, v0, Lcom/google/crypto/tink/daead/AesSivKey;->idRequirement:Ljava/lang/Integer;

    iget-object v3, p0, Lcom/google/crypto/tink/daead/AesSivKey;->idRequirement:Ljava/lang/Integer;

    .line 165
    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    nop

    .line 163
    :goto_0
    return v1
.end method

.method public getIdRequirementOrNull()Ljava/lang/Integer;
    .locals 1
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation

    .line 153
    iget-object v0, p0, Lcom/google/crypto/tink/daead/AesSivKey;->idRequirement:Ljava/lang/Integer;

    return-object v0
.end method

.method public getKeyBytes()Lcom/google/crypto/tink/util/SecretBytes;
    .locals 1

    .line 137
    iget-object v0, p0, Lcom/google/crypto/tink/daead/AesSivKey;->keyBytes:Lcom/google/crypto/tink/util/SecretBytes;

    return-object v0
.end method

.method public getOutputPrefix()Lcom/google/crypto/tink/util/Bytes;
    .locals 1

    .line 142
    iget-object v0, p0, Lcom/google/crypto/tink/daead/AesSivKey;->outputPrefix:Lcom/google/crypto/tink/util/Bytes;

    return-object v0
.end method

.method public bridge synthetic getParameters()Lcom/google/crypto/tink/Parameters;
    .locals 1

    .line 39
    invoke-virtual {p0}, Lcom/google/crypto/tink/daead/AesSivKey;->getParameters()Lcom/google/crypto/tink/daead/AesSivParameters;

    move-result-object v0

    return-object v0
.end method

.method public getParameters()Lcom/google/crypto/tink/daead/AesSivParameters;
    .locals 1

    .line 147
    iget-object v0, p0, Lcom/google/crypto/tink/daead/AesSivKey;->parameters:Lcom/google/crypto/tink/daead/AesSivParameters;

    return-object v0
.end method

.method public bridge synthetic getParameters()Lcom/google/crypto/tink/daead/DeterministicAeadParameters;
    .locals 1

    .line 39
    invoke-virtual {p0}, Lcom/google/crypto/tink/daead/AesSivKey;->getParameters()Lcom/google/crypto/tink/daead/AesSivParameters;

    move-result-object v0

    return-object v0
.end method
