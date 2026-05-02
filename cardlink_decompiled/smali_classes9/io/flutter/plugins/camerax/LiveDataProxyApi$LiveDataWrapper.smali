.class public Lio/flutter/plugins/camerax/LiveDataProxyApi$LiveDataWrapper;
.super Ljava/lang/Object;
.source "LiveDataProxyApi.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/flutter/plugins/camerax/LiveDataProxyApi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "LiveDataWrapper"
.end annotation


# instance fields
.field private final genericType:Lio/flutter/plugins/camerax/LiveDataSupportedType;

.field private final liveData:Landroidx/lifecycle/LiveData;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/lifecycle/LiveData<",
            "*>;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Landroidx/lifecycle/LiveData;Lio/flutter/plugins/camerax/LiveDataSupportedType;)V
    .locals 0
    .param p2, "genericType"    # Lio/flutter/plugins/camerax/LiveDataSupportedType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/lifecycle/LiveData<",
            "*>;",
            "Lio/flutter/plugins/camerax/LiveDataSupportedType;",
            ")V"
        }
    .end annotation

    .line 23
    .local p1, "liveData":Landroidx/lifecycle/LiveData;, "Landroidx/lifecycle/LiveData<*>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    iput-object p1, p0, Lio/flutter/plugins/camerax/LiveDataProxyApi$LiveDataWrapper;->liveData:Landroidx/lifecycle/LiveData;

    .line 25
    iput-object p2, p0, Lio/flutter/plugins/camerax/LiveDataProxyApi$LiveDataWrapper;->genericType:Lio/flutter/plugins/camerax/LiveDataSupportedType;

    .line 26
    return-void
.end method


# virtual methods
.method public getGenericType()Lio/flutter/plugins/camerax/LiveDataSupportedType;
    .locals 1

    .line 35
    iget-object v0, p0, Lio/flutter/plugins/camerax/LiveDataProxyApi$LiveDataWrapper;->genericType:Lio/flutter/plugins/camerax/LiveDataSupportedType;

    return-object v0
.end method

.method public getLiveData()Landroidx/lifecycle/LiveData;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroidx/lifecycle/LiveData<",
            "*>;"
        }
    .end annotation

    .line 30
    iget-object v0, p0, Lio/flutter/plugins/camerax/LiveDataProxyApi$LiveDataWrapper;->liveData:Landroidx/lifecycle/LiveData;

    return-object v0
.end method
