.class Lio/flutter/plugins/camerax/ResolutionFilterProxyApi$1;
.super Ljava/lang/Object;
.source "ResolutionFilterProxyApi.java"

# interfaces
.implements Landroidx/camera/core/resolutionselector/ResolutionFilter;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/flutter/plugins/camerax/ResolutionFilterProxyApi;->createWithOnePreferredSize(Landroid/util/Size;)Landroidx/camera/core/resolutionselector/ResolutionFilter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/flutter/plugins/camerax/ResolutionFilterProxyApi;

.field final synthetic val$preferredSize:Landroid/util/Size;


# direct methods
.method constructor <init>(Lio/flutter/plugins/camerax/ResolutionFilterProxyApi;Landroid/util/Size;)V
    .locals 0
    .param p1, "this$0"    # Lio/flutter/plugins/camerax/ResolutionFilterProxyApi;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 25
    iput-object p1, p0, Lio/flutter/plugins/camerax/ResolutionFilterProxyApi$1;->this$0:Lio/flutter/plugins/camerax/ResolutionFilterProxyApi;

    iput-object p2, p0, Lio/flutter/plugins/camerax/ResolutionFilterProxyApi$1;->val$preferredSize:Landroid/util/Size;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public filter(Ljava/util/List;I)Ljava/util/List;
    .locals 3
    .param p2, "rotationDegrees"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/util/Size;",
            ">;I)",
            "Ljava/util/List<",
            "Landroid/util/Size;",
            ">;"
        }
    .end annotation

    .line 29
    .local p1, "supportedSizes":Ljava/util/List;, "Ljava/util/List<Landroid/util/Size;>;"
    iget-object v0, p0, Lio/flutter/plugins/camerax/ResolutionFilterProxyApi$1;->val$preferredSize:Landroid/util/Size;

    invoke-interface {p1, v0}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v0

    .line 31
    .local v0, "preferredSizeIndex":I
    const/4 v1, -0x1

    if-le v0, v1, :cond_0

    .line 32
    invoke-interface {p1, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 33
    const/4 v1, 0x0

    iget-object v2, p0, Lio/flutter/plugins/camerax/ResolutionFilterProxyApi$1;->val$preferredSize:Landroid/util/Size;

    invoke-interface {p1, v1, v2}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 36
    :cond_0
    return-object p1
.end method
