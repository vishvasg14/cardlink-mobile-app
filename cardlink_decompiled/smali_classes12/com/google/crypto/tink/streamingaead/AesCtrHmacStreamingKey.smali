.class public final Lcom/google/crypto/tink/streamingaead/AesCtrHmacStreamingKey;
.super Lcom/google/crypto/tink/streamingaead/StreamingAeadKey;
.source "AesCtrHmacStreamingKey.java"


# instance fields
.field private final initialKeymaterial:Lcom/google/crypto/tink/util/SecretBytes;

.field private final parameters:Lcom/google/crypto/tink/streamingaead/AesCtrHmacStreamingParameters;


# direct methods
.method private constructor <init>(Lcom/google/crypto/tink/streamingaead/AesCtrHmacStreamingParameters;Lcom/google/crypto/tink/util/SecretBytes;)V
    .locals 0
    .param p1, "parameters"    # Lcom/google/crypto/tink/streamingaead/AesCtrHmacStreamingParameters;
    .param p2, "initialKeymaterial"    # Lcom/google/crypto/tink/util/SecretBytes;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "parameters",
            "initialKeymaterial"
        }
    .end annotation

    .line 35
    invoke-direct {p0}, Lcom/google/crypto/tink/streamingaead/StreamingAeadKey;-><init>()V

    .line 36
    iput-object p1, p0, Lcom/google/crypto/tink/streamingaead/AesCtrHmacStreamingKey;->parameters:Lcom/google/crypto/tink/streamingaead/AesCtrHmacStreamingParameters;

    .line 37
    iput-object p2, p0, Lcom/google/crypto/tink/streamingaead/AesCtrHmacStreamingKey;->initialKeymaterial:Lcom/google/crypto/tink/util/SecretBytes;

    .line 38
    return-void
.end method

.method public static create(Lcom/google/crypto/tink/streamingaead/AesCtrHmacStreamingParameters;Lcom/google/crypto/tink/util/SecretBytes;)Lcom/google/crypto/tink/streamingaead/AesCtrHmacStreamingKey;
    .locals 2
    .param p0, "parameters"    # Lcom/google/crypto/tink/streamingaead/AesCtrHmacStreamingParameters;
    .param p1, "initialKeymaterial"    # Lcom/google/crypto/tink/util/SecretBytes;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "parameters",
            "initialKeymaterial"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/GeneralSecurityException;
        }
    .end annotation

    .line 49
    invoke-virtual {p0}, Lcom/google/crypto/tink/streamingaead/AesCtrHmacStreamingParameters;->getKeySizeBytes()I

    move-result v0

    invoke-virtual {p1}, Lcom/google/crypto/tink/util/SecretBytes;->size()I

    move-result v1

    if-ne v0, v1, :cond_0

    .line 52
    new-instance v0, Lcom/google/crypto/tink/streamingaead/AesCtrHmacStreamingKey;

    invoke-direct {v0, p0, p1}, Lcom/google/crypto/tink/streamingaead/AesCtrHmacStreamingKey;-><init>(Lcom/google/crypto/tink/streamingaead/AesCtrHmacStreamingParameters;Lcom/google/crypto/tink/util/SecretBytes;)V

    return-object v0

    .line 50
    :cond_0
    new-instance v0, Ljava/security/GeneralSecurityException;

    const-string v1, "Key size mismatch"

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

    .line 71
    instance-of v0, p1, Lcom/google/crypto/tink/streamingaead/AesCtrHmacStreamingKey;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 72
    return v1

    .line 74
    :cond_0
    move-object v0, p1

    check-cast v0, Lcom/google/crypto/tink/streamingaead/AesCtrHmacStreamingKey;

    .line 75
    .local v0, "that":Lcom/google/crypto/tink/streamingaead/AesCtrHmacStreamingKey;
    iget-object v2, v0, Lcom/google/crypto/tink/streamingaead/AesCtrHmacStreamingKey;->parameters:Lcom/google/crypto/tink/streamingaead/AesCtrHmacStreamingParameters;

    iget-object v3, p0, Lcom/google/crypto/tink/streamingaead/AesCtrHmacStreamingKey;->parameters:Lcom/google/crypto/tink/streamingaead/AesCtrHmacStreamingParameters;

    invoke-virtual {v2, v3}, Lcom/google/crypto/tink/streamingaead/AesCtrHmacStreamingParameters;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v2, v0, Lcom/google/crypto/tink/streamingaead/AesCtrHmacStreamingKey;->initialKeymaterial:Lcom/google/crypto/tink/util/SecretBytes;

    iget-object v3, p0, Lcom/google/crypto/tink/streamingaead/AesCtrHmacStreamingKey;->initialKeymaterial:Lcom/google/crypto/tink/util/SecretBytes;

    .line 76
    invoke-virtual {v2, v3}, Lcom/google/crypto/tink/util/SecretBytes;->equalsSecretBytes(Lcom/google/crypto/tink/util/SecretBytes;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    nop

    .line 75
    :goto_0
    return v1
.end method

.method public getInitialKeyMaterial()Lcom/google/crypto/tink/util/SecretBytes;
    .locals 1

    .line 61
    iget-object v0, p0, Lcom/google/crypto/tink/streamingaead/AesCtrHmacStreamingKey;->initialKeymaterial:Lcom/google/crypto/tink/util/SecretBytes;

    return-object v0
.end method

.method public bridge synthetic getParameters()Lcom/google/crypto/tink/Parameters;
    .locals 1

    .line 30
    invoke-virtual {p0}, Lcom/google/crypto/tink/streamingaead/AesCtrHmacStreamingKey;->getParameters()Lcom/google/crypto/tink/streamingaead/AesCtrHmacStreamingParameters;

    move-result-object v0

    return-object v0
.end method

.method public getParameters()Lcom/google/crypto/tink/streamingaead/AesCtrHmacStreamingParameters;
    .locals 1

    .line 66
    iget-object v0, p0, Lcom/google/crypto/tink/streamingaead/AesCtrHmacStreamingKey;->parameters:Lcom/google/crypto/tink/streamingaead/AesCtrHmacStreamingParameters;

    return-object v0
.end method

.method public bridge synthetic getParameters()Lcom/google/crypto/tink/streamingaead/StreamingAeadParameters;
    .locals 1

    .line 30
    invoke-virtual {p0}, Lcom/google/crypto/tink/streamingaead/AesCtrHmacStreamingKey;->getParameters()Lcom/google/crypto/tink/streamingaead/AesCtrHmacStreamingParameters;

    move-result-object v0

    return-object v0
.end method
