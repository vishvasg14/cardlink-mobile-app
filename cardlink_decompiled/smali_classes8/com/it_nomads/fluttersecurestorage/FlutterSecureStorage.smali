.class public Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;
.super Ljava/lang/Object;
.source "FlutterSecureStorage.java"


# instance fields
.field protected ELEMENT_PREFERENCES_KEY_PREFIX:Ljava/lang/String;

.field private SHARED_PREFERENCES_NAME:Ljava/lang/String;

.field private final TAG:Ljava/lang/String;

.field private final applicationContext:Landroid/content/Context;

.field private final charset:Ljava/nio/charset/Charset;

.field private failedToUseEncryptedSharedPreferences:Ljava/lang/Boolean;

.field protected options:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private preferences:Landroid/content/SharedPreferences;

.field private storageCipher:Lcom/it_nomads/fluttersecurestorage/ciphers/StorageCipher;

.field private storageCipherFactory:Lcom/it_nomads/fluttersecurestorage/ciphers/StorageCipherFactory;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/util/Map;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 38
    .local p2, "options":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    const-string v0, "SecureStorageAndroid"

    iput-object v0, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->TAG:Ljava/lang/String;

    .line 30
    const-string v0, "VGhpcyBpcyB0aGUgcHJlZml4IGZvciBhIHNlY3VyZSBzdG9yYWdlCg"

    iput-object v0, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->ELEMENT_PREFERENCES_KEY_PREFIX:Ljava/lang/String;

    .line 32
    const-string v0, "FlutterSecureStorage"

    iput-object v0, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->SHARED_PREFERENCES_NAME:Ljava/lang/String;

    .line 36
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->failedToUseEncryptedSharedPreferences:Ljava/lang/Boolean;

    .line 39
    iput-object p2, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->options:Ljava/util/Map;

    .line 40
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->applicationContext:Landroid/content/Context;

    .line 42
    nop

    .line 43
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    iput-object v0, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->charset:Ljava/nio/charset/Charset;

    .line 48
    return-void
.end method

.method private checkAndMigrateToEncrypted(Landroid/content/SharedPreferences;Landroid/content/SharedPreferences;)V
    .locals 6
    .param p1, "source"    # Landroid/content/SharedPreferences;
    .param p2, "target"    # Landroid/content/SharedPreferences;

    .line 221
    :try_start_0
    invoke-interface {p1}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 222
    .local v1, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;*>;"
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    .line 223
    .local v2, "v":Ljava/lang/Object;
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 224
    .local v3, "key":Ljava/lang/String;
    instance-of v4, v2, Ljava/lang/String;

    if-eqz v4, :cond_0

    iget-object v4, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->ELEMENT_PREFERENCES_KEY_PREFIX:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 225
    move-object v4, v2

    check-cast v4, Ljava/lang/String;

    invoke-direct {p0, v4}, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->decodeRawValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 226
    .local v4, "decodedValue":Ljava/lang/String;
    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    invoke-interface {v5, v3, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    invoke-interface {v5}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 227
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    invoke-interface {v5, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    invoke-interface {v5}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 229
    .end local v1    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;*>;"
    .end local v2    # "v":Ljava/lang/Object;
    .end local v3    # "key":Ljava/lang/String;
    .end local v4    # "decodedValue":Ljava/lang/String;
    :cond_0
    goto :goto_0

    .line 230
    :cond_1
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 231
    .local v0, "sourceEditor":Landroid/content/SharedPreferences$Editor;
    iget-object v1, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->storageCipherFactory:Lcom/it_nomads/fluttersecurestorage/ciphers/StorageCipherFactory;

    invoke-virtual {v1, v0}, Lcom/it_nomads/fluttersecurestorage/ciphers/StorageCipherFactory;->removeCurrentAlgorithms(Landroid/content/SharedPreferences$Editor;)V

    .line 232
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 235
    .end local v0    # "sourceEditor":Landroid/content/SharedPreferences$Editor;
    goto :goto_1

    .line 233
    :catch_0
    move-exception v0

    .line 234
    .local v0, "e":Ljava/lang/Exception;
    const-string v1, "SecureStorageAndroid"

    const-string v2, "Data migration failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 236
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_1
    return-void
.end method

.method private decodeRawValue(Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    .param p1, "value"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 258
    if-nez p1, :cond_0

    .line 259
    const/4 v0, 0x0

    return-object v0

    .line 261
    :cond_0
    const/4 v0, 0x0

    invoke-static {p1, v0}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v0

    .line 262
    .local v0, "data":[B
    iget-object v1, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->storageCipher:Lcom/it_nomads/fluttersecurestorage/ciphers/StorageCipher;

    invoke-interface {v1, v0}, Lcom/it_nomads/fluttersecurestorage/ciphers/StorageCipher;->decrypt([B)[B

    move-result-object v1

    .line 264
    .local v1, "result":[B
    new-instance v2, Ljava/lang/String;

    iget-object v3, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->charset:Ljava/nio/charset/Charset;

    invoke-direct {v2, v1, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    return-object v2
.end method

.method private ensureInitialized()V
    .locals 4

    .line 154
    invoke-virtual {p0}, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->ensureOptions()V

    .line 156
    iget-object v0, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->applicationContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->SHARED_PREFERENCES_NAME:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 160
    .local v0, "nonEncryptedPreferences":Landroid/content/SharedPreferences;
    iget-object v1, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->storageCipher:Lcom/it_nomads/fluttersecurestorage/ciphers/StorageCipher;

    const-string v2, "SecureStorageAndroid"

    if-nez v1, :cond_0

    .line 162
    :try_start_0
    invoke-direct {p0, v0}, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->initStorageCipher(Landroid/content/SharedPreferences;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 166
    goto :goto_0

    .line 164
    :catch_0
    move-exception v1

    .line 165
    .local v1, "e":Ljava/lang/Exception;
    const-string v3, "StorageCipher initialization failed"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 168
    .end local v1    # "e":Ljava/lang/Exception;
    :cond_0
    :goto_0
    invoke-direct {p0}, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->getUseEncryptedSharedPreferences()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 170
    :try_start_1
    iget-object v1, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->applicationContext:Landroid/content/Context;

    invoke-direct {p0, v1}, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->initializeEncryptedSharedPreferencesManager(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    iput-object v1, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->preferences:Landroid/content/SharedPreferences;

    .line 171
    iget-object v1, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->preferences:Landroid/content/SharedPreferences;

    invoke-direct {p0, v0, v1}, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->checkAndMigrateToEncrypted(Landroid/content/SharedPreferences;Landroid/content/SharedPreferences;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    .line 172
    :catch_1
    move-exception v1

    .line 173
    .restart local v1    # "e":Ljava/lang/Exception;
    const-string v3, "EncryptedSharedPreferences initialization failed"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 174
    iput-object v0, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->preferences:Landroid/content/SharedPreferences;

    .line 175
    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    iput-object v2, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->failedToUseEncryptedSharedPreferences:Ljava/lang/Boolean;

    .line 176
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_1
    goto :goto_2

    .line 178
    :cond_1
    iput-object v0, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->preferences:Landroid/content/SharedPreferences;

    .line 180
    :goto_2
    return-void
.end method

.method private getUseEncryptedSharedPreferences()Z
    .locals 3

    .line 57
    iget-object v0, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->failedToUseEncryptedSharedPreferences:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 58
    return v1

    .line 60
    :cond_0
    iget-object v0, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->options:Ljava/util/Map;

    const-string v2, "encryptedSharedPreferences"

    invoke-interface {v0, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->options:Ljava/util/Map;

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const-string v2, "true"

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1
.end method

.method private initStorageCipher(Landroid/content/SharedPreferences;)V
    .locals 2
    .param p1, "source"    # Landroid/content/SharedPreferences;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 183
    new-instance v0, Lcom/it_nomads/fluttersecurestorage/ciphers/StorageCipherFactory;

    iget-object v1, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->options:Ljava/util/Map;

    invoke-direct {v0, p1, v1}, Lcom/it_nomads/fluttersecurestorage/ciphers/StorageCipherFactory;-><init>(Landroid/content/SharedPreferences;Ljava/util/Map;)V

    iput-object v0, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->storageCipherFactory:Lcom/it_nomads/fluttersecurestorage/ciphers/StorageCipherFactory;

    .line 184
    invoke-direct {p0}, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->getUseEncryptedSharedPreferences()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 185
    iget-object v0, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->storageCipherFactory:Lcom/it_nomads/fluttersecurestorage/ciphers/StorageCipherFactory;

    iget-object v1, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->applicationContext:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/it_nomads/fluttersecurestorage/ciphers/StorageCipherFactory;->getSavedStorageCipher(Landroid/content/Context;)Lcom/it_nomads/fluttersecurestorage/ciphers/StorageCipher;

    move-result-object v0

    iput-object v0, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->storageCipher:Lcom/it_nomads/fluttersecurestorage/ciphers/StorageCipher;

    goto :goto_0

    .line 186
    :cond_0
    iget-object v0, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->storageCipherFactory:Lcom/it_nomads/fluttersecurestorage/ciphers/StorageCipherFactory;

    invoke-virtual {v0}, Lcom/it_nomads/fluttersecurestorage/ciphers/StorageCipherFactory;->requiresReEncryption()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 187
    iget-object v0, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->storageCipherFactory:Lcom/it_nomads/fluttersecurestorage/ciphers/StorageCipherFactory;

    invoke-direct {p0, v0, p1}, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->reEncryptPreferences(Lcom/it_nomads/fluttersecurestorage/ciphers/StorageCipherFactory;Landroid/content/SharedPreferences;)V

    goto :goto_0

    .line 189
    :cond_1
    iget-object v0, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->storageCipherFactory:Lcom/it_nomads/fluttersecurestorage/ciphers/StorageCipherFactory;

    iget-object v1, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->applicationContext:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/it_nomads/fluttersecurestorage/ciphers/StorageCipherFactory;->getCurrentStorageCipher(Landroid/content/Context;)Lcom/it_nomads/fluttersecurestorage/ciphers/StorageCipher;

    move-result-object v0

    iput-object v0, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->storageCipher:Lcom/it_nomads/fluttersecurestorage/ciphers/StorageCipher;

    .line 191
    :goto_0
    return-void
.end method

.method private initializeEncryptedSharedPreferencesManager(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 6
    .param p1, "context"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/GeneralSecurityException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 240
    new-instance v0, Landroidx/security/crypto/MasterKey$Builder;

    invoke-direct {v0, p1}, Landroidx/security/crypto/MasterKey$Builder;-><init>(Landroid/content/Context;)V

    new-instance v1, Landroid/security/keystore/KeyGenParameterSpec$Builder;

    const-string v2, "_androidx_security_master_key_"

    const/4 v3, 0x3

    invoke-direct {v1, v2, v3}, Landroid/security/keystore/KeyGenParameterSpec$Builder;-><init>(Ljava/lang/String;I)V

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/String;

    const-string v4, "NoPadding"

    const/4 v5, 0x0

    aput-object v4, v3, v5

    .line 244
    invoke-virtual {v1, v3}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->setEncryptionPaddings([Ljava/lang/String;)Landroid/security/keystore/KeyGenParameterSpec$Builder;

    move-result-object v1

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "GCM"

    aput-object v3, v2, v5

    .line 245
    invoke-virtual {v1, v2}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->setBlockModes([Ljava/lang/String;)Landroid/security/keystore/KeyGenParameterSpec$Builder;

    move-result-object v1

    .line 246
    const/16 v2, 0x100

    invoke-virtual {v1, v2}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->setKeySize(I)Landroid/security/keystore/KeyGenParameterSpec$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->build()Landroid/security/keystore/KeyGenParameterSpec;

    move-result-object v1

    .line 241
    invoke-virtual {v0, v1}, Landroidx/security/crypto/MasterKey$Builder;->setKeyGenParameterSpec(Landroid/security/keystore/KeyGenParameterSpec;)Landroidx/security/crypto/MasterKey$Builder;

    move-result-object v0

    .line 247
    invoke-virtual {v0}, Landroidx/security/crypto/MasterKey$Builder;->build()Landroidx/security/crypto/MasterKey;

    move-result-object v0

    .line 248
    .local v0, "key":Landroidx/security/crypto/MasterKey;
    iget-object v1, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->SHARED_PREFERENCES_NAME:Ljava/lang/String;

    sget-object v2, Landroidx/security/crypto/EncryptedSharedPreferences$PrefKeyEncryptionScheme;->AES256_SIV:Landroidx/security/crypto/EncryptedSharedPreferences$PrefKeyEncryptionScheme;

    sget-object v3, Landroidx/security/crypto/EncryptedSharedPreferences$PrefValueEncryptionScheme;->AES256_GCM:Landroidx/security/crypto/EncryptedSharedPreferences$PrefValueEncryptionScheme;

    invoke-static {p1, v1, v0, v2, v3}, Landroidx/security/crypto/EncryptedSharedPreferences;->create(Landroid/content/Context;Ljava/lang/String;Landroidx/security/crypto/MasterKey;Landroidx/security/crypto/EncryptedSharedPreferences$PrefKeyEncryptionScheme;Landroidx/security/crypto/EncryptedSharedPreferences$PrefValueEncryptionScheme;)Landroid/content/SharedPreferences;

    move-result-object v1

    return-object v1
.end method

.method private reEncryptPreferences(Lcom/it_nomads/fluttersecurestorage/ciphers/StorageCipherFactory;Landroid/content/SharedPreferences;)V
    .locals 7
    .param p1, "storageCipherFactory"    # Lcom/it_nomads/fluttersecurestorage/ciphers/StorageCipherFactory;
    .param p2, "source"    # Landroid/content/SharedPreferences;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 195
    :try_start_0
    iget-object v0, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->applicationContext:Landroid/content/Context;

    invoke-virtual {p1, v0}, Lcom/it_nomads/fluttersecurestorage/ciphers/StorageCipherFactory;->getSavedStorageCipher(Landroid/content/Context;)Lcom/it_nomads/fluttersecurestorage/ciphers/StorageCipher;

    move-result-object v0

    iput-object v0, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->storageCipher:Lcom/it_nomads/fluttersecurestorage/ciphers/StorageCipher;

    .line 196
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 197
    .local v0, "cache":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-interface {p2}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 198
    .local v2, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;*>;"
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    .line 199
    .local v3, "v":Ljava/lang/Object;
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 200
    .local v4, "key":Ljava/lang/String;
    instance-of v5, v3, Ljava/lang/String;

    if-eqz v5, :cond_0

    iget-object v5, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->ELEMENT_PREFERENCES_KEY_PREFIX:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 201
    move-object v5, v3

    check-cast v5, Ljava/lang/String;

    invoke-direct {p0, v5}, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->decodeRawValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 202
    .local v5, "decodedValue":Ljava/lang/String;
    invoke-interface {v0, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 204
    .end local v2    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;*>;"
    .end local v3    # "v":Ljava/lang/Object;
    .end local v4    # "key":Ljava/lang/String;
    .end local v5    # "decodedValue":Ljava/lang/String;
    :cond_0
    goto :goto_0

    .line 205
    :cond_1
    iget-object v1, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->applicationContext:Landroid/content/Context;

    invoke-virtual {p1, v1}, Lcom/it_nomads/fluttersecurestorage/ciphers/StorageCipherFactory;->getCurrentStorageCipher(Landroid/content/Context;)Lcom/it_nomads/fluttersecurestorage/ciphers/StorageCipher;

    move-result-object v1

    iput-object v1, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->storageCipher:Lcom/it_nomads/fluttersecurestorage/ciphers/StorageCipher;

    .line 206
    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 207
    .local v1, "editor":Landroid/content/SharedPreferences$Editor;
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 208
    .local v3, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    iget-object v4, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->storageCipher:Lcom/it_nomads/fluttersecurestorage/ciphers/StorageCipher;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    iget-object v6, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->charset:Ljava/nio/charset/Charset;

    invoke-virtual {v5, v6}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v5

    invoke-interface {v4, v5}, Lcom/it_nomads/fluttersecurestorage/ciphers/StorageCipher;->encrypt([B)[B

    move-result-object v4

    .line 209
    .local v4, "result":[B
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    const/4 v6, 0x0

    invoke-static {v4, v6}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v1, v5, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 210
    nop

    .end local v3    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v4    # "result":[B
    goto :goto_1

    .line 211
    :cond_2
    invoke-virtual {p1, v1}, Lcom/it_nomads/fluttersecurestorage/ciphers/StorageCipherFactory;->storeCurrentAlgorithms(Landroid/content/SharedPreferences$Editor;)V

    .line 212
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 216
    .end local v0    # "cache":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v1    # "editor":Landroid/content/SharedPreferences$Editor;
    goto :goto_2

    .line 213
    :catch_0
    move-exception v0

    .line 214
    .local v0, "e":Ljava/lang/Exception;
    const-string v1, "SecureStorageAndroid"

    const-string v2, "re-encryption failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 215
    iget-object v1, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->applicationContext:Landroid/content/Context;

    invoke-virtual {p1, v1}, Lcom/it_nomads/fluttersecurestorage/ciphers/StorageCipherFactory;->getSavedStorageCipher(Landroid/content/Context;)Lcom/it_nomads/fluttersecurestorage/ciphers/StorageCipher;

    move-result-object v1

    iput-object v1, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->storageCipher:Lcom/it_nomads/fluttersecurestorage/ciphers/StorageCipher;

    .line 217
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_2
    return-void
.end method


# virtual methods
.method public addPrefixToKey(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p1, "key"    # Ljava/lang/String;

    .line 69
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->ELEMENT_PREFERENCES_KEY_PREFIX:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public containsKey(Ljava/lang/String;)Z
    .locals 1
    .param p1, "key"    # Ljava/lang/String;

    .line 64
    invoke-direct {p0}, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->ensureInitialized()V

    .line 65
    iget-object v0, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->preferences:Landroid/content/SharedPreferences;

    invoke-interface {v0, p1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public delete(Ljava/lang/String;)V
    .locals 1
    .param p1, "key"    # Ljava/lang/String;

    .line 121
    invoke-direct {p0}, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->ensureInitialized()V

    .line 123
    iget-object v0, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->preferences:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 124
    .local v0, "editor":Landroid/content/SharedPreferences$Editor;
    invoke-interface {v0, p1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 125
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 126
    return-void
.end method

.method public deleteAll()V
    .locals 2

    .line 129
    invoke-direct {p0}, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->ensureInitialized()V

    .line 131
    iget-object v0, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->preferences:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 132
    .local v0, "editor":Landroid/content/SharedPreferences$Editor;
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    .line 133
    invoke-direct {p0}, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->getUseEncryptedSharedPreferences()Z

    move-result v1

    if-nez v1, :cond_0

    .line 134
    iget-object v1, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->storageCipherFactory:Lcom/it_nomads/fluttersecurestorage/ciphers/StorageCipherFactory;

    invoke-virtual {v1, v0}, Lcom/it_nomads/fluttersecurestorage/ciphers/StorageCipherFactory;->storeCurrentAlgorithms(Landroid/content/SharedPreferences$Editor;)V

    .line 136
    :cond_0
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 137
    return-void
.end method

.method protected ensureOptions()V
    .locals 2

    .line 140
    iget-object v0, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->options:Ljava/util/Map;

    const-string v1, "sharedPreferencesName"

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->options:Ljava/util/Map;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 141
    iget-object v0, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->options:Ljava/util/Map;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->SHARED_PREFERENCES_NAME:Ljava/lang/String;

    .line 144
    :cond_0
    iget-object v0, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->options:Ljava/util/Map;

    const-string v1, "preferencesKeyPrefix"

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->options:Ljava/util/Map;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 145
    iget-object v0, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->options:Ljava/util/Map;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->ELEMENT_PREFERENCES_KEY_PREFIX:Ljava/lang/String;

    .line 147
    :cond_1
    return-void
.end method

.method getResetOnError()Z
    .locals 2

    .line 52
    iget-object v0, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->options:Ljava/util/Map;

    const-string v1, "resetOnError"

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->options:Ljava/util/Map;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "true"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public read(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p1, "key"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 73
    invoke-direct {p0}, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->ensureInitialized()V

    .line 75
    iget-object v0, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->preferences:Landroid/content/SharedPreferences;

    const/4 v1, 0x0

    invoke-interface {v0, p1, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 76
    .local v0, "rawValue":Ljava/lang/String;
    invoke-direct {p0}, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->getUseEncryptedSharedPreferences()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 77
    return-object v0

    .line 79
    :cond_0
    invoke-direct {p0, v0}, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->decodeRawValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public readAll()Ljava/util/Map;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 84
    invoke-direct {p0}, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->ensureInitialized()V

    .line 86
    iget-object v0, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->preferences:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v0

    .line 88
    .local v0, "raw":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 89
    .local v1, "all":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 90
    .local v3, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 91
    .local v4, "keyWithPrefix":Ljava/lang/String;
    iget-object v5, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->ELEMENT_PREFERENCES_KEY_PREFIX:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 92
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v7, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->ELEMENT_PREFERENCES_KEY_PREFIX:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const/16 v7, 0x5f

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v7, ""

    invoke-virtual {v5, v6, v7}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 93
    .local v5, "key":Ljava/lang/String;
    invoke-direct {p0}, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->getUseEncryptedSharedPreferences()Z

    move-result v6

    if-eqz v6, :cond_0

    .line 94
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-interface {v1, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 96
    :cond_0
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 97
    .local v6, "rawValue":Ljava/lang/String;
    invoke-direct {p0, v6}, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->decodeRawValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 99
    .local v7, "value":Ljava/lang/String;
    invoke-interface {v1, v5, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 102
    .end local v3    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v4    # "keyWithPrefix":Ljava/lang/String;
    .end local v5    # "key":Ljava/lang/String;
    .end local v6    # "rawValue":Ljava/lang/String;
    .end local v7    # "value":Ljava/lang/String;
    :cond_1
    :goto_1
    goto :goto_0

    .line 103
    :cond_2
    return-object v1
.end method

.method public write(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 107
    invoke-direct {p0}, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->ensureInitialized()V

    .line 109
    iget-object v0, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->preferences:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 111
    .local v0, "editor":Landroid/content/SharedPreferences$Editor;
    invoke-direct {p0}, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->getUseEncryptedSharedPreferences()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 112
    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_0

    .line 114
    :cond_0
    iget-object v1, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->storageCipher:Lcom/it_nomads/fluttersecurestorage/ciphers/StorageCipher;

    iget-object v2, p0, Lcom/it_nomads/fluttersecurestorage/FlutterSecureStorage;->charset:Ljava/nio/charset/Charset;

    invoke-virtual {p2, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v2

    invoke-interface {v1, v2}, Lcom/it_nomads/fluttersecurestorage/ciphers/StorageCipher;->encrypt([B)[B

    move-result-object v1

    .line 115
    .local v1, "result":[B
    const/4 v2, 0x0

    invoke-static {v1, v2}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, p1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 117
    .end local v1    # "result":[B
    :goto_0
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 118
    return-void
.end method
