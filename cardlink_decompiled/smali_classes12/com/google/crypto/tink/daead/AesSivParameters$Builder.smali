.class public final Lcom/google/crypto/tink/daead/AesSivParameters$Builder;
.super Ljava/lang/Object;
.source "AesSivParameters.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/crypto/tink/daead/AesSivParameters;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private keySizeBytes:Ljava/lang/Integer;
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end field

.field private variant:Lcom/google/crypto/tink/daead/AesSivParameters$Variant;


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/google/crypto/tink/daead/AesSivParameters$Builder;->keySizeBytes:Ljava/lang/Integer;

    .line 50
    sget-object v0, Lcom/google/crypto/tink/daead/AesSivParameters$Variant;->NO_PREFIX:Lcom/google/crypto/tink/daead/AesSivParameters$Variant;

    iput-object v0, p0, Lcom/google/crypto/tink/daead/AesSivParameters$Builder;->variant:Lcom/google/crypto/tink/daead/AesSivParameters$Variant;

    .line 52
    return-void
.end method

.method synthetic constructor <init>(Lcom/google/crypto/tink/daead/AesSivParameters$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/google/crypto/tink/daead/AesSivParameters$1;

    .line 48
    invoke-direct {p0}, Lcom/google/crypto/tink/daead/AesSivParameters$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public build()Lcom/google/crypto/tink/daead/AesSivParameters;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/GeneralSecurityException;
        }
    .end annotation

    .line 74
    iget-object v0, p0, Lcom/google/crypto/tink/daead/AesSivParameters$Builder;->keySizeBytes:Ljava/lang/Integer;

    if-eqz v0, :cond_1

    .line 77
    iget-object v0, p0, Lcom/google/crypto/tink/daead/AesSivParameters$Builder;->variant:Lcom/google/crypto/tink/daead/AesSivParameters$Variant;

    if-eqz v0, :cond_0

    .line 80
    new-instance v0, Lcom/google/crypto/tink/daead/AesSivParameters;

    iget-object v1, p0, Lcom/google/crypto/tink/daead/AesSivParameters$Builder;->keySizeBytes:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iget-object v2, p0, Lcom/google/crypto/tink/daead/AesSivParameters$Builder;->variant:Lcom/google/crypto/tink/daead/AesSivParameters$Variant;

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2, v3}, Lcom/google/crypto/tink/daead/AesSivParameters;-><init>(ILcom/google/crypto/tink/daead/AesSivParameters$Variant;Lcom/google/crypto/tink/daead/AesSivParameters$1;)V

    return-object v0

    .line 78
    :cond_0
    new-instance v0, Ljava/security/GeneralSecurityException;

    const-string v1, "Variant is not set"

    invoke-direct {v0, v1}, Ljava/security/GeneralSecurityException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 75
    :cond_1
    new-instance v0, Ljava/security/GeneralSecurityException;

    const-string v1, "Key size is not set"

    invoke-direct {v0, v1}, Ljava/security/GeneralSecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setKeySizeBytes(I)Lcom/google/crypto/tink/daead/AesSivParameters$Builder;
    .locals 3
    .param p1, "keySizeBytes"    # I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "keySizeBytes"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/GeneralSecurityException;
        }
    .end annotation

    .line 57
    const/16 v0, 0x20

    if-eq p1, v0, :cond_1

    const/16 v0, 0x30

    if-eq p1, v0, :cond_1

    const/16 v0, 0x40

    if-ne p1, v0, :cond_0

    goto :goto_0

    .line 58
    :cond_0
    new-instance v0, Ljava/security/InvalidAlgorithmParameterException;

    .line 61
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    .line 59
    const-string v2, "Invalid key size %d; only 32-byte, 48-byte and 64-byte AES-SIV keys are supported"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/security/InvalidAlgorithmParameterException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 63
    :cond_1
    :goto_0
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lcom/google/crypto/tink/daead/AesSivParameters$Builder;->keySizeBytes:Ljava/lang/Integer;

    .line 64
    return-object p0
.end method

.method public setVariant(Lcom/google/crypto/tink/daead/AesSivParameters$Variant;)Lcom/google/crypto/tink/daead/AesSivParameters$Builder;
    .locals 0
    .param p1, "variant"    # Lcom/google/crypto/tink/daead/AesSivParameters$Variant;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "variant"
        }
    .end annotation

    .line 69
    iput-object p1, p0, Lcom/google/crypto/tink/daead/AesSivParameters$Builder;->variant:Lcom/google/crypto/tink/daead/AesSivParameters$Variant;

    .line 70
    return-object p0
.end method
