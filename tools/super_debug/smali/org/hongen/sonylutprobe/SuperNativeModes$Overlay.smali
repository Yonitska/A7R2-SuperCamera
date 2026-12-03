.class final Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/hongen/sonylutprobe/SuperNativeModes;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Overlay"
.end annotation


# instance fields
.field private final activity:Landroid/app/Activity;

.field private busy:Z

.field private root:Landroid/widget/FrameLayout;

.field private selected:I

.field private status:Ljava/lang/String;

.field private text:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    iput-object v0, p0, Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay;->status:Ljava/lang/String;

    iput-object p1, p0, Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay;->activity:Landroid/app/Activity;

    return-void
.end method

.method static synthetic access$302(Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay;Z)Z
    .locals 0

    iput-boolean p1, p0, Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay;->busy:Z

    return p1
.end method

.method static synthetic access$402(Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    iput-object p1, p0, Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay;->status:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$500(Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay;)V
    .locals 0

    invoke-direct {p0}, Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay;->render()V

    return-void
.end method

.method static synthetic access$600(Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay;)Landroid/app/Activity;
    .locals 0

    iget-object p0, p0, Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay;->activity:Landroid/app/Activity;

    return-object p0
.end method

.method private apply()V
    .locals 4

    iget-boolean v0, p0, Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay;->busy:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay;->busy:Z

    const-string v1, "\u5e94\u7528\u4e2d\u2026"

    iput-object v1, p0, Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay;->status:Ljava/lang/String;

    invoke-direct {p0}, Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay;->render()V

    invoke-static {}, Lorg/hongen/sonylutprobe/SuperNativeModes;->access$100()[Lorg/hongen/sonylutprobe/SuperNativeModes$Mode;

    move-result-object v1

    iget v2, p0, Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay;->selected:I

    aget-object v1, v1, v2

    iget-object v1, v1, Lorg/hongen/sonylutprobe/SuperNativeModes$Mode;->action:Ljava/lang/String;

    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay$1;

    invoke-direct {v3, p0, v1}, Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay$1;-><init>(Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay;Ljava/lang/String;)V

    const-string v1, "native-mode"

    invoke-direct {v2, v3, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private render()V
    .locals 4

    iget-object v0, p0, Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay;->text:Landroid/widget/TextView;

    if-nez v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u539f\u751f\u5b9e\u65f6\u6a21\u5f0f  (MENU/\u8fd4\u56de\u5173\u95ed)\n\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\u8fd9\u4e9b\u6a21\u5f0f\u7531\u76f8\u673a\u5728 JPEG \u7f16\u7801\u524d\u5904\u7406\uff0c\u4e0d\u505a\u4e8c\u6b21\u538b\u7f29\u3002\n\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    :goto_0
    invoke-static {}, Lorg/hongen/sonylutprobe/SuperNativeModes;->access$100()[Lorg/hongen/sonylutprobe/SuperNativeModes$Mode;

    move-result-object v2

    array-length v2, v2

    const/16 v3, 0xa

    if-ge v1, v2, :cond_2

    iget v2, p0, Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay;->selected:I

    if-ne v1, v2, :cond_1

    const-string v2, "\u25b6 "

    goto :goto_1

    :cond_1
    const-string v2, "   "

    :goto_1
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lorg/hongen/sonylutprobe/SuperNativeModes;->access$100()[Lorg/hongen/sonylutprobe/SuperNativeModes$Mode;

    move-result-object v2

    aget-object v2, v2, v1

    iget-object v2, v2, Lorg/hongen/sonylutprobe/SuperNativeModes$Mode;->label:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    iget-object v1, p0, Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay;->status:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay;->status:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_3
    const-string v1, "\n\u4e0a\u4e0b/\u8f6c\u76d8\u9009\u62e9 \u00b7 OK \u5e94\u7528 \u00b7 MENU/\u8fd4\u56de\u5173\u95ed\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay;->text:Landroid/widget/TextView;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method


# virtual methods
.method close()V
    .locals 2

    :try_start_0
    iget-object v0, p0, Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay;->root:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iget-object v1, p0, Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay;->root:Landroid/widget/FrameLayout;

    iput-object v0, p0, Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay;->text:Landroid/widget/TextView;

    invoke-static {v0}, Lorg/hongen/sonylutprobe/SuperNativeModes;->access$002(Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay;)Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay;

    return-void
.end method

.method handle(Landroid/view/KeyEvent;)Z
    .locals 3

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

    if-eq p1, v2, :cond_8

    const/16 v2, 0x52

    if-eq p1, v2, :cond_8

    const/16 v2, 0x202

    if-eq v0, v2, :cond_8

    if-ne v0, v2, :cond_1

    goto :goto_4

    :cond_1
    const/16 v2, 0x67

    if-eq v0, v2, :cond_7

    const/16 v2, 0x13

    if-eq p1, v2, :cond_7

    const/16 v2, 0x20e

    if-eq v0, v2, :cond_7

    const/16 v2, 0x211

    if-eq v0, v2, :cond_7

    const/16 v2, 0x27a

    if-ne v0, v2, :cond_2

    goto :goto_3

    :cond_2
    const/16 v2, 0x6c

    if-eq v0, v2, :cond_6

    const/16 v2, 0x14

    if-eq p1, v2, :cond_6

    const/16 v2, 0x20d

    if-eq v0, v2, :cond_6

    const/16 v2, 0x210

    if-eq v0, v2, :cond_6

    const/16 v2, 0x27b

    if-ne v0, v2, :cond_3

    goto :goto_1

    :cond_3
    const/16 v2, 0xe8

    if-eq v0, v2, :cond_5

    const/16 v0, 0x17

    if-eq p1, v0, :cond_5

    const/16 v0, 0x42

    if-ne p1, v0, :cond_4

    goto :goto_0

    :cond_4
    const/4 p1, 0x0

    return p1

    :cond_5
    :goto_0
    invoke-direct {p0}, Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay;->apply()V

    return v1

    :cond_6
    :goto_1
    iget p1, p0, Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay;->selected:I

    add-int/2addr p1, v1

    invoke-static {}, Lorg/hongen/sonylutprobe/SuperNativeModes;->access$100()[Lorg/hongen/sonylutprobe/SuperNativeModes$Mode;

    move-result-object v0

    array-length v0, v0

    :goto_2
    rem-int/2addr p1, v0

    iput p1, p0, Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay;->selected:I

    invoke-direct {p0}, Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay;->render()V

    return v1

    :cond_7
    :goto_3
    iget p1, p0, Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay;->selected:I

    invoke-static {}, Lorg/hongen/sonylutprobe/SuperNativeModes;->access$100()[Lorg/hongen/sonylutprobe/SuperNativeModes$Mode;

    move-result-object v0

    array-length v0, v0

    add-int/2addr p1, v0

    sub-int/2addr p1, v1

    invoke-static {}, Lorg/hongen/sonylutprobe/SuperNativeModes;->access$100()[Lorg/hongen/sonylutprobe/SuperNativeModes$Mode;

    move-result-object v0

    array-length v0, v0

    goto :goto_2

    :cond_8
    :goto_4
    invoke-virtual {p0}, Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay;->close()V

    return v1
.end method

.method show()V
    .locals 4

    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay;->activity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay;->root:Landroid/widget/FrameLayout;

    const/high16 v1, -0x5a000000

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay;->activity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay;->text:Landroid/widget/TextView;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, p0, Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay;->text:Landroid/widget/TextView;

    const/high16 v2, 0x41a80000    # 21.0f

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextSize(F)V

    iget-object v0, p0, Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay;->text:Landroid/widget/TextView;

    const/16 v2, 0x33

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setGravity(I)V

    iget-object v0, p0, Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay;->text:Landroid/widget/TextView;

    const/16 v2, 0x2c

    const/16 v3, 0x1c

    invoke-virtual {v0, v2, v3, v2, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object v0, p0, Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay;->root:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay;->text:Landroid/widget/TextView;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay;->activity:Landroid/app/Activity;

    iget-object v2, p0, Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay;->root:Landroid/widget/FrameLayout;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/app/Activity;->addContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-direct {p0}, Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay;->render()V

    return-void
.end method
