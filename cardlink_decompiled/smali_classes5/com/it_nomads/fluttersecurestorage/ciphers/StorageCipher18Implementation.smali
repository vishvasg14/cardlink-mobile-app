.class public Lcom/it_nomads/fluttersecurestorage/ciphers/StorageCipher18Implementation;
.super Ljava/lang/Object;
.source "StorageCipher18Implementation.java"

# interfaces
.implements Lcom/it_nomads/fluttersecurestorage/ciphers/StorageCipher;


# static fields
.field private static final KEY_ALGORITHM:Ljava/lang/String; = "AES"

.field private static final SHARED_PREFERENCES_NAME:Ljava/lang/String; = "FlutterSecureKeyStorage"

.field private static final keySize:I = 0x10


# instance fields
.field private final cipher:Ljavax/crypto/Cipher;

.field private secretKey:Ljava/security/Key;

.field private final secureRandom:Ljava/security/SecureRandom;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/it_nomads/fluttersecurestorage/ciphers/KeyCipher;)V
    .locals 9
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "rsaCipher"    # Lcom/it_nomads/fluttersecurestorage/ciphers/KeyCipher;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    new-instance v0, Ljava/security/SecureRandom;

    invoke-direct {v0}, Ljava/security/SecureRandom;-><init>()V

    iput-object v0, p0, Lcom/it_nomads/fluttersecurestorage/ciphers/StorageCipher18Implementation;->secureRandom:Ljava/security/SecureRandom;

    .line 26
    invoke-virtual {p0}, Lcom/it_nomads/fluttersecurestorage/ciphers/StorageCipher18Implementation;->getAESPreferencesKey()Ljava/lang/String;

    move-result-object v0

    .line 28
    .local v0, "aesPreferencesKey":Ljava/lang/String;
    const-string v1, "FlutterSecureKeyStorage"

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 29
    .local v1, "preferences":Landroid/content/SharedPreferences;
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    .line 31
    .local v3, "editor":Landroid/content/SharedPreferences$Editor;
    const/4 v4, 0x0

    invoke-interface {v1, v0, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 33
    .local v4, "aesKey":Ljava/lang/String;
    invoke-virtual {p0}, Lcom/it_nomads/fluttersecurestorage/ciphers/StorageCipher18Implementation;->getCipher()Ljavax/crypto/Cipher;

    move-result-object v5

    iput-object v5, p0, Lcom/it_nomads/fluttersecurestorage/ciphers/StorageCipher18Implementation;->cipher:Ljavax/crypto/Cipher;

    .line 35
    const-string v5, "AES"

    if-eqz v4, :cond_0

    .line 38
    :try_start_0
    invoke-static {v4, v2}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v6

    .line 39
    .local v6, "encrypted":[B
    invoke-interface {p2, v6, v5}, Lcom/it_nomads/fluttersecurestorage/ciphers/KeyCipher;->unwrap([BLjava/lang/String;)Ljava/security/Key;

    move-result-object v7

    iput-object v7, p0, Lcom/it_nomads/fluttersecurestorage/ciphers/StorageCipher18Implementation;->secretKey:Ljava/security/Key;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 40
    return-void

    .line 41
    .end local v6    # "encrypted":[B
    :catch_0
    move-exception v6

    .line 42
    .local v6, "e":Ljava/lang/Exception;
    const-string v7, "StorageCipher18Impl"

    const-string v8, "unwrap key failed"

    invoke-static {v7, v8, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 46
    .end local v6    # "e":Ljava/lang/Exception;
    :cond_0
    const/16 v6, 0x10

    new-array v6, v6, [B

    .line 47
    .local v6, "key":[B
    iget-object v7, p0, Lcom/it_nomads/fluttersecurestorage/ciphers/StorageCipher18Implementation;->secureRandom:Ljava/security/SecureRandom;

    invoke-virtual {v7, v6}, Ljava/security/SecureRandom;->nextBytes([B)V

    .line 48
    new-instance v7, Ljavax/crypto/spec/SecretKeySpec;

    invoke-direct {v7, v6, v5}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    iput-object v7, p0, Lcom/it_nomads/fluttersecurestorage/ciphers/StorageCipher18Implementation;->secretKey:Ljava/security/Key;

    .line 50
    iget-object v5, p0, Lcom/it_nomads/fluttersecurestorage/ciphers/StorageCipher18Implementation;->secretKey:Ljava/security/Key;

    invoke-interface {p2, v5}, Lcom/it_nomads/fluttersecurestorage/ciphers/KeyCipher;->wrap(Ljava/security/Key;)[B

    move-result-object v5

    .line 51
    .local v5, "encryptedKey":[B
    invoke-static {v5, v2}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v3, v0, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 52
    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 53
    return-void
.end method


# virtual methods
.method public decrypt([B)[B
    .locals 7
    .param p1, "input"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 83
    invoke-virtual {p0}, Lcom/it_nomads/fluttersecurestorage/ciphers/StorageCipher18Implementation;->getIvSize()I

    move-result v0

    new-array v0, v0, [B

    .line 84
    .local v0, "iv":[B
    array-length v1, v0

    const/4 v2, 0x0

    invoke-static {p1, v2, v0, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 85
    invoke-virtual {p0, v0}, Lcom/it_nomads/fluttersecurestorage/ciphers/StorageCipher18Implementation;->getParameterSpec([B)Ljava/security/spec/AlgorithmParameterSpec;

    move-result-object v1

    .line 87
    .local v1, "ivParameterSpec":Ljava/security/spec/AlgorithmParameterSpec;
    array-length v3, p1

    invoke-virtual {p0}, Lcom/it_nomads/fluttersecurestorage/ciphers/StorageCipher18Implementation;->getIvSize()I

    move-result v4

    sub-int/2addr v3, v4

    .line 88
    .local v3, "payloadSize":I
    new-array v4, v3, [B

    .line 89
    .local v4, "payload":[B
    array-length v5, v0

    invoke-static {p1, v5, v4, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 91
    iget-object v2, p0, Lcom/it_nomads/fluttersecurestorage/ciphers/StorageCipher18Implementation;->cipher:Ljavax/crypto/Cipher;

    const/4 v5, 0x2

    iget-object v6, p0, Lcom/it_nomads/fluttersecurestorage/ciphers/StorageCipher18Implementation;->secretKey:Ljava/security/Key;

    invoke-virtual {v2, v5, v6, v1}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 93
    iget-object v2, p0, Lcom/it_nomads/fluttersecurestorage/ciphers/StorageCipher18Implementation;->cipher:Ljavax/crypto/Cipher;

    invoke-virtual {v2, v4}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object v2

    return-object v2
.end method

.method public encrypt([B)[B
    .locals 7
    .param p1, "input"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 65
    invoke-virtual {p0}, Lcom/it_nomads/fluttersecurestorage/ciphers/StorageCipher18Implementation;->getIvSize()I

    move-result v0

    new-array v0, v0, [B

    .line 66
    .local v0, "iv":[B
    iget-object v1, p0, Lcom/it_nomads/fluttersecurestorage/ciphers/StorageCipher18Implementation;->secureRandom:Ljava/security/SecureRandom;

    invoke-virtual {v1, v0}, Ljava/security/SecureRandom;->nextBytes([B)V

    .line 68
    invoke-virtual {p0, v0}, Lcom/it_nomads/fluttersecurestorage/ciphers/StorageCipher18Implementation;->getParameterSpec([B)Ljava/security/spec/AlgorithmParameterSpec;

    move-result-object v1

    .line 70
    .local v1, "ivParameterSpec":Ljava/security/spec/AlgorithmParameterSpec;
    iget-object v2, p0, Lcom/it_nomads/fluttersecurestorage/ciphers/StorageCipher18Implementation;->cipher:Ljavax/crypto/Cipher;

    const/4 v3, 0x1

    iget-object v4, p0, Lcom/it_nomads/fluttersecurestorage/ciphers/StorageCipher18Implementation;->secretKey:Ljava/security/Key;

    invoke-virtual {v2, v3, v4, v1}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 72
    iget-object v2, p0, Lcom/it_nomads/fluttersecurestorage/ciphers/StorageCipher18Implementation;->cipher:Ljavax/crypto/Cipher;

    invoke-virtual {v2, p1}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object v2

    .line 73
    .local v2, "payload":[B
    array-length v3, v0

    array-length v4, v2

    add-int/2addr v3, v4

    new-array v3, v3, [B

    .line 75
    .local v3, "combined":[B
    array-length v4, v0

    const/4 v5, 0x0

    invoke-static {v0, v5, v3, v5, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 76
    array-length v4, v0

    array-length v6, v2

    invoke-static {v2, v5, v3, v4, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 78
    return-object v3
.end method

.method protected getAESPreferencesKey()Ljava/lang/String;
    .locals 1

    .line 56
    const-string v0, "VGhpcyBpcyB0aGUga2V5IGZvciBhIHNlY3VyZSBzdG9yYWdlIEFFUyBLZXkK"

    return-object v0
.end method

.method protected getCipher()Ljavax/crypto/Cipher;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 60
    const-string v0, "AES/CBC/PKCS7Padding"

    invoke-static {v0}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v0

    return-object v0
.end method

.method protected getIvSize()I
    .locals 1

    .line 97
    const/16 v0, 0x10

    return v0
.end method

.method protected getParameterSpec([B)Ljava/security/spec/AlgorithmParameterSpec;
    .locals 1
    .param p1, "iv"    # [B

    .line 101
    new-instance v0, Ljavax/crypto/spec/IvParameterSpec;

    invoke-direct {v0, p1}, Ljavax/crypto/spec/IvParameterSpec;-><init>([B)V

    return-object v0
.end method
