.class final Lorg/hongen/sonylutprobe/SuperDebug$Overlay;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/hongen/sonylutprobe/SuperDebug;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Overlay"
.end annotation


# instance fields
.field private final activity:Landroid/app/Activity;

.field private busy:Z

.field private error:Ljava/lang/String;

.field private root:Landroid/widget/FrameLayout;

.field private selected:I

.field private status:Lorg/hongen/sonylutprobe/TweakTools$Status;

.field private text:Landroid/widget/TextView;

.field private final tools:Lorg/hongen/sonylutprobe/TweakTools;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    iput-object v0, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->error:Ljava/lang/String;

    const/4 v0, 0x0

    iput v0, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->selected:I

    iput-object p1, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->activity:Landroid/app/Activity;

    new-instance v0, Lorg/hongen/sonylutprobe/TweakTools;

    invoke-direct {v0, p1}, Lorg/hongen/sonylutprobe/TweakTools;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->tools:Lorg/hongen/sonylutprobe/TweakTools;

    return-void
.end method

.method static synthetic access$100(Lorg/hongen/sonylutprobe/SuperDebug$Overlay;)Lorg/hongen/sonylutprobe/TweakTools$Status;
    .locals 0

    iget-object p0, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->status:Lorg/hongen/sonylutprobe/TweakTools$Status;

    return-object p0
.end method

.method static synthetic access$102(Lorg/hongen/sonylutprobe/SuperDebug$Overlay;Lorg/hongen/sonylutprobe/TweakTools$Status;)Lorg/hongen/sonylutprobe/TweakTools$Status;
    .locals 0

    iput-object p1, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->status:Lorg/hongen/sonylutprobe/TweakTools$Status;

    return-object p1
.end method

.method static synthetic access$200(Lorg/hongen/sonylutprobe/SuperDebug$Overlay;)Lorg/hongen/sonylutprobe/TweakTools;
    .locals 0

    iget-object p0, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->tools:Lorg/hongen/sonylutprobe/TweakTools;

    return-object p0
.end method

.method static synthetic access$302(Lorg/hongen/sonylutprobe/SuperDebug$Overlay;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    iput-object p1, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->error:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$402(Lorg/hongen/sonylutprobe/SuperDebug$Overlay;Z)Z
    .locals 0

    iput-boolean p1, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->busy:Z

    return p1
.end method

.method static synthetic access$500(Lorg/hongen/sonylutprobe/SuperDebug$Overlay;)V
    .locals 0

    invoke-direct {p0}, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->refresh()V

    return-void
.end method

.method static synthetic access$600(Lorg/hongen/sonylutprobe/SuperDebug$Overlay;)V
    .locals 0

    invoke-direct {p0}, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->postRender()V

    return-void
.end method

.method static synthetic access$700(Lorg/hongen/sonylutprobe/SuperDebug$Overlay;)V
    .locals 0

    invoke-direct {p0}, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->render()V

    return-void
.end method

.method static synthetic access$800(Lorg/hongen/sonylutprobe/SuperDebug$Overlay;)Landroid/app/Activity;
    .locals 0

    iget-object p0, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->activity:Landroid/app/Activity;

    return-object p0
.end method

.method private postRender()V
    .locals 2

    iget-object v0, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->activity:Landroid/app/Activity;

    new-instance v1, Lorg/hongen/sonylutprobe/SuperDebug$Overlay$3;

    invoke-direct {v1, p0}, Lorg/hongen/sonylutprobe/SuperDebug$Overlay$3;-><init>(Lorg/hongen/sonylutprobe/SuperDebug$Overlay;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private refresh()V
    .locals 4

    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->busy:Z

    invoke-direct {p0}, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->postRender()V

    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lorg/hongen/sonylutprobe/SuperDebug$Overlay$2;

    invoke-direct {v2, p0}, Lorg/hongen/sonylutprobe/SuperDebug$Overlay$2;-><init>(Lorg/hongen/sonylutprobe/SuperDebug$Overlay;)V

    const-string v3, "super-debug-status"

    invoke-direct {v1, v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private render()V
    .locals 11

    iget-object v0, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->text:Landroid/widget/TextView;

    if-nez v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u8c03\u8bd5\u5de5\u5177  (MENU/\u8fd4\u56de\u5173\u95ed)\n\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->status:Lorg/hongen/sonylutprobe/TweakTools$Status;

    const/16 v2, 0xa

    if-nez v1, :cond_1

    const-string v1, "\u6b63\u5728\u8bfb\u53d6\u2026\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_1

    :cond_1
    const-string v1, "\u673a\u578b: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->status:Lorg/hongen/sonylutprobe/TweakTools$Status;

    iget-object v1, v1, Lorg/hongen/sonylutprobe/TweakTools$Status;->model:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, "\u533a\u57df: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->status:Lorg/hongen/sonylutprobe/TweakTools$Status;

    iget-object v1, v1, Lorg/hongen/sonylutprobe/TweakTools$Status;->region:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, "\u5e8f\u5217\u53f7: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->status:Lorg/hongen/sonylutprobe/TweakTools$Status;

    iget-object v1, v1, Lorg/hongen/sonylutprobe/TweakTools$Status;->serial:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, "Android: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->status:Lorg/hongen/sonylutprobe/TweakTools$Status;

    iget-object v1, v1, Lorg/hongen/sonylutprobe/TweakTools$Status;->platform:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "Wi-Fi: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->status:Lorg/hongen/sonylutprobe/TweakTools$Status;

    iget-object v1, v1, Lorg/hongen/sonylutprobe/TweakTools$Status;->wifiDetail:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, "ADB: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->status:Lorg/hongen/sonylutprobe/TweakTools$Status;

    iget-boolean v1, v1, Lorg/hongen/sonylutprobe/TweakTools$Status;->adbRunning:Z

    const-string v3, "\u5df2\u505c\u6b62"

    if-eqz v1, :cond_2

    const-string v1, "\u8fd0\u884c\u4e2d :5555"

    goto :goto_0

    :cond_2
    move-object v1, v3

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, "Telnet: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->status:Lorg/hongen/sonylutprobe/TweakTools$Status;

    iget-boolean v1, v1, Lorg/hongen/sonylutprobe/TweakTools$Status;->telnetRunning:Z

    if-eqz v1, :cond_3

    const-string v3, "\u8fd0\u884c\u4e2d :23"

    :cond_3
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_1
    iget-object v1, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->error:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_4

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->error:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_4
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/4 v1, 0x4

    new-array v3, v1, [Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Wi-Fi "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->status:Lorg/hongen/sonylutprobe/TweakTools$Status;

    const-string v6, "\u5173\u95ed"

    if-eqz v5, :cond_5

    iget-boolean v5, v5, Lorg/hongen/sonylutprobe/TweakTools$Status;->wifiEnabled:Z

    if-eqz v5, :cond_5

    move-object v5, v6

    goto :goto_2

    :cond_5
    const-string v5, "\u5f00\u542f"

    :goto_2
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    aput-object v4, v3, v5

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "ADB "

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->status:Lorg/hongen/sonylutprobe/TweakTools$Status;

    const-string v8, "\u505c\u6b62"

    const-string v9, "\u542f\u52a8"

    if-eqz v7, :cond_6

    iget-boolean v7, v7, Lorg/hongen/sonylutprobe/TweakTools$Status;->adbRunning:Z

    if-eqz v7, :cond_6

    move-object v7, v8

    goto :goto_3

    :cond_6
    move-object v7, v9

    :goto_3
    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v7, 0x1

    aput-object v4, v3, v7

    const/4 v4, 0x2

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Telnet "

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v10, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->status:Lorg/hongen/sonylutprobe/TweakTools$Status;

    if-eqz v10, :cond_7

    iget-boolean v10, v10, Lorg/hongen/sonylutprobe/TweakTools$Status;->telnetRunning:Z

    if-eqz v10, :cond_7

    goto :goto_4

    :cond_7
    move-object v8, v9

    :goto_4
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    aput-object v7, v3, v4

    const/4 v4, 0x3

    aput-object v6, v3, v4

    :goto_5
    if-ge v5, v1, :cond_9

    iget v4, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->selected:I

    if-ne v5, v4, :cond_8

    const-string v4, "\u25b6 "

    goto :goto_6

    :cond_8
    const-string v4, "   "

    :goto_6
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v4, v3, v5

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v5, v5, 0x1

    goto :goto_5

    :cond_9
    iget-boolean v1, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->busy:Z

    if-eqz v1, :cond_a

    const-string v1, "\n\u5904\u7406\u4e2d\u2026\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_a
    const-string v1, "\n\u6ce8\u610f\uff1aADB/Telnet \u65e0\u5bc6\u7801\uff0c\u4ec5\u5728\u540c\u4e00 Wi-Fi \u5185\u4f7f\u7528\u3002\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->text:Landroid/widget/TextView;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private toggleSelected()V
    .locals 4

    iget-boolean v0, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->busy:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget v0, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->selected:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_1

    invoke-virtual {p0}, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->close()V

    return-void

    :cond_1
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->busy:Z

    invoke-direct {p0}, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->render()V

    iget v1, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->selected:I

    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lorg/hongen/sonylutprobe/SuperDebug$Overlay$1;

    invoke-direct {v3, p0, v1}, Lorg/hongen/sonylutprobe/SuperDebug$Overlay$1;-><init>(Lorg/hongen/sonylutprobe/SuperDebug$Overlay;I)V

    const-string v1, "super-debug"

    invoke-direct {v2, v3, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    return-void
.end method


# virtual methods
.method close()V
    .locals 2

    :try_start_0
    iget-object v0, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->root:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iget-object v1, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->root:Landroid/widget/FrameLayout;

    iput-object v0, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->text:Landroid/widget/TextView;

    invoke-static {v0}, Lorg/hongen/sonylutprobe/SuperDebug;->access$002(Lorg/hongen/sonylutprobe/SuperDebug$Overlay;)Lorg/hongen/sonylutprobe/SuperDebug$Overlay;

    return-void
.end method

.method handle(Landroid/view/KeyEvent;)Z
    .locals 4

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

    const/16 v3, 0x52

    if-eq p1, v3, :cond_8

    const/16 v3, 0x202

    if-ne v0, v3, :cond_1

    goto :goto_4

    :cond_1
    const/16 v3, 0x67

    if-eq v0, v3, :cond_7

    const/16 v3, 0x13

    if-ne p1, v3, :cond_2

    goto :goto_3

    :cond_2
    const/16 v3, 0x6c

    if-eq v0, v3, :cond_6

    const/16 v3, 0x14

    if-ne p1, v3, :cond_3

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
    invoke-direct {p0}, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->toggleSelected()V

    return v1

    :cond_6
    :goto_1
    iget p1, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->selected:I

    add-int/2addr p1, v1

    :goto_2
    rem-int/2addr p1, v2

    iput p1, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->selected:I

    invoke-direct {p0}, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->render()V

    return v1

    :cond_7
    :goto_3
    iget p1, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->selected:I

    add-int/lit8 p1, p1, 0x3

    goto :goto_2

    :cond_8
    :goto_4
    invoke-virtual {p0}, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->close()V

    return v1
.end method

.method show()V
    .locals 4

    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->activity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->root:Landroid/widget/FrameLayout;

    const/high16 v1, -0x1a000000

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->activity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->text:Landroid/widget/TextView;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->text:Landroid/widget/TextView;

    const/high16 v2, 0x41b00000    # 22.0f

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextSize(F)V

    iget-object v0, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->text:Landroid/widget/TextView;

    const/16 v2, 0x33

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setGravity(I)V

    iget-object v0, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->text:Landroid/widget/TextView;

    const/16 v2, 0x30

    const/16 v3, 0x20

    invoke-virtual {v0, v2, v3, v2, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object v0, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->root:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->text:Landroid/widget/TextView;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->activity:Landroid/app/Activity;

    iget-object v2, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->root:Landroid/widget/FrameLayout;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/app/Activity;->addContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-direct {p0}, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->render()V

    invoke-direct {p0}, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->refresh()V

    return-void
.end method
