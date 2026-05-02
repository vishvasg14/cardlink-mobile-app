.class Lio/flutter/view/AccessibilityBridge$SemanticsNode;
.super Ljava/lang/Object;
.source "AccessibilityBridge.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/flutter/view/AccessibilityBridge;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "SemanticsNode"
.end annotation


# instance fields
.field final accessibilityBridge:Lio/flutter/view/AccessibilityBridge;

.field private actions:I

.field private bottom:F

.field private childrenInHitTestOrder:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lio/flutter/view/AccessibilityBridge$SemanticsNode;",
            ">;"
        }
    .end annotation
.end field

.field private childrenInTraversalOrder:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lio/flutter/view/AccessibilityBridge$SemanticsNode;",
            ">;"
        }
    .end annotation
.end field

.field private currentValueLength:I

.field private customAccessibilityActions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lio/flutter/view/AccessibilityBridge$CustomAccessibilityAction;",
            ">;"
        }
    .end annotation
.end field

.field private decreasedValue:Ljava/lang/String;

.field private decreasedValueAttributes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lio/flutter/view/AccessibilityStringBuilder$StringAttribute;",
            ">;"
        }
    .end annotation
.end field

.field private flags:J

.field private globalGeometryDirty:Z

.field private globalRect:Landroid/graphics/Rect;

.field private globalTransform:[F

.field private hadPreviousConfig:Z

.field private headingLevel:I

.field private hint:Ljava/lang/String;

.field private hintAttributes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lio/flutter/view/AccessibilityStringBuilder$StringAttribute;",
            ">;"
        }
    .end annotation
.end field

.field private hitTestTransform:[F

.field private id:I

.field private identifier:Ljava/lang/String;

.field private increasedValue:Ljava/lang/String;

.field private increasedValueAttributes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lio/flutter/view/AccessibilityStringBuilder$StringAttribute;",
            ">;"
        }
    .end annotation
.end field

.field private inverseTransform:[F

.field private inverseTransformDirty:Z

.field private label:Ljava/lang/String;

.field private labelAttributes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lio/flutter/view/AccessibilityStringBuilder$StringAttribute;",
            ">;"
        }
    .end annotation
.end field

.field private left:F

.field private linkUrl:Ljava/lang/String;

.field private locale:Ljava/lang/String;

.field private maxValueLength:I

.field private onLongPressOverride:Lio/flutter/view/AccessibilityBridge$CustomAccessibilityAction;

.field private onTapOverride:Lio/flutter/view/AccessibilityBridge$CustomAccessibilityAction;

.field private parent:Lio/flutter/view/AccessibilityBridge$SemanticsNode;

.field private platformViewId:I

.field private previousActions:I

.field private previousFlags:J

.field private previousLabel:Ljava/lang/String;

.field private previousNodeId:I

.field private previousScrollExtentMax:F

.field private previousScrollExtentMin:F

.field private previousScrollPosition:F

.field private previousTextSelectionBase:I

.field private previousTextSelectionExtent:I

.field private previousValue:Ljava/lang/String;

.field private right:F

.field private scrollChildren:I

.field private scrollExtentMax:F

.field private scrollExtentMin:F

.field private scrollIndex:I

.field private scrollPosition:F

.field private textDirection:Lio/flutter/view/AccessibilityBridge$TextDirection;

.field private textSelectionBase:I

.field private textSelectionExtent:I

.field private tooltip:Ljava/lang/String;

.field private top:F

.field private transform:[F

.field private traversalParent:I

.field private value:Ljava/lang/String;

.field private valueAttributes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lio/flutter/view/AccessibilityStringBuilder$StringAttribute;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lio/flutter/view/AccessibilityBridge;)V
    .locals 1
    .param p1, "accessibilityBridge"    # Lio/flutter/view/AccessibilityBridge;

    .line 2556
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2466
    const/4 v0, -0x1

    iput v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->id:I

    .line 2519
    iput v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->previousNodeId:I

    .line 2524
    const/4 v0, 0x0

    iput-boolean v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->hadPreviousConfig:Z

    .line 2543
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->childrenInTraversalOrder:Ljava/util/List;

    .line 2544
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->childrenInHitTestOrder:Ljava/util/List;

    .line 2549
    const/4 v0, 0x1

    iput-boolean v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->inverseTransformDirty:Z

    .line 2552
    iput-boolean v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->globalGeometryDirty:Z

    .line 2557
    iput-object p1, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->accessibilityBridge:Lio/flutter/view/AccessibilityBridge;

    .line 2558
    return-void
.end method

.method static synthetic access$000(Lio/flutter/view/AccessibilityBridge$SemanticsNode;)I
    .locals 1
    .param p0, "x0"    # Lio/flutter/view/AccessibilityBridge$SemanticsNode;

    .line 2457
    iget v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->id:I

    return v0
.end method

.method static synthetic access$002(Lio/flutter/view/AccessibilityBridge$SemanticsNode;I)I
    .locals 0
    .param p0, "x0"    # Lio/flutter/view/AccessibilityBridge$SemanticsNode;
    .param p1, "x1"    # I

    .line 2457
    iput p1, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->id:I

    return p1
.end method

.method static synthetic access$1300(Lio/flutter/view/AccessibilityBridge$SemanticsNode;)I
    .locals 1
    .param p0, "x0"    # Lio/flutter/view/AccessibilityBridge$SemanticsNode;

    .line 2457
    iget v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->scrollChildren:I

    return v0
.end method

.method static synthetic access$1400(Lio/flutter/view/AccessibilityBridge$SemanticsNode;Ljava/util/function/Predicate;)Z
    .locals 1
    .param p0, "x0"    # Lio/flutter/view/AccessibilityBridge$SemanticsNode;
    .param p1, "x1"    # Ljava/util/function/Predicate;

    .line 2457
    invoke-static {p0, p1}, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->nullableHasAncestor(Lio/flutter/view/AccessibilityBridge$SemanticsNode;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method static synthetic access$1500(Lio/flutter/view/AccessibilityBridge$SemanticsNode;)Lio/flutter/view/AccessibilityBridge$SemanticsNode;
    .locals 1
    .param p0, "x0"    # Lio/flutter/view/AccessibilityBridge$SemanticsNode;

    .line 2457
    iget-object v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->parent:Lio/flutter/view/AccessibilityBridge$SemanticsNode;

    return-object v0
.end method

.method static synthetic access$1502(Lio/flutter/view/AccessibilityBridge$SemanticsNode;Lio/flutter/view/AccessibilityBridge$SemanticsNode;)Lio/flutter/view/AccessibilityBridge$SemanticsNode;
    .locals 0
    .param p0, "x0"    # Lio/flutter/view/AccessibilityBridge$SemanticsNode;
    .param p1, "x1"    # Lio/flutter/view/AccessibilityBridge$SemanticsNode;

    .line 2457
    iput-object p1, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->parent:Lio/flutter/view/AccessibilityBridge$SemanticsNode;

    return-object p1
.end method

.method static synthetic access$1600(Lio/flutter/view/AccessibilityBridge$SemanticsNode;Lio/flutter/view/AccessibilityBridge$Flag;)Z
    .locals 1
    .param p0, "x0"    # Lio/flutter/view/AccessibilityBridge$SemanticsNode;
    .param p1, "x1"    # Lio/flutter/view/AccessibilityBridge$Flag;

    .line 2457
    invoke-direct {p0, p1}, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->hasFlag(Lio/flutter/view/AccessibilityBridge$Flag;)Z

    move-result v0

    return v0
.end method

.method static synthetic access$1700(Lio/flutter/view/AccessibilityBridge$SemanticsNode;)I
    .locals 1
    .param p0, "x0"    # Lio/flutter/view/AccessibilityBridge$SemanticsNode;

    .line 2457
    iget v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->platformViewId:I

    return v0
.end method

.method static synthetic access$1800(Lio/flutter/view/AccessibilityBridge$SemanticsNode;)Landroid/graphics/Rect;
    .locals 1
    .param p0, "x0"    # Lio/flutter/view/AccessibilityBridge$SemanticsNode;

    .line 2457
    invoke-direct {p0}, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->getGlobalRect()Landroid/graphics/Rect;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$1900(Lio/flutter/view/AccessibilityBridge$SemanticsNode;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lio/flutter/view/AccessibilityBridge$SemanticsNode;

    .line 2457
    iget-object v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->identifier:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$2000(Lio/flutter/view/AccessibilityBridge$SemanticsNode;)Z
    .locals 1
    .param p0, "x0"    # Lio/flutter/view/AccessibilityBridge$SemanticsNode;

    .line 2457
    invoke-direct {p0}, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->isFocusable()Z

    move-result v0

    return v0
.end method

.method static synthetic access$2100(Lio/flutter/view/AccessibilityBridge$SemanticsNode;)I
    .locals 1
    .param p0, "x0"    # Lio/flutter/view/AccessibilityBridge$SemanticsNode;

    .line 2457
    iget v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->textSelectionBase:I

    return v0
.end method

.method static synthetic access$2102(Lio/flutter/view/AccessibilityBridge$SemanticsNode;I)I
    .locals 0
    .param p0, "x0"    # Lio/flutter/view/AccessibilityBridge$SemanticsNode;
    .param p1, "x1"    # I

    .line 2457
    iput p1, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->textSelectionBase:I

    return p1
.end method

.method static synthetic access$2200(Lio/flutter/view/AccessibilityBridge$SemanticsNode;)I
    .locals 1
    .param p0, "x0"    # Lio/flutter/view/AccessibilityBridge$SemanticsNode;

    .line 2457
    iget v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->textSelectionExtent:I

    return v0
.end method

.method static synthetic access$2202(Lio/flutter/view/AccessibilityBridge$SemanticsNode;I)I
    .locals 0
    .param p0, "x0"    # Lio/flutter/view/AccessibilityBridge$SemanticsNode;
    .param p1, "x1"    # I

    .line 2457
    iput p1, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->textSelectionExtent:I

    return p1
.end method

.method static synthetic access$2212(Lio/flutter/view/AccessibilityBridge$SemanticsNode;I)I
    .locals 1
    .param p0, "x0"    # Lio/flutter/view/AccessibilityBridge$SemanticsNode;
    .param p1, "x1"    # I

    .line 2457
    iget v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->textSelectionExtent:I

    add-int/2addr v0, p1

    iput v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->textSelectionExtent:I

    return v0
.end method

.method static synthetic access$2220(Lio/flutter/view/AccessibilityBridge$SemanticsNode;I)I
    .locals 1
    .param p0, "x0"    # Lio/flutter/view/AccessibilityBridge$SemanticsNode;
    .param p1, "x1"    # I

    .line 2457
    iget v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->textSelectionExtent:I

    sub-int/2addr v0, p1

    iput v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->textSelectionExtent:I

    return v0
.end method

.method static synthetic access$2300(Lio/flutter/view/AccessibilityBridge$SemanticsNode;Lio/flutter/view/AccessibilityBridge$Action;)Z
    .locals 1
    .param p0, "x0"    # Lio/flutter/view/AccessibilityBridge$SemanticsNode;
    .param p1, "x1"    # Lio/flutter/view/AccessibilityBridge$Action;

    .line 2457
    invoke-direct {p0, p1}, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->hasAction(Lio/flutter/view/AccessibilityBridge$Action;)Z

    move-result v0

    return v0
.end method

.method static synthetic access$2400(Lio/flutter/view/AccessibilityBridge$SemanticsNode;)I
    .locals 1
    .param p0, "x0"    # Lio/flutter/view/AccessibilityBridge$SemanticsNode;

    .line 2457
    iget v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->maxValueLength:I

    return v0
.end method

.method static synthetic access$2500(Lio/flutter/view/AccessibilityBridge$SemanticsNode;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lio/flutter/view/AccessibilityBridge$SemanticsNode;

    .line 2457
    iget-object v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->value:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$2502(Lio/flutter/view/AccessibilityBridge$SemanticsNode;Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .param p0, "x0"    # Lio/flutter/view/AccessibilityBridge$SemanticsNode;
    .param p1, "x1"    # Ljava/lang/String;

    .line 2457
    iput-object p1, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->value:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$2600(Lio/flutter/view/AccessibilityBridge$SemanticsNode;)I
    .locals 1
    .param p0, "x0"    # Lio/flutter/view/AccessibilityBridge$SemanticsNode;

    .line 2457
    iget v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->currentValueLength:I

    return v0
.end method

.method static synthetic access$2700(Lio/flutter/view/AccessibilityBridge$SemanticsNode;)Z
    .locals 1
    .param p0, "x0"    # Lio/flutter/view/AccessibilityBridge$SemanticsNode;

    .line 2457
    invoke-direct {p0}, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->shouldBeTreatedAsButton()Z

    move-result v0

    return v0
.end method

.method static synthetic access$2800(Lio/flutter/view/AccessibilityBridge$SemanticsNode;)I
    .locals 1
    .param p0, "x0"    # Lio/flutter/view/AccessibilityBridge$SemanticsNode;

    .line 2457
    iget v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->previousNodeId:I

    return v0
.end method

.method static synthetic access$2900(Lio/flutter/view/AccessibilityBridge$SemanticsNode;)Lio/flutter/view/AccessibilityBridge$CustomAccessibilityAction;
    .locals 1
    .param p0, "x0"    # Lio/flutter/view/AccessibilityBridge$SemanticsNode;

    .line 2457
    iget-object v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->onTapOverride:Lio/flutter/view/AccessibilityBridge$CustomAccessibilityAction;

    return-object v0
.end method

.method static synthetic access$3100(Lio/flutter/view/AccessibilityBridge$SemanticsNode;)Lio/flutter/view/AccessibilityBridge$CustomAccessibilityAction;
    .locals 1
    .param p0, "x0"    # Lio/flutter/view/AccessibilityBridge$SemanticsNode;

    .line 2457
    iget-object v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->onLongPressOverride:Lio/flutter/view/AccessibilityBridge$CustomAccessibilityAction;

    return-object v0
.end method

.method static synthetic access$3200(Lio/flutter/view/AccessibilityBridge$SemanticsNode;)Ljava/util/List;
    .locals 1
    .param p0, "x0"    # Lio/flutter/view/AccessibilityBridge$SemanticsNode;

    .line 2457
    iget-object v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->childrenInTraversalOrder:Ljava/util/List;

    return-object v0
.end method

.method static synthetic access$3300(Lio/flutter/view/AccessibilityBridge$SemanticsNode;)Ljava/lang/CharSequence;
    .locals 1
    .param p0, "x0"    # Lio/flutter/view/AccessibilityBridge$SemanticsNode;

    .line 2457
    invoke-direct {p0}, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->getValue()Ljava/lang/CharSequence;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$3400(Lio/flutter/view/AccessibilityBridge$SemanticsNode;)Ljava/lang/CharSequence;
    .locals 1
    .param p0, "x0"    # Lio/flutter/view/AccessibilityBridge$SemanticsNode;

    .line 2457
    invoke-direct {p0}, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->getTextFieldHint()Ljava/lang/CharSequence;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$3500(Lio/flutter/view/AccessibilityBridge$SemanticsNode;)Ljava/lang/CharSequence;
    .locals 1
    .param p0, "x0"    # Lio/flutter/view/AccessibilityBridge$SemanticsNode;

    .line 2457
    invoke-direct {p0}, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->getValueLabelHint()Ljava/lang/CharSequence;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$3600(Lio/flutter/view/AccessibilityBridge$SemanticsNode;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lio/flutter/view/AccessibilityBridge$SemanticsNode;

    .line 2457
    iget-object v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->tooltip:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$3700(Lio/flutter/view/AccessibilityBridge$SemanticsNode;)I
    .locals 1
    .param p0, "x0"    # Lio/flutter/view/AccessibilityBridge$SemanticsNode;

    .line 2457
    iget v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->headingLevel:I

    return v0
.end method

.method static synthetic access$3800(Lio/flutter/view/AccessibilityBridge$SemanticsNode;)Ljava/util/List;
    .locals 1
    .param p0, "x0"    # Lio/flutter/view/AccessibilityBridge$SemanticsNode;

    .line 2457
    iget-object v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->customAccessibilityActions:Ljava/util/List;

    return-object v0
.end method

.method static synthetic access$4100(Lio/flutter/view/AccessibilityBridge$SemanticsNode;)I
    .locals 1
    .param p0, "x0"    # Lio/flutter/view/AccessibilityBridge$SemanticsNode;

    .line 2457
    iget v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->actions:I

    return v0
.end method

.method static synthetic access$4200(Lio/flutter/view/AccessibilityBridge$SemanticsNode;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lio/flutter/view/AccessibilityBridge$SemanticsNode;

    .line 2457
    iget-object v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->increasedValue:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$4302(Lio/flutter/view/AccessibilityBridge$SemanticsNode;Ljava/util/List;)Ljava/util/List;
    .locals 0
    .param p0, "x0"    # Lio/flutter/view/AccessibilityBridge$SemanticsNode;
    .param p1, "x1"    # Ljava/util/List;

    .line 2457
    iput-object p1, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->valueAttributes:Ljava/util/List;

    return-object p1
.end method

.method static synthetic access$4400(Lio/flutter/view/AccessibilityBridge$SemanticsNode;)Ljava/util/List;
    .locals 1
    .param p0, "x0"    # Lio/flutter/view/AccessibilityBridge$SemanticsNode;

    .line 2457
    iget-object v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->increasedValueAttributes:Ljava/util/List;

    return-object v0
.end method

.method static synthetic access$4500(Lio/flutter/view/AccessibilityBridge$SemanticsNode;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lio/flutter/view/AccessibilityBridge$SemanticsNode;

    .line 2457
    iget-object v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->decreasedValue:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$4600(Lio/flutter/view/AccessibilityBridge$SemanticsNode;)Ljava/util/List;
    .locals 1
    .param p0, "x0"    # Lio/flutter/view/AccessibilityBridge$SemanticsNode;

    .line 2457
    iget-object v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->decreasedValueAttributes:Ljava/util/List;

    return-object v0
.end method

.method static synthetic access$4800(Lio/flutter/view/AccessibilityBridge$SemanticsNode;[FZ)Lio/flutter/view/AccessibilityBridge$SemanticsNode;
    .locals 1
    .param p0, "x0"    # Lio/flutter/view/AccessibilityBridge$SemanticsNode;
    .param p1, "x1"    # [F
    .param p2, "x2"    # Z

    .line 2457
    invoke-direct {p0, p1, p2}, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->hitTest([FZ)Lio/flutter/view/AccessibilityBridge$SemanticsNode;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$5000(Lio/flutter/view/AccessibilityBridge$SemanticsNode;Ljava/nio/ByteBuffer;[Ljava/lang/String;[Ljava/nio/ByteBuffer;)V
    .locals 0
    .param p0, "x0"    # Lio/flutter/view/AccessibilityBridge$SemanticsNode;
    .param p1, "x1"    # Ljava/nio/ByteBuffer;
    .param p2, "x2"    # [Ljava/lang/String;
    .param p3, "x3"    # [Ljava/nio/ByteBuffer;

    .line 2457
    invoke-direct {p0, p1, p2, p3}, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->updateWith(Ljava/nio/ByteBuffer;[Ljava/lang/String;[Ljava/nio/ByteBuffer;)V

    return-void
.end method

.method static synthetic access$5100(Lio/flutter/view/AccessibilityBridge$SemanticsNode;)Z
    .locals 1
    .param p0, "x0"    # Lio/flutter/view/AccessibilityBridge$SemanticsNode;

    .line 2457
    iget-boolean v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->hadPreviousConfig:Z

    return v0
.end method

.method static synthetic access$5200(Lio/flutter/view/AccessibilityBridge$SemanticsNode;[FLjava/util/Set;Z)V
    .locals 0
    .param p0, "x0"    # Lio/flutter/view/AccessibilityBridge$SemanticsNode;
    .param p1, "x1"    # [F
    .param p2, "x2"    # Ljava/util/Set;
    .param p3, "x3"    # Z

    .line 2457
    invoke-direct {p0, p1, p2, p3}, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->updateRecursively([FLjava/util/Set;Z)V

    return-void
.end method

.method static synthetic access$5300(Lio/flutter/view/AccessibilityBridge$SemanticsNode;Ljava/util/List;)V
    .locals 0
    .param p0, "x0"    # Lio/flutter/view/AccessibilityBridge$SemanticsNode;
    .param p1, "x1"    # Ljava/util/List;

    .line 2457
    invoke-direct {p0, p1}, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->collectRoutes(Ljava/util/List;)V

    return-void
.end method

.method static synthetic access$5400(Lio/flutter/view/AccessibilityBridge$SemanticsNode;)Z
    .locals 1
    .param p0, "x0"    # Lio/flutter/view/AccessibilityBridge$SemanticsNode;

    .line 2457
    invoke-direct {p0}, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->didScroll()Z

    move-result v0

    return v0
.end method

.method static synthetic access$5500(Lio/flutter/view/AccessibilityBridge$SemanticsNode;)F
    .locals 1
    .param p0, "x0"    # Lio/flutter/view/AccessibilityBridge$SemanticsNode;

    .line 2457
    iget v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->scrollPosition:F

    return v0
.end method

.method static synthetic access$5600(Lio/flutter/view/AccessibilityBridge$SemanticsNode;)F
    .locals 1
    .param p0, "x0"    # Lio/flutter/view/AccessibilityBridge$SemanticsNode;

    .line 2457
    iget v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->scrollExtentMax:F

    return v0
.end method

.method static synthetic access$5700(Lio/flutter/view/AccessibilityBridge$SemanticsNode;)F
    .locals 1
    .param p0, "x0"    # Lio/flutter/view/AccessibilityBridge$SemanticsNode;

    .line 2457
    iget v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->scrollExtentMin:F

    return v0
.end method

.method static synthetic access$5800(Lio/flutter/view/AccessibilityBridge$SemanticsNode;Lio/flutter/view/AccessibilityBridge$Action;)Z
    .locals 1
    .param p0, "x0"    # Lio/flutter/view/AccessibilityBridge$SemanticsNode;
    .param p1, "x1"    # Lio/flutter/view/AccessibilityBridge$Action;

    .line 2457
    invoke-direct {p0, p1}, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->hadAction(Lio/flutter/view/AccessibilityBridge$Action;)Z

    move-result v0

    return v0
.end method

.method static synthetic access$5900(Lio/flutter/view/AccessibilityBridge$SemanticsNode;)I
    .locals 1
    .param p0, "x0"    # Lio/flutter/view/AccessibilityBridge$SemanticsNode;

    .line 2457
    iget v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->scrollIndex:I

    return v0
.end method

.method static synthetic access$6000(Lio/flutter/view/AccessibilityBridge$SemanticsNode;)Ljava/util/List;
    .locals 1
    .param p0, "x0"    # Lio/flutter/view/AccessibilityBridge$SemanticsNode;

    .line 2457
    iget-object v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->childrenInHitTestOrder:Ljava/util/List;

    return-object v0
.end method

.method static synthetic access$6100(Lio/flutter/view/AccessibilityBridge$SemanticsNode;)Z
    .locals 1
    .param p0, "x0"    # Lio/flutter/view/AccessibilityBridge$SemanticsNode;

    .line 2457
    invoke-direct {p0}, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->didChangeLabel()Z

    move-result v0

    return v0
.end method

.method static synthetic access$6200(Lio/flutter/view/AccessibilityBridge$SemanticsNode;Lio/flutter/view/AccessibilityBridge$Flag;)Z
    .locals 1
    .param p0, "x0"    # Lio/flutter/view/AccessibilityBridge$SemanticsNode;
    .param p1, "x1"    # Lio/flutter/view/AccessibilityBridge$Flag;

    .line 2457
    invoke-direct {p0, p1}, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->hadFlag(Lio/flutter/view/AccessibilityBridge$Flag;)Z

    move-result v0

    return v0
.end method

.method static synthetic access$6300(Lio/flutter/view/AccessibilityBridge$SemanticsNode;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lio/flutter/view/AccessibilityBridge$SemanticsNode;

    .line 2457
    iget-object v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->label:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$6400(Lio/flutter/view/AccessibilityBridge$SemanticsNode;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lio/flutter/view/AccessibilityBridge$SemanticsNode;

    .line 2457
    iget-object v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->previousValue:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$6500(Lio/flutter/view/AccessibilityBridge$SemanticsNode;)I
    .locals 1
    .param p0, "x0"    # Lio/flutter/view/AccessibilityBridge$SemanticsNode;

    .line 2457
    iget v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->previousTextSelectionBase:I

    return v0
.end method

.method static synthetic access$6600(Lio/flutter/view/AccessibilityBridge$SemanticsNode;)I
    .locals 1
    .param p0, "x0"    # Lio/flutter/view/AccessibilityBridge$SemanticsNode;

    .line 2457
    iget v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->previousTextSelectionExtent:I

    return v0
.end method

.method static synthetic access$6700(Lio/flutter/view/AccessibilityBridge$SemanticsNode;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lio/flutter/view/AccessibilityBridge$SemanticsNode;

    .line 2457
    invoke-direct {p0}, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->getRouteName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private collectRoutes(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lio/flutter/view/AccessibilityBridge$SemanticsNode;",
            ">;)V"
        }
    .end annotation

    .line 2900
    .local p1, "edges":Ljava/util/List;, "Ljava/util/List<Lio/flutter/view/AccessibilityBridge$SemanticsNode;>;"
    sget-object v0, Lio/flutter/view/AccessibilityBridge$Flag;->SCOPES_ROUTE:Lio/flutter/view/AccessibilityBridge$Flag;

    invoke-direct {p0, v0}, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->hasFlag(Lio/flutter/view/AccessibilityBridge$Flag;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2901
    invoke-interface {p1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2903
    :cond_0
    iget-object v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->childrenInTraversalOrder:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/flutter/view/AccessibilityBridge$SemanticsNode;

    .line 2904
    .local v1, "child":Lio/flutter/view/AccessibilityBridge$SemanticsNode;
    invoke-direct {v1, p1}, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->collectRoutes(Ljava/util/List;)V

    .line 2905
    .end local v1    # "child":Lio/flutter/view/AccessibilityBridge$SemanticsNode;
    goto :goto_0

    .line 2906
    :cond_1
    return-void
.end method

.method private didChangeLabel()Z
    .locals 3

    .line 2623
    iget-object v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->label:Ljava/lang/String;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    iget-object v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->previousLabel:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 2624
    return v1

    .line 2626
    :cond_0
    iget-object v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->label:Ljava/lang/String;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->label:Ljava/lang/String;

    iget-object v2, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->previousLabel:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    :cond_1
    const/4 v1, 0x1

    :cond_2
    return v1
.end method

.method private didScroll()Z
    .locals 2

    .line 2617
    iget v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->scrollPosition:F

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_0

    iget v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->previousScrollPosition:F

    .line 2618
    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_0

    iget v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->previousScrollPosition:F

    iget v1, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->scrollPosition:F

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 2617
    :goto_0
    return v0
.end method

.method private ensureInverseTransform()V
    .locals 3

    .line 2827
    iget-boolean v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->inverseTransformDirty:Z

    if-nez v0, :cond_0

    .line 2828
    return-void

    .line 2830
    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->inverseTransformDirty:Z

    .line 2831
    iget-object v1, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->inverseTransform:[F

    if-nez v1, :cond_1

    .line 2832
    const/16 v1, 0x10

    new-array v1, v1, [F

    iput-object v1, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->inverseTransform:[F

    .line 2834
    :cond_1
    iget-object v1, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->inverseTransform:[F

    iget-object v2, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->hitTestTransform:[F

    invoke-static {v1, v0, v2, v0}, Landroid/opengl/Matrix;->invertM([FI[FI)Z

    move-result v0

    if-nez v0, :cond_2

    .line 2835
    iget-object v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->inverseTransform:[F

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([FF)V

    .line 2837
    :cond_2
    return-void
.end method

.method private getAncestor(Ljava/util/function/Predicate;)Lio/flutter/view/AccessibilityBridge$SemanticsNode;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "Lio/flutter/view/AccessibilityBridge$SemanticsNode;",
            ">;)",
            "Lio/flutter/view/AccessibilityBridge$SemanticsNode;"
        }
    .end annotation

    .line 2565
    .local p1, "tester":Ljava/util/function/Predicate;, "Ljava/util/function/Predicate<Lio/flutter/view/AccessibilityBridge$SemanticsNode;>;"
    iget-object v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->parent:Lio/flutter/view/AccessibilityBridge$SemanticsNode;

    .line 2566
    .local v0, "nextAncestor":Lio/flutter/view/AccessibilityBridge$SemanticsNode;
    :goto_0
    if-eqz v0, :cond_1

    .line 2567
    invoke-interface {p1, v0}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 2568
    return-object v0

    .line 2570
    :cond_0
    iget-object v0, v0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->parent:Lio/flutter/view/AccessibilityBridge$SemanticsNode;

    goto :goto_0

    .line 2572
    :cond_1
    const/4 v1, 0x0

    return-object v1
.end method

.method private getEffectiveLocale()Ljava/lang/String;
    .locals 1

    .line 2934
    iget-object v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->locale:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->locale:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 2935
    iget-object v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->locale:Ljava/lang/String;

    return-object v0

    .line 2937
    :cond_0
    iget-object v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->accessibilityBridge:Lio/flutter/view/AccessibilityBridge;

    invoke-static {v0}, Lio/flutter/view/AccessibilityBridge;->access$7400(Lio/flutter/view/AccessibilityBridge;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private getGlobalRect()Landroid/graphics/Rect;
    .locals 2

    .line 2840
    iget-boolean v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->globalGeometryDirty:Z

    if-eqz v0, :cond_0

    .line 2841
    const-string v0, "AccessibilityBridge"

    const-string v1, "Attempted to getGlobalRect with a dirty geometry."

    invoke-static {v0, v1}, Lio/flutter/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 2843
    :cond_0
    iget-object v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->globalRect:Landroid/graphics/Rect;

    return-object v0
.end method

.method private getHint()Ljava/lang/CharSequence;
    .locals 2

    .line 3049
    new-instance v0, Lio/flutter/view/AccessibilityStringBuilder;

    invoke-direct {v0}, Lio/flutter/view/AccessibilityStringBuilder;-><init>()V

    iget-object v1, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->hint:Ljava/lang/String;

    .line 3050
    invoke-virtual {v0, v1}, Lio/flutter/view/AccessibilityStringBuilder;->addString(Ljava/lang/String;)Lio/flutter/view/AccessibilityStringBuilder;

    move-result-object v0

    iget-object v1, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->hintAttributes:Ljava/util/List;

    .line 3051
    invoke-virtual {v0, v1}, Lio/flutter/view/AccessibilityStringBuilder;->addAttributes(Ljava/util/List;)Lio/flutter/view/AccessibilityStringBuilder;

    move-result-object v0

    .line 3052
    invoke-direct {p0}, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->getEffectiveLocale()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/flutter/view/AccessibilityStringBuilder;->addLocale(Ljava/lang/String;)Lio/flutter/view/AccessibilityStringBuilder;

    move-result-object v0

    .line 3053
    invoke-virtual {v0}, Lio/flutter/view/AccessibilityStringBuilder;->build()Ljava/lang/CharSequence;

    move-result-object v0

    .line 3049
    return-object v0
.end method

.method private getLabel()Ljava/lang/CharSequence;
    .locals 2

    .line 3040
    new-instance v0, Lio/flutter/view/AccessibilityStringBuilder;

    invoke-direct {v0}, Lio/flutter/view/AccessibilityStringBuilder;-><init>()V

    iget-object v1, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->label:Ljava/lang/String;

    .line 3041
    invoke-virtual {v0, v1}, Lio/flutter/view/AccessibilityStringBuilder;->addString(Ljava/lang/String;)Lio/flutter/view/AccessibilityStringBuilder;

    move-result-object v0

    iget-object v1, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->labelAttributes:Ljava/util/List;

    .line 3042
    invoke-virtual {v0, v1}, Lio/flutter/view/AccessibilityStringBuilder;->addAttributes(Ljava/util/List;)Lio/flutter/view/AccessibilityStringBuilder;

    move-result-object v0

    iget-object v1, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->linkUrl:Ljava/lang/String;

    .line 3043
    invoke-virtual {v0, v1}, Lio/flutter/view/AccessibilityStringBuilder;->addUrl(Ljava/lang/String;)Lio/flutter/view/AccessibilityStringBuilder;

    move-result-object v0

    .line 3044
    invoke-direct {p0}, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->getEffectiveLocale()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/flutter/view/AccessibilityStringBuilder;->addLocale(Ljava/lang/String;)Lio/flutter/view/AccessibilityStringBuilder;

    move-result-object v0

    .line 3045
    invoke-virtual {v0}, Lio/flutter/view/AccessibilityStringBuilder;->build()Ljava/lang/CharSequence;

    move-result-object v0

    .line 3040
    return-object v0
.end method

.method private getRouteName()Ljava/lang/String;
    .locals 4

    .line 2911
    sget-object v0, Lio/flutter/view/AccessibilityBridge$Flag;->NAMES_ROUTE:Lio/flutter/view/AccessibilityBridge$Flag;

    invoke-direct {p0, v0}, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->hasFlag(Lio/flutter/view/AccessibilityBridge$Flag;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2912
    iget-object v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->label:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->label:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 2913
    iget-object v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->label:Ljava/lang/String;

    return-object v0

    .line 2916
    :cond_0
    iget-object v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->childrenInTraversalOrder:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/flutter/view/AccessibilityBridge$SemanticsNode;

    .line 2917
    .local v1, "child":Lio/flutter/view/AccessibilityBridge$SemanticsNode;
    invoke-direct {v1}, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->getRouteName()Ljava/lang/String;

    move-result-object v2

    .line 2918
    .local v2, "newName":Ljava/lang/String;
    if-eqz v2, :cond_1

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1

    .line 2919
    return-object v2

    .line 2921
    .end local v1    # "child":Lio/flutter/view/AccessibilityBridge$SemanticsNode;
    .end local v2    # "newName":Ljava/lang/String;
    :cond_1
    goto :goto_0

    .line 2922
    :cond_2
    const/4 v0, 0x0

    return-object v0
.end method

.method private getStringAttributesFromBuffer(Ljava/nio/ByteBuffer;[Ljava/nio/ByteBuffer;)Ljava/util/List;
    .locals 10
    .param p1, "buffer"    # Ljava/nio/ByteBuffer;
    .param p2, "stringAttributeArgs"    # [Ljava/nio/ByteBuffer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/nio/ByteBuffer;",
            "[",
            "Ljava/nio/ByteBuffer;",
            ")",
            "Ljava/util/List<",
            "Lio/flutter/view/AccessibilityStringBuilder$StringAttribute;",
            ">;"
        }
    .end annotation

    .line 2786
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    .line 2787
    .local v0, "attributesCount":I
    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 2788
    const/4 v1, 0x0

    return-object v1

    .line 2790
    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 2791
    .local v1, "result":Ljava/util/List;, "Ljava/util/List<Lio/flutter/view/AccessibilityStringBuilder$StringAttribute;>;"
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-ge v2, v0, :cond_1

    .line 2792
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v3

    .line 2793
    .local v3, "start":I
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v4

    .line 2794
    .local v4, "end":I
    invoke-static {}, Lio/flutter/view/AccessibilityStringBuilder$StringAttributeType;->values()[Lio/flutter/view/AccessibilityStringBuilder$StringAttributeType;

    move-result-object v5

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v6

    aget-object v5, v5, v6

    .line 2795
    .local v5, "type":Lio/flutter/view/AccessibilityStringBuilder$StringAttributeType;
    sget-object v6, Lio/flutter/view/AccessibilityBridge$5;->$SwitchMap$io$flutter$view$AccessibilityStringBuilder$StringAttributeType:[I

    invoke-virtual {v5}, Lio/flutter/view/AccessibilityStringBuilder$StringAttributeType;->ordinal()I

    move-result v7

    aget v6, v6, v7

    packed-switch v6, :pswitch_data_0

    goto :goto_1

    .line 2809
    :pswitch_0
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v6

    .line 2810
    .local v6, "argsIndex":I
    aget-object v7, p2, v6

    .line 2811
    .local v7, "args":Ljava/nio/ByteBuffer;
    new-instance v8, Lio/flutter/view/AccessibilityStringBuilder$LocaleStringAttribute;

    invoke-direct {v8}, Lio/flutter/view/AccessibilityStringBuilder$LocaleStringAttribute;-><init>()V

    .line 2812
    .local v8, "attribute":Lio/flutter/view/AccessibilityStringBuilder$LocaleStringAttribute;
    iput v3, v8, Lio/flutter/view/AccessibilityStringBuilder$LocaleStringAttribute;->start:I

    .line 2813
    iput v4, v8, Lio/flutter/view/AccessibilityStringBuilder$LocaleStringAttribute;->end:I

    .line 2814
    iput-object v5, v8, Lio/flutter/view/AccessibilityStringBuilder$LocaleStringAttribute;->type:Lio/flutter/view/AccessibilityStringBuilder$StringAttributeType;

    .line 2815
    sget-object v9, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v9, v7}, Ljava/nio/charset/Charset;->decode(Ljava/nio/ByteBuffer;)Ljava/nio/CharBuffer;

    move-result-object v9

    invoke-virtual {v9}, Ljava/nio/CharBuffer;->toString()Ljava/lang/String;

    move-result-object v9

    iput-object v9, v8, Lio/flutter/view/AccessibilityStringBuilder$LocaleStringAttribute;->locale:Ljava/lang/String;

    .line 2816
    invoke-interface {v1, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2817
    goto :goto_1

    .line 2799
    .end local v6    # "argsIndex":I
    .end local v7    # "args":Ljava/nio/ByteBuffer;
    .end local v8    # "attribute":Lio/flutter/view/AccessibilityStringBuilder$LocaleStringAttribute;
    :pswitch_1
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    .line 2800
    new-instance v6, Lio/flutter/view/AccessibilityStringBuilder$SpellOutStringAttribute;

    invoke-direct {v6}, Lio/flutter/view/AccessibilityStringBuilder$SpellOutStringAttribute;-><init>()V

    .line 2801
    .local v6, "attribute":Lio/flutter/view/AccessibilityStringBuilder$SpellOutStringAttribute;
    iput v3, v6, Lio/flutter/view/AccessibilityStringBuilder$SpellOutStringAttribute;->start:I

    .line 2802
    iput v4, v6, Lio/flutter/view/AccessibilityStringBuilder$SpellOutStringAttribute;->end:I

    .line 2803
    iput-object v5, v6, Lio/flutter/view/AccessibilityStringBuilder$SpellOutStringAttribute;->type:Lio/flutter/view/AccessibilityStringBuilder$StringAttributeType;

    .line 2804
    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2805
    nop

    .line 2791
    .end local v3    # "start":I
    .end local v4    # "end":I
    .end local v5    # "type":Lio/flutter/view/AccessibilityStringBuilder$StringAttributeType;
    .end local v6    # "attribute":Lio/flutter/view/AccessibilityStringBuilder$SpellOutStringAttribute;
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 2823
    .end local v2    # "i":I
    :cond_1
    return-object v1

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private getTextFieldHint()Ljava/lang/CharSequence;
    .locals 10

    .line 3072
    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/CharSequence;

    invoke-direct {p0}, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->getLabel()Ljava/lang/CharSequence;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-direct {p0}, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->getHint()Ljava/lang/CharSequence;

    move-result-object v2

    const/4 v4, 0x1

    aput-object v2, v1, v4

    .line 3073
    .local v1, "array":[Ljava/lang/CharSequence;
    const/4 v2, 0x0

    .line 3074
    .local v2, "result":Ljava/lang/CharSequence;
    array-length v5, v1

    move v6, v3

    :goto_0
    if-ge v6, v5, :cond_3

    aget-object v7, v1, v6

    .line 3075
    .local v7, "word":Ljava/lang/CharSequence;
    if-eqz v7, :cond_2

    invoke-interface {v7}, Ljava/lang/CharSequence;->length()I

    move-result v8

    if-lez v8, :cond_2

    .line 3076
    if-eqz v2, :cond_1

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v8

    if-nez v8, :cond_0

    goto :goto_1

    .line 3079
    :cond_0
    const/4 v8, 0x3

    new-array v8, v8, [Ljava/lang/CharSequence;

    aput-object v2, v8, v3

    const-string v9, ", "

    aput-object v9, v8, v4

    aput-object v7, v8, v0

    invoke-static {v8}, Landroid/text/TextUtils;->concat([Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v2

    goto :goto_2

    .line 3077
    :cond_1
    :goto_1
    move-object v2, v7

    .line 3074
    .end local v7    # "word":Ljava/lang/CharSequence;
    :cond_2
    :goto_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 3083
    :cond_3
    return-object v2
.end method

.method private getValue()Ljava/lang/CharSequence;
    .locals 2

    .line 3032
    new-instance v0, Lio/flutter/view/AccessibilityStringBuilder;

    invoke-direct {v0}, Lio/flutter/view/AccessibilityStringBuilder;-><init>()V

    iget-object v1, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->value:Ljava/lang/String;

    .line 3033
    invoke-virtual {v0, v1}, Lio/flutter/view/AccessibilityStringBuilder;->addString(Ljava/lang/String;)Lio/flutter/view/AccessibilityStringBuilder;

    move-result-object v0

    iget-object v1, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->valueAttributes:Ljava/util/List;

    .line 3034
    invoke-virtual {v0, v1}, Lio/flutter/view/AccessibilityStringBuilder;->addAttributes(Ljava/util/List;)Lio/flutter/view/AccessibilityStringBuilder;

    move-result-object v0

    .line 3035
    invoke-direct {p0}, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->getEffectiveLocale()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/flutter/view/AccessibilityStringBuilder;->addLocale(Ljava/lang/String;)Lio/flutter/view/AccessibilityStringBuilder;

    move-result-object v0

    .line 3036
    invoke-virtual {v0}, Lio/flutter/view/AccessibilityStringBuilder;->build()Ljava/lang/CharSequence;

    move-result-object v0

    .line 3032
    return-object v0
.end method

.method private getValueLabelHint()Ljava/lang/CharSequence;
    .locals 11

    .line 3057
    const/4 v0, 0x3

    new-array v1, v0, [Ljava/lang/CharSequence;

    invoke-direct {p0}, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->getValue()Ljava/lang/CharSequence;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-direct {p0}, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->getLabel()Ljava/lang/CharSequence;

    move-result-object v2

    const/4 v4, 0x1

    aput-object v2, v1, v4

    invoke-direct {p0}, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->getHint()Ljava/lang/CharSequence;

    move-result-object v2

    const/4 v5, 0x2

    aput-object v2, v1, v5

    .line 3058
    .local v1, "array":[Ljava/lang/CharSequence;
    const/4 v2, 0x0

    .line 3059
    .local v2, "result":Ljava/lang/CharSequence;
    array-length v6, v1

    move v7, v3

    :goto_0
    if-ge v7, v6, :cond_3

    aget-object v8, v1, v7

    .line 3060
    .local v8, "word":Ljava/lang/CharSequence;
    if-eqz v8, :cond_2

    invoke-interface {v8}, Ljava/lang/CharSequence;->length()I

    move-result v9

    if-lez v9, :cond_2

    .line 3061
    if-eqz v2, :cond_1

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v9

    if-nez v9, :cond_0

    goto :goto_1

    .line 3064
    :cond_0
    new-array v9, v0, [Ljava/lang/CharSequence;

    aput-object v2, v9, v3

    const-string v10, ", "

    aput-object v10, v9, v4

    aput-object v8, v9, v5

    invoke-static {v9}, Landroid/text/TextUtils;->concat([Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v2

    goto :goto_2

    .line 3062
    :cond_1
    :goto_1
    move-object v2, v8

    .line 3059
    .end local v8    # "word":Ljava/lang/CharSequence;
    :cond_2
    :goto_2
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 3068
    :cond_3
    return-object v2
.end method

.method private hadAction(Lio/flutter/view/AccessibilityBridge$Action;)Z
    .locals 2
    .param p1, "action"    # Lio/flutter/view/AccessibilityBridge$Action;

    .line 2590
    iget v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->previousActions:I

    iget v1, p1, Lio/flutter/view/AccessibilityBridge$Action;->value:I

    and-int/2addr v0, v1

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private hadFlag(Lio/flutter/view/AccessibilityBridge$Flag;)Z
    .locals 4
    .param p1, "flag"    # Lio/flutter/view/AccessibilityBridge$Flag;

    .line 2598
    iget-boolean v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->hadPreviousConfig:Z

    if-nez v0, :cond_0

    .line 2599
    const-string v0, "AccessibilityBridge"

    const-string v1, "Attempted to check hadFlag but had no previous config."

    invoke-static {v0, v1}, Lio/flutter/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 2601
    :cond_0
    iget-wide v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->previousFlags:J

    iget v2, p1, Lio/flutter/view/AccessibilityBridge$Flag;->value:I

    int-to-long v2, v2

    and-long/2addr v0, v2

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private hasAction(Lio/flutter/view/AccessibilityBridge$Action;)Z
    .locals 2
    .param p1, "action"    # Lio/flutter/view/AccessibilityBridge$Action;

    .line 2582
    iget v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->actions:I

    iget v1, p1, Lio/flutter/view/AccessibilityBridge$Action;->value:I

    and-int/2addr v0, v1

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private hasFlag(Lio/flutter/view/AccessibilityBridge$Flag;)Z
    .locals 4
    .param p1, "flag"    # Lio/flutter/view/AccessibilityBridge$Flag;

    .line 2594
    iget-wide v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->flags:J

    iget v2, p1, Lio/flutter/view/AccessibilityBridge$Flag;->value:I

    int-to-long v2, v2

    and-long/2addr v0, v2

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private hitTest([FZ)Lio/flutter/view/AccessibilityBridge$SemanticsNode;
    .locals 16
    .param p1, "point"    # [F
    .param p2, "stopAtPlatformView"    # Z

    .line 2855
    move-object/from16 v0, p0

    move/from16 v1, p2

    const/4 v2, 0x3

    aget v2, p1, v2

    .line 2856
    .local v2, "w":F
    const/4 v3, 0x0

    aget v4, p1, v3

    div-float/2addr v4, v2

    .line 2857
    .local v4, "x":F
    const/4 v5, 0x1

    aget v6, p1, v5

    div-float/2addr v6, v2

    .line 2858
    .local v6, "y":F
    iget v7, v0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->left:F

    cmpg-float v7, v4, v7

    const/4 v8, 0x0

    if-ltz v7, :cond_7

    iget v7, v0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->right:F

    cmpl-float v7, v4, v7

    if-gez v7, :cond_7

    iget v7, v0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->top:F

    cmpg-float v7, v6, v7

    if-ltz v7, :cond_7

    iget v7, v0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->bottom:F

    cmpl-float v7, v6, v7

    if-ltz v7, :cond_0

    goto :goto_1

    .line 2859
    :cond_0
    const/4 v7, 0x4

    new-array v9, v7, [F

    .line 2860
    .local v9, "transformedPoint":[F
    iget-object v7, v0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->childrenInHitTestOrder:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_3

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    move-object v15, v10

    check-cast v15, Lio/flutter/view/AccessibilityBridge$SemanticsNode;

    .line 2861
    .local v15, "child":Lio/flutter/view/AccessibilityBridge$SemanticsNode;
    sget-object v10, Lio/flutter/view/AccessibilityBridge$Flag;->IS_HIDDEN:Lio/flutter/view/AccessibilityBridge$Flag;

    invoke-direct {v15, v10}, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->hasFlag(Lio/flutter/view/AccessibilityBridge$Flag;)Z

    move-result v10

    if-eqz v10, :cond_1

    .line 2862
    goto :goto_0

    .line 2864
    :cond_1
    invoke-direct {v15}, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->ensureInverseTransform()V

    .line 2865
    iget-object v11, v15, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->inverseTransform:[F

    const/4 v12, 0x0

    const/4 v14, 0x0

    const/4 v10, 0x0

    move-object/from16 v13, p1

    invoke-static/range {v9 .. v14}, Landroid/opengl/Matrix;->multiplyMV([FI[FI[FI)V

    .line 2866
    invoke-direct {v15, v9, v1}, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->hitTest([FZ)Lio/flutter/view/AccessibilityBridge$SemanticsNode;

    move-result-object v10

    .line 2867
    .local v10, "result":Lio/flutter/view/AccessibilityBridge$SemanticsNode;
    if-eqz v10, :cond_2

    .line 2868
    return-object v10

    .line 2870
    .end local v10    # "result":Lio/flutter/view/AccessibilityBridge$SemanticsNode;
    .end local v15    # "child":Lio/flutter/view/AccessibilityBridge$SemanticsNode;
    :cond_2
    goto :goto_0

    .line 2871
    :cond_3
    if-eqz v1, :cond_4

    iget v7, v0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->platformViewId:I

    const/4 v10, -0x1

    if-eq v7, v10, :cond_4

    move v3, v5

    .line 2872
    .local v3, "foundPlatformView":Z
    :cond_4
    invoke-direct {v0}, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->isFocusable()Z

    move-result v5

    if-nez v5, :cond_5

    if-eqz v3, :cond_6

    :cond_5
    move-object v8, v0

    :cond_6
    return-object v8

    .line 2858
    .end local v3    # "foundPlatformView":Z
    .end local v9    # "transformedPoint":[F
    :cond_7
    :goto_1
    return-object v8
.end method

.method private isFocusable()Z
    .locals 7

    .line 2880
    sget-object v0, Lio/flutter/view/AccessibilityBridge$Flag;->SCOPES_ROUTE:Lio/flutter/view/AccessibilityBridge$Flag;

    invoke-direct {p0, v0}, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->hasFlag(Lio/flutter/view/AccessibilityBridge$Flag;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 2881
    return v1

    .line 2883
    :cond_0
    sget-object v0, Lio/flutter/view/AccessibilityBridge$Flag;->IS_FOCUSABLE:Lio/flutter/view/AccessibilityBridge$Flag;

    invoke-direct {p0, v0}, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->hasFlag(Lio/flutter/view/AccessibilityBridge$Flag;)Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    .line 2884
    return v2

    .line 2886
    :cond_1
    sget-object v0, Lio/flutter/view/AccessibilityBridge$Flag;->IS_ACCESSIBILITY_FOCUS_BLOCKED:Lio/flutter/view/AccessibilityBridge$Flag;

    invoke-direct {p0, v0}, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->hasFlag(Lio/flutter/view/AccessibilityBridge$Flag;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 2887
    return v1

    .line 2892
    :cond_2
    iget v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->actions:I

    invoke-static {}, Lio/flutter/view/AccessibilityBridge;->access$7200()I

    move-result v3

    not-int v3, v3

    and-int/2addr v0, v3

    if-nez v0, :cond_6

    iget-wide v3, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->flags:J

    .line 2893
    invoke-static {}, Lio/flutter/view/AccessibilityBridge;->access$7300()I

    move-result v0

    int-to-long v5, v0

    and-long/2addr v3, v5

    const-wide/16 v5, 0x0

    cmp-long v0, v3, v5

    if-nez v0, :cond_6

    iget-object v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->label:Ljava/lang/String;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->label:Ljava/lang/String;

    .line 2894
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_6

    :cond_3
    iget-object v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->value:Ljava/lang/String;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->value:Ljava/lang/String;

    .line 2895
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_6

    :cond_4
    iget-object v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->hint:Ljava/lang/String;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->hint:Ljava/lang/String;

    .line 2896
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_5

    goto :goto_0

    :cond_5
    goto :goto_1

    :cond_6
    :goto_0
    move v1, v2

    .line 2892
    :goto_1
    return v1
.end method

.method private log(Ljava/lang/String;Z)V
    .locals 4
    .param p1, "indent"    # Ljava/lang/String;
    .param p2, "recursive"    # Z

    .line 2631
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "SemanticsNode id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->id:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " identifier="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->identifier:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " label="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->label:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " actions="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->actions:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " flags="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->flags:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "  +-- headingLevel="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->headingLevel:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "  +-- textDirection="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->textDirection:Lio/flutter/view/AccessibilityBridge$TextDirection;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "  +-- rect.ltrb=("

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->left:F

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v3, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->top:F

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v3, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->right:F

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->bottom:F

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ")\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "  +-- transform="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->transform:[F

    .line 2665
    invoke-static {v2}, Ljava/util/Arrays;->toString([F)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2631
    const-string v1, "AccessibilityBridge"

    invoke-static {v1, v0}, Lio/flutter/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 2667
    if-eqz p2, :cond_0

    .line 2668
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2669
    .local v0, "childIndent":Ljava/lang/String;
    iget-object v1, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->childrenInTraversalOrder:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/flutter/view/AccessibilityBridge$SemanticsNode;

    .line 2670
    .local v2, "child":Lio/flutter/view/AccessibilityBridge$SemanticsNode;
    const/4 v3, 0x1

    invoke-direct {v2, v0, v3}, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->log(Ljava/lang/String;Z)V

    .line 2671
    .end local v2    # "child":Lio/flutter/view/AccessibilityBridge$SemanticsNode;
    goto :goto_0

    .line 2674
    .end local v0    # "childIndent":Ljava/lang/String;
    :cond_0
    return-void
.end method

.method private max(FFFF)F
    .locals 1
    .param p1, "a"    # F
    .param p2, "b"    # F
    .param p3, "c"    # F
    .param p4, "d"    # F

    .line 3028
    invoke-static {p3, p4}, Ljava/lang/Math;->max(FF)F

    move-result v0

    invoke-static {p2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    invoke-static {p1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    return v0
.end method

.method private min(FFFF)F
    .locals 1
    .param p1, "a"    # F
    .param p2, "b"    # F
    .param p3, "c"    # F
    .param p4, "d"    # F

    .line 3024
    invoke-static {p3, p4}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {p2, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {p1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    return v0
.end method

.method private static nullableHasAncestor(Lio/flutter/view/AccessibilityBridge$SemanticsNode;Ljava/util/function/Predicate;)Z
    .locals 1
    .param p0, "target"    # Lio/flutter/view/AccessibilityBridge$SemanticsNode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/flutter/view/AccessibilityBridge$SemanticsNode;",
            "Ljava/util/function/Predicate<",
            "Lio/flutter/view/AccessibilityBridge$SemanticsNode;",
            ">;)Z"
        }
    .end annotation

    .line 2460
    .local p1, "tester":Ljava/util/function/Predicate;, "Ljava/util/function/Predicate<Lio/flutter/view/AccessibilityBridge$SemanticsNode;>;"
    if-eqz p0, :cond_0

    invoke-direct {p0, p1}, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->getAncestor(Ljava/util/function/Predicate;)Lio/flutter/view/AccessibilityBridge$SemanticsNode;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private shouldBeTreatedAsButton()Z
    .locals 1

    .line 2605
    sget-object v0, Lio/flutter/view/AccessibilityBridge$Flag;->IS_BUTTON:Lio/flutter/view/AccessibilityBridge$Flag;

    invoke-direct {p0, v0}, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->hasFlag(Lio/flutter/view/AccessibilityBridge$Flag;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2606
    const/4 v0, 0x1

    return v0

    .line 2608
    :cond_0
    iget-object v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->linkUrl:Ljava/lang/String;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->linkUrl:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 2610
    const/4 v0, 0x0

    return v0

    .line 2613
    :cond_1
    sget-object v0, Lio/flutter/view/AccessibilityBridge$Flag;->IS_LINK:Lio/flutter/view/AccessibilityBridge$Flag;

    invoke-direct {p0, v0}, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->hasFlag(Lio/flutter/view/AccessibilityBridge$Flag;)Z

    move-result v0

    return v0
.end method

.method private transformPoint([F[F[F)V
    .locals 6
    .param p1, "result"    # [F
    .param p2, "transform"    # [F
    .param p3, "point"    # [F

    .line 3015
    const/4 v3, 0x0

    const/4 v5, 0x0

    const/4 v1, 0x0

    move-object v0, p1

    move-object v2, p2

    move-object v4, p3

    .end local p1    # "result":[F
    .end local p2    # "transform":[F
    .end local p3    # "point":[F
    .local v0, "result":[F
    .local v2, "transform":[F
    .local v4, "point":[F
    invoke-static/range {v0 .. v5}, Landroid/opengl/Matrix;->multiplyMV([FI[FI[FI)V

    .line 3016
    const/4 p1, 0x3

    aget p2, v0, p1

    .line 3017
    .local p2, "w":F
    const/4 p3, 0x0

    aget v1, v0, p3

    div-float/2addr v1, p2

    aput v1, v0, p3

    .line 3018
    const/4 p3, 0x1

    aget v1, v0, p3

    div-float/2addr v1, p2

    aput v1, v0, p3

    .line 3019
    const/4 p3, 0x2

    aget v1, v0, p3

    div-float/2addr v1, p2

    aput v1, v0, p3

    .line 3020
    const/4 p3, 0x0

    aput p3, v0, p1

    .line 3021
    return-void
.end method

.method private updateRecursively([FLjava/util/Set;Z)V
    .locals 18
    .param p1, "ancestorTransform"    # [F
    .param p3, "forceUpdate"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([F",
            "Ljava/util/Set<",
            "Lio/flutter/view/AccessibilityBridge$SemanticsNode;",
            ">;Z)V"
        }
    .end annotation

    .line 2942
    .local p2, "visitedObjects":Ljava/util/Set;, "Ljava/util/Set<Lio/flutter/view/AccessibilityBridge$SemanticsNode;>;"
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    invoke-interface {v1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 2944
    iget-boolean v2, v0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->globalGeometryDirty:Z

    if-eqz v2, :cond_0

    .line 2945
    const/4 v2, 0x1

    .end local p3    # "forceUpdate":Z
    .local v2, "forceUpdate":Z
    goto :goto_0

    .line 2944
    .end local v2    # "forceUpdate":Z
    .restart local p3    # "forceUpdate":Z
    :cond_0
    move/from16 v2, p3

    .line 2948
    .end local p3    # "forceUpdate":Z
    .restart local v2    # "forceUpdate":Z
    :goto_0
    const-string v3, "AccessibilityBridge"

    if-eqz v2, :cond_4

    .line 2949
    iget-object v4, v0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->globalTransform:[F

    const/16 v5, 0x10

    if-nez v4, :cond_1

    .line 2950
    new-array v4, v5, [F

    iput-object v4, v0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->globalTransform:[F

    .line 2952
    :cond_1
    iget-object v4, v0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->transform:[F

    const/4 v6, 0x1

    if-nez v4, :cond_2

    .line 2954
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "transform has not been initialized for id = "

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v7, v0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->id:I

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lio/flutter/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 2955
    iget-object v4, v0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->accessibilityBridge:Lio/flutter/view/AccessibilityBridge;

    invoke-static {v4}, Lio/flutter/view/AccessibilityBridge;->access$7500(Lio/flutter/view/AccessibilityBridge;)Lio/flutter/view/AccessibilityBridge$SemanticsNode;

    move-result-object v4

    const-string v7, "Semantics tree:"

    invoke-direct {v4, v7, v6}, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->log(Ljava/lang/String;Z)V

    .line 2957
    new-array v4, v5, [F

    iput-object v4, v0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->transform:[F

    .line 2959
    :cond_2
    iget-object v7, v0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->globalTransform:[F

    iget-object v11, v0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->transform:[F

    const/4 v12, 0x0

    const/4 v8, 0x0

    const/4 v10, 0x0

    move-object/from16 v9, p1

    invoke-static/range {v7 .. v12}, Landroid/opengl/Matrix;->multiplyMM([FI[FI[FI)V

    .line 2961
    const/4 v4, 0x4

    new-array v5, v4, [F

    .line 2962
    .local v5, "sample":[F
    const/4 v7, 0x2

    const/4 v8, 0x0

    aput v8, v5, v7

    .line 2963
    const/4 v7, 0x3

    const/high16 v8, 0x3f800000    # 1.0f

    aput v8, v5, v7

    .line 2965
    new-array v7, v4, [F

    .line 2966
    .local v7, "point1":[F
    new-array v8, v4, [F

    .line 2967
    .local v8, "point2":[F
    new-array v9, v4, [F

    .line 2968
    .local v9, "point3":[F
    new-array v4, v4, [F

    .line 2970
    .local v4, "point4":[F
    iget v10, v0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->left:F

    const/4 v11, 0x0

    aput v10, v5, v11

    .line 2971
    iget v10, v0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->top:F

    aput v10, v5, v6

    .line 2972
    iget-object v10, v0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->globalTransform:[F

    invoke-direct {v0, v7, v10, v5}, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->transformPoint([F[F[F)V

    .line 2974
    iget v10, v0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->right:F

    aput v10, v5, v11

    .line 2975
    iget v10, v0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->top:F

    aput v10, v5, v6

    .line 2976
    iget-object v10, v0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->globalTransform:[F

    invoke-direct {v0, v8, v10, v5}, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->transformPoint([F[F[F)V

    .line 2978
    iget v10, v0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->right:F

    aput v10, v5, v11

    .line 2979
    iget v10, v0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->bottom:F

    aput v10, v5, v6

    .line 2980
    iget-object v10, v0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->globalTransform:[F

    invoke-direct {v0, v9, v10, v5}, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->transformPoint([F[F[F)V

    .line 2982
    iget v10, v0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->left:F

    aput v10, v5, v11

    .line 2983
    iget v10, v0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->bottom:F

    aput v10, v5, v6

    .line 2984
    iget-object v10, v0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->globalTransform:[F

    invoke-direct {v0, v4, v10, v5}, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->transformPoint([F[F[F)V

    .line 2986
    iget-object v10, v0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->globalRect:Landroid/graphics/Rect;

    if-nez v10, :cond_3

    new-instance v10, Landroid/graphics/Rect;

    invoke-direct {v10}, Landroid/graphics/Rect;-><init>()V

    iput-object v10, v0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->globalRect:Landroid/graphics/Rect;

    .line 2988
    :cond_3
    iget-object v10, v0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->globalRect:Landroid/graphics/Rect;

    aget v12, v7, v11

    aget v13, v8, v11

    aget v14, v9, v11

    aget v15, v4, v11

    .line 2989
    invoke-direct {v0, v12, v13, v14, v15}, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->min(FFFF)F

    move-result v12

    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v12

    aget v13, v7, v6

    aget v14, v8, v6

    aget v15, v9, v6

    move/from16 p3, v6

    aget v6, v4, p3

    .line 2990
    invoke-direct {v0, v13, v14, v15, v6}, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->min(FFFF)F

    move-result v6

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    aget v13, v7, v11

    aget v14, v8, v11

    aget v15, v9, v11

    move/from16 v16, v11

    aget v11, v4, v16

    .line 2991
    invoke-direct {v0, v13, v14, v15, v11}, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->max(FFFF)F

    move-result v11

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v11

    aget v13, v7, p3

    aget v14, v8, p3

    aget v15, v9, p3

    move-object/from16 v17, v4

    .end local v4    # "point4":[F
    .local v17, "point4":[F
    aget v4, v17, p3

    .line 2992
    invoke-direct {v0, v13, v14, v15, v4}, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->max(FFFF)F

    move-result v4

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    .line 2988
    invoke-virtual {v10, v12, v6, v11, v4}, Landroid/graphics/Rect;->set(IIII)V

    .line 2994
    move/from16 v4, v16

    iput-boolean v4, v0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->globalGeometryDirty:Z

    .line 2998
    .end local v5    # "sample":[F
    .end local v7    # "point1":[F
    .end local v8    # "point2":[F
    .end local v9    # "point3":[F
    .end local v17    # "point4":[F
    :cond_4
    iget-object v4, v0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->globalTransform:[F

    if-nez v4, :cond_5

    .line 2999
    const-string v4, "Expected globalTransform to not be null."

    invoke-static {v3, v4}, Lio/flutter/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 3001
    :cond_5
    iget-object v4, v0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->globalRect:Landroid/graphics/Rect;

    if-nez v4, :cond_6

    .line 3002
    const-string v4, "Expected globalRect to not be null."

    invoke-static {v3, v4}, Lio/flutter/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 3006
    :cond_6
    const/4 v3, -0x1

    .line 3007
    .local v3, "previousNodeId":I
    iget-object v4, v0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->childrenInTraversalOrder:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_7

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lio/flutter/view/AccessibilityBridge$SemanticsNode;

    .line 3008
    .local v5, "child":Lio/flutter/view/AccessibilityBridge$SemanticsNode;
    iput v3, v5, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->previousNodeId:I

    .line 3009
    iget v3, v5, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->id:I

    .line 3010
    iget-object v6, v0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->globalTransform:[F

    invoke-direct {v5, v6, v1, v2}, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->updateRecursively([FLjava/util/Set;Z)V

    .line 3011
    .end local v5    # "child":Lio/flutter/view/AccessibilityBridge$SemanticsNode;
    goto :goto_1

    .line 3012
    :cond_7
    return-void
.end method

.method private updateWith(Ljava/nio/ByteBuffer;[Ljava/lang/String;[Ljava/nio/ByteBuffer;)V
    .locals 7
    .param p1, "buffer"    # Ljava/nio/ByteBuffer;
    .param p2, "strings"    # [Ljava/lang/String;
    .param p3, "stringAttributeArgs"    # [Ljava/nio/ByteBuffer;

    .line 2680
    const/4 v0, 0x1

    iput-boolean v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->hadPreviousConfig:Z

    .line 2681
    iget-object v1, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->value:Ljava/lang/String;

    iput-object v1, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->previousValue:Ljava/lang/String;

    .line 2682
    iget-object v1, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->label:Ljava/lang/String;

    iput-object v1, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->previousLabel:Ljava/lang/String;

    .line 2683
    iget-wide v1, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->flags:J

    iput-wide v1, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->previousFlags:J

    .line 2684
    iget v1, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->actions:I

    iput v1, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->previousActions:I

    .line 2685
    iget v1, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->textSelectionBase:I

    iput v1, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->previousTextSelectionBase:I

    .line 2686
    iget v1, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->textSelectionExtent:I

    iput v1, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->previousTextSelectionExtent:I

    .line 2687
    iget v1, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->scrollPosition:F

    iput v1, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->previousScrollPosition:F

    .line 2688
    iget v1, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->scrollExtentMax:F

    iput v1, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->previousScrollExtentMax:F

    .line 2689
    iget v1, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->scrollExtentMin:F

    iput v1, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->previousScrollExtentMin:F

    .line 2691
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getLong()J

    move-result-wide v1

    iput-wide v1, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->flags:J

    .line 2692
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    iput v1, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->actions:I

    .line 2693
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    iput v1, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->maxValueLength:I

    .line 2694
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    iput v1, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->currentValueLength:I

    .line 2695
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    iput v1, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->textSelectionBase:I

    .line 2696
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    iput v1, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->textSelectionExtent:I

    .line 2697
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    iput v1, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->platformViewId:I

    .line 2698
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    iput v1, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->scrollChildren:I

    .line 2699
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    iput v1, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->scrollIndex:I

    .line 2700
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    iput v1, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->traversalParent:I

    .line 2701
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getFloat()F

    move-result v1

    iput v1, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->scrollPosition:F

    .line 2702
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getFloat()F

    move-result v1

    iput v1, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->scrollExtentMax:F

    .line 2703
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getFloat()F

    move-result v1

    iput v1, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->scrollExtentMin:F

    .line 2705
    invoke-static {p1, p2}, Lio/flutter/view/AccessibilityBridge;->access$6800(Ljava/nio/ByteBuffer;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->identifier:Ljava/lang/String;

    .line 2707
    invoke-static {p1, p2}, Lio/flutter/view/AccessibilityBridge;->access$6800(Ljava/nio/ByteBuffer;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->label:Ljava/lang/String;

    .line 2708
    invoke-direct {p0, p1, p3}, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->getStringAttributesFromBuffer(Ljava/nio/ByteBuffer;[Ljava/nio/ByteBuffer;)Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->labelAttributes:Ljava/util/List;

    .line 2710
    invoke-static {p1, p2}, Lio/flutter/view/AccessibilityBridge;->access$6800(Ljava/nio/ByteBuffer;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->value:Ljava/lang/String;

    .line 2711
    invoke-direct {p0, p1, p3}, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->getStringAttributesFromBuffer(Ljava/nio/ByteBuffer;[Ljava/nio/ByteBuffer;)Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->valueAttributes:Ljava/util/List;

    .line 2713
    invoke-static {p1, p2}, Lio/flutter/view/AccessibilityBridge;->access$6800(Ljava/nio/ByteBuffer;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->increasedValue:Ljava/lang/String;

    .line 2714
    invoke-direct {p0, p1, p3}, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->getStringAttributesFromBuffer(Ljava/nio/ByteBuffer;[Ljava/nio/ByteBuffer;)Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->increasedValueAttributes:Ljava/util/List;

    .line 2716
    invoke-static {p1, p2}, Lio/flutter/view/AccessibilityBridge;->access$6800(Ljava/nio/ByteBuffer;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->decreasedValue:Ljava/lang/String;

    .line 2717
    invoke-direct {p0, p1, p3}, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->getStringAttributesFromBuffer(Ljava/nio/ByteBuffer;[Ljava/nio/ByteBuffer;)Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->decreasedValueAttributes:Ljava/util/List;

    .line 2719
    invoke-static {p1, p2}, Lio/flutter/view/AccessibilityBridge;->access$6800(Ljava/nio/ByteBuffer;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->hint:Ljava/lang/String;

    .line 2720
    invoke-direct {p0, p1, p3}, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->getStringAttributesFromBuffer(Ljava/nio/ByteBuffer;[Ljava/nio/ByteBuffer;)Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->hintAttributes:Ljava/util/List;

    .line 2722
    invoke-static {p1, p2}, Lio/flutter/view/AccessibilityBridge;->access$6800(Ljava/nio/ByteBuffer;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->tooltip:Ljava/lang/String;

    .line 2723
    invoke-static {p1, p2}, Lio/flutter/view/AccessibilityBridge;->access$6800(Ljava/nio/ByteBuffer;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->linkUrl:Ljava/lang/String;

    .line 2724
    invoke-static {p1, p2}, Lio/flutter/view/AccessibilityBridge;->access$6800(Ljava/nio/ByteBuffer;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->locale:Ljava/lang/String;

    .line 2726
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    iput v1, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->headingLevel:I

    .line 2727
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    invoke-static {v1}, Lio/flutter/view/AccessibilityBridge$TextDirection;->fromInt(I)Lio/flutter/view/AccessibilityBridge$TextDirection;

    move-result-object v1

    iput-object v1, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->textDirection:Lio/flutter/view/AccessibilityBridge$TextDirection;

    .line 2729
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getFloat()F

    move-result v1

    iput v1, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->left:F

    .line 2730
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getFloat()F

    move-result v1

    iput v1, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->top:F

    .line 2731
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getFloat()F

    move-result v1

    iput v1, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->right:F

    .line 2732
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getFloat()F

    move-result v1

    iput v1, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->bottom:F

    .line 2734
    iget-object v1, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->transform:[F

    invoke-static {p1, v1}, Lio/flutter/view/AccessibilityBridge;->access$6900(Ljava/nio/ByteBuffer;[F)[F

    move-result-object v1

    iput-object v1, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->transform:[F

    .line 2735
    iget-object v1, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->hitTestTransform:[F

    invoke-static {p1, v1}, Lio/flutter/view/AccessibilityBridge;->access$6900(Ljava/nio/ByteBuffer;[F)[F

    move-result-object v1

    iput-object v1, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->hitTestTransform:[F

    .line 2737
    iput-boolean v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->inverseTransformDirty:Z

    .line 2738
    iput-boolean v0, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->globalGeometryDirty:Z

    .line 2740
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    .line 2741
    .local v0, "traversalOrderChildCount":I
    iget-object v1, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->childrenInTraversalOrder:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 2742
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-ge v1, v0, :cond_0

    .line 2743
    iget-object v2, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->accessibilityBridge:Lio/flutter/view/AccessibilityBridge;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v3

    invoke-static {v2, v3}, Lio/flutter/view/AccessibilityBridge;->access$7000(Lio/flutter/view/AccessibilityBridge;I)Lio/flutter/view/AccessibilityBridge$SemanticsNode;

    move-result-object v2

    .line 2744
    .local v2, "child":Lio/flutter/view/AccessibilityBridge$SemanticsNode;
    iput-object p0, v2, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->parent:Lio/flutter/view/AccessibilityBridge$SemanticsNode;

    .line 2745
    iget-object v3, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->childrenInTraversalOrder:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2742
    .end local v2    # "child":Lio/flutter/view/AccessibilityBridge$SemanticsNode;
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 2748
    .end local v1    # "i":I
    :cond_0
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    .line 2749
    .local v1, "hitTestOrderChildCount":I
    iget-object v2, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->childrenInHitTestOrder:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 2750
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_1
    if-ge v2, v1, :cond_1

    .line 2751
    iget-object v3, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->accessibilityBridge:Lio/flutter/view/AccessibilityBridge;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v4

    invoke-static {v3, v4}, Lio/flutter/view/AccessibilityBridge;->access$7000(Lio/flutter/view/AccessibilityBridge;I)Lio/flutter/view/AccessibilityBridge$SemanticsNode;

    move-result-object v3

    .line 2752
    .local v3, "child":Lio/flutter/view/AccessibilityBridge$SemanticsNode;
    iput-object p0, v3, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->parent:Lio/flutter/view/AccessibilityBridge$SemanticsNode;

    .line 2753
    iget-object v4, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->childrenInHitTestOrder:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2750
    .end local v3    # "child":Lio/flutter/view/AccessibilityBridge$SemanticsNode;
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 2756
    .end local v2    # "i":I
    :cond_1
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v2

    .line 2757
    .local v2, "actionCount":I
    if-nez v2, :cond_2

    .line 2758
    const/4 v3, 0x0

    iput-object v3, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->customAccessibilityActions:Ljava/util/List;

    goto :goto_5

    .line 2760
    :cond_2
    iget-object v3, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->customAccessibilityActions:Ljava/util/List;

    if-nez v3, :cond_3

    .line 2761
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3, v2}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v3, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->customAccessibilityActions:Ljava/util/List;

    goto :goto_2

    .line 2762
    :cond_3
    iget-object v3, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->customAccessibilityActions:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->clear()V

    .line 2764
    :goto_2
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_3
    if-ge v3, v2, :cond_7

    .line 2765
    iget-object v4, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->accessibilityBridge:Lio/flutter/view/AccessibilityBridge;

    .line 2766
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v5

    invoke-static {v4, v5}, Lio/flutter/view/AccessibilityBridge;->access$7100(Lio/flutter/view/AccessibilityBridge;I)Lio/flutter/view/AccessibilityBridge$CustomAccessibilityAction;

    move-result-object v4

    .line 2767
    .local v4, "action":Lio/flutter/view/AccessibilityBridge$CustomAccessibilityAction;
    invoke-static {v4}, Lio/flutter/view/AccessibilityBridge$CustomAccessibilityAction;->access$4900(Lio/flutter/view/AccessibilityBridge$CustomAccessibilityAction;)I

    move-result v5

    sget-object v6, Lio/flutter/view/AccessibilityBridge$Action;->TAP:Lio/flutter/view/AccessibilityBridge$Action;

    iget v6, v6, Lio/flutter/view/AccessibilityBridge$Action;->value:I

    if-ne v5, v6, :cond_4

    .line 2768
    iput-object v4, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->onTapOverride:Lio/flutter/view/AccessibilityBridge$CustomAccessibilityAction;

    goto :goto_4

    .line 2769
    :cond_4
    invoke-static {v4}, Lio/flutter/view/AccessibilityBridge$CustomAccessibilityAction;->access$4900(Lio/flutter/view/AccessibilityBridge$CustomAccessibilityAction;)I

    move-result v5

    sget-object v6, Lio/flutter/view/AccessibilityBridge$Action;->LONG_PRESS:Lio/flutter/view/AccessibilityBridge$Action;

    iget v6, v6, Lio/flutter/view/AccessibilityBridge$Action;->value:I

    if-ne v5, v6, :cond_5

    .line 2770
    iput-object v4, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->onLongPressOverride:Lio/flutter/view/AccessibilityBridge$CustomAccessibilityAction;

    goto :goto_4

    .line 2774
    :cond_5
    invoke-static {v4}, Lio/flutter/view/AccessibilityBridge$CustomAccessibilityAction;->access$4900(Lio/flutter/view/AccessibilityBridge$CustomAccessibilityAction;)I

    move-result v5

    const/4 v6, -0x1

    if-eq v5, v6, :cond_6

    .line 2775
    const-string v5, "AccessibilityBridge"

    const-string v6, "Expected action.overrideId to be -1."

    invoke-static {v5, v6}, Lio/flutter/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 2777
    :cond_6
    iget-object v5, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->customAccessibilityActions:Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2779
    :goto_4
    iget-object v5, p0, Lio/flutter/view/AccessibilityBridge$SemanticsNode;->customAccessibilityActions:Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2764
    .end local v4    # "action":Lio/flutter/view/AccessibilityBridge$CustomAccessibilityAction;
    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    .line 2782
    .end local v3    # "i":I
    :cond_7
    :goto_5
    return-void
.end method
