.class final Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/hongen/sonylutprobe/SuperFocusPoint;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Overlay"
.end annotation


# instance fields
.field private final activity:Landroid/app/Activity;

.field private box:Landroid/view/View;

.field private density:F

.field private hint:Landroid/widget/TextView;

.field private root:Landroid/widget/FrameLayout;

.field private x:I

.field private y:I


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;->activity:Landroid/app/Activity;

    return-void
.end method

.method private commit()V
    .locals 8

    :try_start_0
    const-string v0, "com.sony.imaging.app.base.shooting.camera.FocusAreaController"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "getInstance"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    const/4 v3, 0x0

    new-array v4, v2, [Ljava/lang/Object;

    invoke-virtual {v1, v3, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v3, 0x2

    const/4 v4, 0x1

    :try_start_1
    const-string v5, "setFocusPointIgnoreInhibit"

    new-array v6, v3, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v7, v6, v2

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v7, v6, v4

    invoke-virtual {v0, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    new-array v6, v3, [Ljava/lang/Object;

    iget v7, p0, Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;->x:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v6, v2

    iget v7, p0, Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;->y:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v6, v4

    invoke-virtual {v5, v1, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/NoSuchMethodException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    :try_start_2
    const-string v5, "setFocusPoint"

    new-array v6, v3, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v7, v6, v2

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v7, v6, v4

    invoke-virtual {v0, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    new-array v3, v3, [Ljava/lang/Object;

    iget v6, p0, Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;->x:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v3, v2

    iget v6, p0, Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;->y:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v3, v4

    invoke-virtual {v5, v1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :goto_0
    :try_start_3
    const-string v3, "setValue"

    new-array v5, v4, [Ljava/lang/Class;

    const-class v6, Ljava/lang/String;

    aput-object v6, v5, v2

    invoke-virtual {v0, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v3, v4, [Ljava/lang/Object;

    const-string v4, "flex-spot"

    aput-object v4, v3, v2

    invoke-virtual {v0, v1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_0
    move-exception v0

    iget-object v1, p0, Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;->hint:Landroid/widget/TextView;

    if-eqz v1, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u5bf9\u7126\u70b9\u5199\u5165\u5931\u8d25: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, "\n\u8fd4\u56de\u5173\u95ed"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :catchall_1
    :cond_0
    :goto_1
    return-void
.end method

.method private readCoordinate(Ljava/lang/String;)I
    .locals 7

    const/4 v0, 0x0

    :try_start_0
    const-string v1, "com.sony.imaging.app.base.shooting.camera.CameraSetting"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getInstance"

    new-array v3, v0, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    const/4 v3, 0x0

    new-array v4, v0, [Ljava/lang/Object;

    invoke-virtual {v2, v3, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    const-string v3, "getParameters"

    new-array v4, v0, [Ljava/lang/Class;

    invoke-virtual {v1, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v3, v0, [Ljava/lang/Object;

    invoke-virtual {v1, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "first"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "get"

    const/4 v4, 0x1

    new-array v5, v4, [Ljava/lang/Class;

    const-class v6, Ljava/lang/String;

    aput-object v6, v5, v0

    invoke-virtual {v2, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, v4, [Ljava/lang/Object;

    aput-object p1, v3, v0

    invoke-virtual {v2, v1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :goto_0
    return v0
.end method

.method private update()V
    .locals 7

    iget-object v0, p0, Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;->root:Landroid/widget/FrameLayout;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Display;->getWidth()I

    move-result v0

    iget-object v1, p0, Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;->activity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v1

    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Display;->getHeight()I

    move-result v1

    const/high16 v2, 0x42400000    # 48.0f

    iget v3, p0, Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;->density:F

    mul-float v2, v2, v3

    float-to-int v2, v2

    const/high16 v4, 0x42100000    # 36.0f

    mul-float v3, v3, v4

    float-to-int v3, v3

    div-int/lit8 v4, v0, 0x2

    iget v5, p0, Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;->x:I

    mul-int v5, v5, v0

    div-int/lit16 v5, v5, 0x7d0

    add-int/2addr v4, v5

    div-int/lit8 v5, v1, 0x2

    iget v6, p0, Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;->y:I

    mul-int v6, v6, v1

    div-int/lit16 v6, v6, 0x7d0

    add-int/2addr v5, v6

    iget-object v6, p0, Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;->box:Landroid/view/View;

    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    check-cast v6, Landroid/widget/FrameLayout$LayoutParams;

    sub-int/2addr v0, v2

    div-int/lit8 v2, v2, 0x2

    sub-int/2addr v4, v2

    invoke-static {v0, v4}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v2, 0x0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, v6, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    sub-int/2addr v1, v3

    div-int/lit8 v3, v3, 0x2

    sub-int/2addr v5, v3

    invoke-static {v1, v5}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, v6, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    iget-object v0, p0, Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;->box:Landroid/view/View;

    invoke-virtual {v0, v6}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;->hint:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5bf9\u7126\u70b9  X "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;->x:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "  Y "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;->y:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "\n\u65b9\u5411\u952e\u79fb\u52a8 \u00b7 OK \u786e\u5b9a \u00b7 \u8fd4\u56de\u53d6\u6d88"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method


# virtual methods
.method close()V
    .locals 2

    :try_start_0
    iget-object v0, p0, Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;->root:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iget-object v1, p0, Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;->root:Landroid/widget/FrameLayout;

    iput-object v0, p0, Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;->hint:Landroid/widget/TextView;

    iput-object v0, p0, Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;->box:Landroid/view/View;

    invoke-static {v0}, Lorg/hongen/sonylutprobe/SuperFocusPoint;->access$002(Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;)Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;

    return-void
.end method

.method handle(Landroid/view/KeyEvent;)Z
    .locals 5

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    :cond_0
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getScanCode()I

    move-result v0

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p1

    const/4 v2, 0x4

    if-eq p1, v2, :cond_c

    const/16 v2, 0x52

    if-eq p1, v2, :cond_c

    const/16 v2, 0x202

    if-eq v0, v2, :cond_c

    if-ne v0, v2, :cond_1

    goto/16 :goto_5

    :cond_1
    const/16 v2, 0xe8

    if-eq v0, v2, :cond_b

    const/16 v2, 0x17

    if-eq p1, v2, :cond_b

    const/16 v2, 0x42

    if-ne p1, v2, :cond_2

    goto/16 :goto_4

    :cond_2
    const/16 v2, 0x67

    const/4 v3, -0x1

    const/4 v4, 0x0

    if-eq v0, v2, :cond_9

    const/16 v2, 0x13

    if-eq p1, v2, :cond_9

    const/16 v2, 0x20e

    if-eq v0, v2, :cond_9

    const/16 v2, 0x211

    if-eq v0, v2, :cond_9

    const/16 v2, 0x27a

    if-ne v0, v2, :cond_3

    goto :goto_2

    :cond_3
    const/16 v2, 0x6c

    if-eq v0, v2, :cond_8

    const/16 v2, 0x14

    if-eq p1, v2, :cond_8

    const/16 v2, 0x20d

    if-eq v0, v2, :cond_8

    const/16 v2, 0x210

    if-eq v0, v2, :cond_8

    const/16 v2, 0x27b

    if-ne v0, v2, :cond_4

    goto :goto_1

    :cond_4
    const/16 v2, 0x69

    if-eq v0, v2, :cond_a

    const/16 v2, 0x15

    if-ne p1, v2, :cond_5

    goto :goto_3

    :cond_5
    const/16 v2, 0x6a

    if-eq v0, v2, :cond_7

    const/16 v0, 0x16

    if-ne p1, v0, :cond_6

    goto :goto_0

    :cond_6
    return v4

    :cond_7
    :goto_0
    const/4 v3, 0x1

    goto :goto_3

    :cond_8
    :goto_1
    const/4 v3, 0x0

    const/4 v4, 0x1

    goto :goto_3

    :cond_9
    :goto_2
    const/4 v3, 0x0

    const/4 v4, -0x1

    :cond_a
    :goto_3
    iget p1, p0, Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;->x:I

    mul-int/lit8 v3, v3, 0x64

    add-int/2addr p1, v3

    const/16 v0, 0x3e8

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/16 v2, -0x3e8

    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;->x:I

    iget p1, p0, Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;->y:I

    mul-int/lit8 v4, v4, 0x64

    add-int/2addr p1, v4

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;->y:I

    invoke-direct {p0}, Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;->update()V

    return v1

    :cond_b
    :goto_4
    invoke-direct {p0}, Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;->commit()V

    invoke-virtual {p0}, Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;->close()V

    return v1

    :cond_c
    :goto_5
    invoke-virtual {p0}, Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;->close()V

    return v1
.end method

.method show()V
    .locals 7

    iget-object v0, p0, Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    iput v0, p0, Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;->density:F

    const-string v0, "focus-point-x"

    invoke-direct {p0, v0}, Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;->readCoordinate(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;->x:I

    const-string v0, "focus-point-y"

    invoke-direct {p0, v0}, Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;->readCoordinate(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;->y:I

    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;->activity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;->root:Landroid/widget/FrameLayout;

    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;->activity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    iget v2, p0, Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;->density:F

    const/high16 v3, 0x40000000    # 2.0f

    mul-float v2, v2, v3

    float-to-int v2, v2

    const v3, -0x19000001

    invoke-virtual {v1, v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    iget v2, p0, Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;->density:F

    const/high16 v4, 0x40800000    # 4.0f

    mul-float v2, v2, v4

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v1, Landroid/view/View;

    iget-object v2, p0, Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;->activity:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v5, 0x1

    invoke-virtual {v2, v5}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    iget v3, p0, Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;->density:F

    mul-float v5, v3, v4

    float-to-int v5, v5

    mul-float v3, v3, v4

    float-to-int v3, v3

    const/16 v4, 0x11

    invoke-direct {v2, v5, v3, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iput-object v0, p0, Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;->box:Landroid/view/View;

    iget-object v1, p0, Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;->root:Landroid/widget/FrameLayout;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    iget v3, p0, Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;->density:F

    const/high16 v5, 0x42400000    # 48.0f

    mul-float v5, v5, v3

    float-to-int v5, v5

    const/high16 v6, 0x42100000    # 36.0f

    mul-float v3, v3, v6

    float-to-int v3, v3

    invoke-direct {v2, v5, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;->activity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;->hint:Landroid/widget/TextView;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, p0, Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;->hint:Landroid/widget/TextView;

    const/high16 v2, 0x41700000    # 15.0f

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextSize(F)V

    iget-object v0, p0, Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;->hint:Landroid/widget/TextView;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setGravity(I)V

    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/high16 v2, -0x67000000

    invoke-virtual {v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    iget v2, p0, Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;->density:F

    const/high16 v3, 0x41000000    # 8.0f

    mul-float v2, v2, v3

    invoke-virtual {v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    iget-object v2, p0, Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;->hint:Landroid/widget/TextView;

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;->hint:Landroid/widget/TextView;

    iget v2, p0, Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;->density:F

    const/high16 v3, 0x41400000    # 12.0f

    mul-float v4, v2, v3

    float-to-int v4, v4

    const/high16 v5, 0x40a00000    # 5.0f

    mul-float v6, v2, v5

    float-to-int v6, v6

    mul-float v3, v3, v2

    float-to-int v3, v3

    mul-float v2, v2, v5

    float-to-int v2, v2

    invoke-virtual {v0, v4, v6, v3, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v0, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v2, 0x51

    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    iget v2, p0, Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;->density:F

    const/high16 v3, 0x41600000    # 14.0f

    mul-float v2, v2, v3

    float-to-int v2, v2

    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    iget-object v2, p0, Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;->root:Landroid/widget/FrameLayout;

    iget-object v3, p0, Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;->hint:Landroid/widget/TextView;

    invoke-virtual {v2, v3, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;->activity:Landroid/app/Activity;

    iget-object v2, p0, Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;->root:Landroid/widget/FrameLayout;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/app/Activity;->addContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-direct {p0}, Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;->update()V

    return-void
.end method
