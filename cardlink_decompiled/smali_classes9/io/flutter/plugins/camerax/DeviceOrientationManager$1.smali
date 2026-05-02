.class Lio/flutter/plugins/camerax/DeviceOrientationManager$1;
.super Landroid/view/OrientationEventListener;
.source "DeviceOrientationManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/flutter/plugins/camerax/DeviceOrientationManager;->createOrientationEventListener()Landroid/view/OrientationEventListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/flutter/plugins/camerax/DeviceOrientationManager;


# direct methods
.method constructor <init>(Lio/flutter/plugins/camerax/DeviceOrientationManager;Landroid/content/Context;)V
    .locals 0
    .param p1, "this$0"    # Lio/flutter/plugins/camerax/DeviceOrientationManager;
    .param p2, "arg0"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 72
    iput-object p1, p0, Lio/flutter/plugins/camerax/DeviceOrientationManager$1;->this$0:Lio/flutter/plugins/camerax/DeviceOrientationManager;

    invoke-direct {p0, p2}, Landroid/view/OrientationEventListener;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public onOrientationChanged(I)V
    .locals 1
    .param p1, "orientation"    # I

    .line 75
    iget-object v0, p0, Lio/flutter/plugins/camerax/DeviceOrientationManager$1;->this$0:Lio/flutter/plugins/camerax/DeviceOrientationManager;

    invoke-virtual {v0}, Lio/flutter/plugins/camerax/DeviceOrientationManager;->handleUiOrientationChange()V

    .line 76
    return-void
.end method
