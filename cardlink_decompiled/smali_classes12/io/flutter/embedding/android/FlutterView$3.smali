.class Lio/flutter/embedding/android/FlutterView$3;
.super Ljava/lang/Object;
.source "FlutterView.java"

# interfaces
.implements Lio/flutter/embedding/engine/renderer/FlutterUiResizeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/flutter/embedding/android/FlutterView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/flutter/embedding/android/FlutterView;


# direct methods
.method constructor <init>(Lio/flutter/embedding/android/FlutterView;)V
    .locals 0
    .param p1, "this$0"    # Lio/flutter/embedding/android/FlutterView;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 196
    iput-object p1, p0, Lio/flutter/embedding/android/FlutterView$3;->this$0:Lio/flutter/embedding/android/FlutterView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public resizeEngineView(II)V
    .locals 5
    .param p1, "width"    # I
    .param p2, "height"    # I

    .line 199
    const/4 v0, 0x0

    .line 200
    .local v0, "changed":Z
    iget-object v1, p0, Lio/flutter/embedding/android/FlutterView$3;->this$0:Lio/flutter/embedding/android/FlutterView;

    iget-object v1, v1, Lio/flutter/embedding/android/FlutterView;->renderSurface:Lio/flutter/embedding/engine/renderer/RenderSurface;

    if-eqz v1, :cond_3

    .line 201
    iget-object v1, p0, Lio/flutter/embedding/android/FlutterView$3;->this$0:Lio/flutter/embedding/android/FlutterView;

    iget-object v1, v1, Lio/flutter/embedding/android/FlutterView;->renderSurface:Lio/flutter/embedding/engine/renderer/RenderSurface;

    check-cast v1, Landroid/view/View;

    .line 202
    .local v1, "flutterEngineView":Landroid/view/View;
    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    .line 203
    .local v2, "surfaceParams":Landroid/view/ViewGroup$LayoutParams;
    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v3

    if-eq v3, p2, :cond_0

    .line 204
    const/4 v0, 0x1

    .line 205
    iput p2, v2, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 207
    :cond_0
    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v3

    if-eq v3, p1, :cond_1

    .line 208
    const/4 v0, 0x1

    .line 209
    iput p1, v2, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 211
    :cond_1
    if-eqz v0, :cond_2

    .line 212
    iget-object v3, p0, Lio/flutter/embedding/android/FlutterView$3;->this$0:Lio/flutter/embedding/android/FlutterView;

    invoke-static {v3}, Lio/flutter/embedding/android/FlutterView;->access$200(Lio/flutter/embedding/android/FlutterView;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 213
    invoke-virtual {v1, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 215
    .end local v1    # "flutterEngineView":Landroid/view/View;
    .end local v2    # "surfaceParams":Landroid/view/ViewGroup$LayoutParams;
    :cond_2
    goto :goto_0

    .line 216
    :cond_3
    const-string v1, "FlutterView"

    const-string v2, "Flutter engine view not set."

    invoke-static {v1, v2}, Lio/flutter/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 218
    :goto_0
    return-void
.end method
