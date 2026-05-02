.class public final Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;
.super Ljava/lang/Object;
.source "CameraXLibrary.g.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager$Companion;,
        Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager$IdentityWeakReference;,
        Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager$PigeonFinalizationListener;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nCameraXLibrary.g.kt\nKotlin\n*S Kotlin\n*F\n+ 1 CameraXLibrary.g.kt\nio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,7681:1\n1#2:7682\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000R\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\t\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u000e\n\u0002\u0010\u0002\n\u0002\u0008\u000c\u0018\u0000 12\u00020\u0001:\u0003/01B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u001b\u0010\u001e\u001a\u0004\u0018\u0001H\u001f\"\u0004\u0008\u0000\u0010\u001f2\u0006\u0010 \u001a\u00020\t\u00a2\u0006\u0002\u0010!J\u0017\u0010\"\u001a\u0004\u0018\u00010\t2\u0008\u0010#\u001a\u0004\u0018\u00010\u0001\u00a2\u0006\u0002\u0010$J\u0016\u0010%\u001a\u00020&2\u0006\u0010#\u001a\u00020\u00012\u0006\u0010 \u001a\u00020\tJ\u000e\u0010\'\u001a\u00020\t2\u0006\u0010#\u001a\u00020\u0001J\u001f\u0010(\u001a\u0004\u0018\u0001H\u001f\"\u0008\u0008\u0000\u0010\u001f*\u00020\u00012\u0006\u0010 \u001a\u00020\t\u00a2\u0006\u0002\u0010!J\u0010\u0010)\u001a\u00020\u00172\u0008\u0010#\u001a\u0004\u0018\u00010\u0001J\u0006\u0010*\u001a\u00020&J\u0006\u0010+\u001a\u00020&J\u0006\u0010\u0016\u001a\u00020\u0017J\u0008\u0010,\u001a\u00020&H\u0002J\u0018\u0010-\u001a\u00020&2\u0006\u0010#\u001a\u00020\u00012\u0006\u0010 \u001a\u00020\tH\u0002J\u0008\u0010.\u001a\u00020&H\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R \u0010\u0006\u001a\u0014\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u00010\u0008\u0012\u0004\u0012\u00020\t0\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R6\u0010\n\u001a*\u0012\u0004\u0012\u00020\t\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u00010\u00080\u000bj\u0014\u0012\u0004\u0012\u00020\t\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u00010\u0008`\u000cX\u0082\u0004\u00a2\u0006\u0002\n\u0000R*\u0010\r\u001a\u001e\u0012\u0004\u0012\u00020\t\u0012\u0004\u0012\u00020\u00010\u000bj\u000e\u0012\u0004\u0012\u00020\t\u0012\u0004\u0012\u00020\u0001`\u000cX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u000e\u001a\u0008\u0012\u0004\u0012\u00020\u00010\u000fX\u0082\u0004\u00a2\u0006\u0002\n\u0000R6\u0010\u0010\u001a*\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u00010\u0008\u0012\u0004\u0012\u00020\t0\u000bj\u0014\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u00010\u0008\u0012\u0004\u0012\u00020\t`\u000cX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0012X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0014X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0015\u001a\u00020\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\u0017X\u0082\u000e\u00a2\u0006\u0002\n\u0000R$\u0010\u0019\u001a\u00020\t2\u0006\u0010\u0018\u001a\u00020\t@FX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u001a\u0010\u001b\"\u0004\u0008\u001c\u0010\u001d\u00a8\u00062"
    }
    d2 = {
        "Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;",
        "",
        "finalizationListener",
        "Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager$PigeonFinalizationListener;",
        "<init>",
        "(Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager$PigeonFinalizationListener;)V",
        "identifiers",
        "Ljava/util/WeakHashMap;",
        "Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager$IdentityWeakReference;",
        "",
        "weakInstances",
        "Ljava/util/HashMap;",
        "Lkotlin/collections/HashMap;",
        "strongInstances",
        "referenceQueue",
        "Ljava/lang/ref/ReferenceQueue;",
        "weakReferencesToIdentifiers",
        "handler",
        "Landroid/os/Handler;",
        "releaseAllFinalizedInstancesRunnable",
        "Ljava/lang/Runnable;",
        "nextIdentifier",
        "hasFinalizationListenerStopped",
        "",
        "value",
        "clearFinalizedWeakReferencesInterval",
        "getClearFinalizedWeakReferencesInterval",
        "()J",
        "setClearFinalizedWeakReferencesInterval",
        "(J)V",
        "remove",
        "T",
        "identifier",
        "(J)Ljava/lang/Object;",
        "getIdentifierForStrongReference",
        "instance",
        "(Ljava/lang/Object;)Ljava/lang/Long;",
        "addDartCreatedInstance",
        "",
        "addHostCreatedInstance",
        "getInstance",
        "containsInstance",
        "stopFinalizationListener",
        "clear",
        "releaseAllFinalizedInstances",
        "addInstance",
        "logWarningIfFinalizationListenerHasStopped",
        "PigeonFinalizationListener",
        "IdentityWeakReference",
        "Companion",
        "camera_android_camerax_debug"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final Companion:Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager$Companion;

.field private static final minHostCreatedIdentifier:J = 0x10000L

.field private static final tag:Ljava/lang/String; = "PigeonInstanceManager"


# instance fields
.field private clearFinalizedWeakReferencesInterval:J

.field private final finalizationListener:Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager$PigeonFinalizationListener;

.field private final handler:Landroid/os/Handler;

.field private hasFinalizationListenerStopped:Z

.field private final identifiers:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager$IdentityWeakReference<",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private nextIdentifier:J

.field private final referenceQueue:Ljava/lang/ref/ReferenceQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/ReferenceQueue<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private final releaseAllFinalizedInstancesRunnable:Ljava/lang/Runnable;

.field private final strongInstances:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Long;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private final weakInstances:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Long;",
            "Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager$IdentityWeakReference<",
            "Ljava/lang/Object;",
            ">;>;"
        }
    .end annotation
.end field

.field private final weakReferencesToIdentifiers:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager$IdentityWeakReference<",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$IXN8a7mxJYU_MYDxypCofdQsnjY(Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;)V
    .locals 0

    invoke-static {p0}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;->releaseAllFinalizedInstancesRunnable$lambda$0(Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;->Companion:Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager$Companion;

    return-void
.end method

.method public constructor <init>(Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager$PigeonFinalizationListener;)V
    .locals 4
    .param p1, "finalizationListener"    # Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager$PigeonFinalizationListener;

    const-string v0, "finalizationListener"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 70
    iput-object p1, p0, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;->finalizationListener:Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager$PigeonFinalizationListener;

    .line 105
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    iput-object v0, p0, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;->identifiers:Ljava/util/WeakHashMap;

    .line 106
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;->weakInstances:Ljava/util/HashMap;

    .line 107
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;->strongInstances:Ljava/util/HashMap;

    .line 108
    new-instance v0, Ljava/lang/ref/ReferenceQueue;

    invoke-direct {v0}, Ljava/lang/ref/ReferenceQueue;-><init>()V

    iput-object v0, p0, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;->referenceQueue:Ljava/lang/ref/ReferenceQueue;

    .line 109
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;->weakReferencesToIdentifiers:Ljava/util/HashMap;

    .line 110
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;->handler:Landroid/os/Handler;

    .line 111
    new-instance v0, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager$$ExternalSyntheticLambda0;-><init>(Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;)V

    iput-object v0, p0, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;->releaseAllFinalizedInstancesRunnable:Ljava/lang/Runnable;

    .line 114
    const-wide/32 v0, 0x10000

    iput-wide v0, p0, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;->nextIdentifier:J

    .line 121
    const-wide/16 v0, 0xbb8

    iput-wide v0, p0, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;->clearFinalizedWeakReferencesInterval:J

    .line 128
    nop

    .line 129
    iget-object v0, p0, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;->releaseAllFinalizedInstancesRunnable:Ljava/lang/Runnable;

    iget-wide v2, p0, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;->clearFinalizedWeakReferencesInterval:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 130
    nop

    .line 69
    return-void
.end method

.method private final addInstance(Ljava/lang/Object;J)V
    .locals 3
    .param p1, "instance"    # Ljava/lang/Object;
    .param p2, "identifier"    # J

    .line 279
    const-wide/16 v0, 0x0

    cmp-long v0, p2, v0

    if-ltz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_2

    .line 280
    iget-object v0, p0, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;->weakInstances:Ljava/util/HashMap;

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 283
    new-instance v0, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager$IdentityWeakReference;

    iget-object v1, p0, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;->referenceQueue:Ljava/lang/ref/ReferenceQueue;

    invoke-direct {v0, p1, v1}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager$IdentityWeakReference;-><init>(Ljava/lang/Object;Ljava/lang/ref/ReferenceQueue;)V

    .line 284
    .local v0, "weakReference":Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager$IdentityWeakReference;
    iget-object v1, p0, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;->identifiers:Ljava/util/WeakHashMap;

    check-cast v1, Ljava/util/Map;

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v1, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 285
    iget-object v1, p0, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;->weakInstances:Ljava/util/HashMap;

    check-cast v1, Ljava/util/Map;

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 286
    iget-object v1, p0, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;->weakReferencesToIdentifiers:Ljava/util/HashMap;

    check-cast v1, Ljava/util/Map;

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v1, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 287
    iget-object v1, p0, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;->strongInstances:Ljava/util/HashMap;

    check-cast v1, Ljava/util/Map;

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v1, v2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 288
    return-void

    .line 280
    .end local v0    # "weakReference":Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager$IdentityWeakReference;
    :cond_1
    const/4 v0, 0x0

    .line 281
    .local v0, "$i$a$-require-CameraXLibraryPigeonInstanceManager$addInstance$2":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Identifier has already been added: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 280
    .end local v0    # "$i$a$-require-CameraXLibraryPigeonInstanceManager$addInstance$2":I
    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 7682
    :cond_2
    const/4 v0, 0x0

    .line 279
    .local v0, "$i$a$-require-CameraXLibraryPigeonInstanceManager$addInstance$1":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Identifier must be >= 0: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .end local v0    # "$i$a$-require-CameraXLibraryPigeonInstanceManager$addInstance$1":I
    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private final logWarningIfFinalizationListenerHasStopped()V
    .locals 2

    .line 291
    invoke-virtual {p0}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;->hasFinalizationListenerStopped()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 293
    nop

    .line 294
    nop

    .line 292
    const-string v0, "PigeonInstanceManager"

    const-string v1, "The manager was used after calls to the PigeonFinalizationListener has been stopped."

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 296
    :cond_0
    return-void
.end method

.method private final releaseAllFinalizedInstances()V
    .locals 5

    .line 263
    invoke-virtual {p0}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;->hasFinalizationListenerStopped()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 264
    return-void

    .line 266
    :cond_0
    const/4 v0, 0x0

    .line 267
    .local v0, "reference":Ljava/lang/Object;
    :cond_1
    :goto_0
    iget-object v1, p0, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;->referenceQueue:Ljava/lang/ref/ReferenceQueue;

    invoke-virtual {v1}, Ljava/lang/ref/ReferenceQueue;->poll()Ljava/lang/ref/Reference;

    move-result-object v1

    check-cast v1, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager$IdentityWeakReference;

    move-object v2, v1

    .line 7682
    .local v2, "it":Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager$IdentityWeakReference;
    const/4 v3, 0x0

    .line 267
    .local v3, "$i$a$-also-CameraXLibraryPigeonInstanceManager$releaseAllFinalizedInstances$1":I
    move-object v0, v2

    .end local v2    # "it":Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager$IdentityWeakReference;
    .end local v3    # "$i$a$-also-CameraXLibraryPigeonInstanceManager$releaseAllFinalizedInstances$1":I
    if-eqz v1, :cond_2

    .line 268
    iget-object v1, p0, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;->weakReferencesToIdentifiers:Ljava/util/HashMap;

    check-cast v1, Ljava/util/Map;

    invoke-static {v1}, Lkotlin/jvm/internal/TypeIntrinsics;->asMutableMap(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    .line 269
    .local v1, "identifier":Ljava/lang/Long;
    if-eqz v1, :cond_1

    .line 270
    iget-object v2, p0, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;->weakInstances:Ljava/util/HashMap;

    invoke-virtual {v2, v1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 271
    iget-object v2, p0, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;->strongInstances:Ljava/util/HashMap;

    invoke-virtual {v2, v1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 272
    iget-object v2, p0, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;->finalizationListener:Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager$PigeonFinalizationListener;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    invoke-interface {v2, v3, v4}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager$PigeonFinalizationListener;->onFinalize(J)V

    .end local v1    # "identifier":Ljava/lang/Long;
    goto :goto_0

    .line 275
    :cond_2
    iget-object v1, p0, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;->handler:Landroid/os/Handler;

    iget-object v2, p0, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;->releaseAllFinalizedInstancesRunnable:Ljava/lang/Runnable;

    iget-wide v3, p0, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;->clearFinalizedWeakReferencesInterval:J

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 276
    return-void
.end method

.method private static final releaseAllFinalizedInstancesRunnable$lambda$0(Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;)V
    .locals 0
    .param p0, "this$0"    # Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;

    .line 112
    invoke-direct {p0}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;->releaseAllFinalizedInstances()V

    .line 113
    return-void
.end method


# virtual methods
.method public final addDartCreatedInstance(Ljava/lang/Object;J)V
    .locals 1
    .param p1, "instance"    # Ljava/lang/Object;
    .param p2, "identifier"    # J

    const-string v0, "instance"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 194
    invoke-direct {p0}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;->logWarningIfFinalizationListenerHasStopped()V

    .line 195
    invoke-direct {p0, p1, p2, p3}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;->addInstance(Ljava/lang/Object;J)V

    .line 196
    return-void
.end method

.method public final addHostCreatedInstance(Ljava/lang/Object;)J
    .locals 4
    .param p1, "instance"    # Ljava/lang/Object;

    const-string v0, "instance"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 206
    invoke-direct {p0}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;->logWarningIfFinalizationListenerHasStopped()V

    .line 207
    invoke-virtual {p0, p1}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;->containsInstance(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 210
    iget-wide v0, p0, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;->nextIdentifier:J

    const-wide/16 v2, 0x1

    add-long/2addr v2, v0

    iput-wide v2, p0, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;->nextIdentifier:J

    .line 211
    .local v0, "identifier":J
    invoke-direct {p0, p1, v0, v1}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;->addInstance(Ljava/lang/Object;J)V

    .line 212
    return-wide v0

    .line 207
    .end local v0    # "identifier":J
    :cond_0
    const/4 v0, 0x0

    .line 208
    .local v0, "$i$a$-require-CameraXLibraryPigeonInstanceManager$addHostCreatedInstance$1":I
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Instance of "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " has already been added."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 207
    .end local v0    # "$i$a$-require-CameraXLibraryPigeonInstanceManager$addHostCreatedInstance$1":I
    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public final clear()V
    .locals 1

    .line 246
    iget-object v0, p0, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;->identifiers:Ljava/util/WeakHashMap;

    invoke-virtual {v0}, Ljava/util/WeakHashMap;->clear()V

    .line 247
    iget-object v0, p0, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;->weakInstances:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 248
    iget-object v0, p0, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;->strongInstances:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 249
    iget-object v0, p0, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;->weakReferencesToIdentifiers:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 250
    return-void
.end method

.method public final containsInstance(Ljava/lang/Object;)Z
    .locals 2
    .param p1, "instance"    # Ljava/lang/Object;

    .line 224
    invoke-direct {p0}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;->logWarningIfFinalizationListenerHasStopped()V

    .line 225
    if-eqz p1, :cond_0

    iget-object v0, p0, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;->identifiers:Ljava/util/WeakHashMap;

    new-instance v1, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager$IdentityWeakReference;

    invoke-direct {v1, p1}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager$IdentityWeakReference;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/WeakHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public final getClearFinalizedWeakReferencesInterval()J
    .locals 2

    .line 121
    iget-wide v0, p0, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;->clearFinalizedWeakReferencesInterval:J

    return-wide v0
.end method

.method public final getIdentifierForStrongReference(Ljava/lang/Object;)Ljava/lang/Long;
    .locals 2
    .param p1, "instance"    # Ljava/lang/Object;

    .line 173
    invoke-direct {p0}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;->logWarningIfFinalizationListenerHasStopped()V

    .line 174
    if-nez p1, :cond_0

    .line 175
    const/4 v0, 0x0

    return-object v0

    .line 177
    :cond_0
    iget-object v0, p0, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;->identifiers:Ljava/util/WeakHashMap;

    new-instance v1, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager$IdentityWeakReference;

    invoke-direct {v1, p1}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager$IdentityWeakReference;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    .line 178
    .local v0, "identifier":Ljava/lang/Long;
    if-eqz v0, :cond_1

    .line 179
    iget-object v1, p0, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;->strongInstances:Ljava/util/HashMap;

    check-cast v1, Ljava/util/Map;

    invoke-interface {v1, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 181
    :cond_1
    return-object v0
.end method

.method public final getInstance(J)Ljava/lang/Object;
    .locals 2
    .param p1, "identifier"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(J)TT;"
        }
    .end annotation

    .line 217
    invoke-direct {p0}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;->logWarningIfFinalizationListenerHasStopped()V

    .line 218
    iget-object v0, p0, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;->weakInstances:Ljava/util/HashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager$IdentityWeakReference;

    .line 219
    .local v0, "instance":Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager$IdentityWeakReference;
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager$IdentityWeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return-object v1
.end method

.method public final hasFinalizationListenerStopped()Z
    .locals 1

    .line 259
    iget-boolean v0, p0, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;->hasFinalizationListenerStopped:Z

    return v0
.end method

.method public final remove(J)Ljava/lang/Object;
    .locals 2
    .param p1, "identifier"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(J)TT;"
        }
    .end annotation

    .line 157
    invoke-direct {p0}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;->logWarningIfFinalizationListenerHasStopped()V

    .line 158
    iget-object v0, p0, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;->strongInstances:Ljava/util/HashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final setClearFinalizedWeakReferencesInterval(J)V
    .locals 2
    .param p1, "value"    # J

    .line 123
    iget-object v0, p0, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;->releaseAllFinalizedInstancesRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 124
    iput-wide p1, p0, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;->clearFinalizedWeakReferencesInterval:J

    .line 125
    invoke-direct {p0}, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;->releaseAllFinalizedInstances()V

    .line 126
    return-void
.end method

.method public final stopFinalizationListener()V
    .locals 2

    .line 236
    iget-object v0, p0, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;->releaseAllFinalizedInstancesRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 237
    const/4 v0, 0x1

    iput-boolean v0, p0, Lio/flutter/plugins/camerax/CameraXLibraryPigeonInstanceManager;->hasFinalizationListenerStopped:Z

    .line 238
    return-void
.end method
