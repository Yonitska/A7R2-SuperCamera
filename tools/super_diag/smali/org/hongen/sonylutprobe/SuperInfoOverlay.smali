.class public final Lorg/hongen/sonylutprobe/SuperInfoOverlay;
.super Ljava/lang/Object;


# static fields
.field private static final MODE_LOG:I = 0x0

.field private static final MODE_NETWORK:I = 0x2

.field private static final MODE_TRANSFER:I = 0x1

.field private static current:Lorg/hongen/sonylutprobe/SuperInfoOverlay;


# instance fields
.field private final activity:Landroid/app/Activity;

.field private final handler:Landroid/os/Handler;

.field private final mode:I

.field private root:Landroid/widget/FrameLayout;

.field private text:Landroid/widget/TextView;

.field private final ticker:Ljava/lang/Runnable;


# direct methods
.method private constructor <init>(Landroid/app/Activity;I)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lorg/hongen/sonylutprobe/SuperInfoOverlay;->handler:Landroid/os/Handler;

    new-instance v0, Lorg/hongen/sonylutprobe/SuperInfoOverlay$1;

    invoke-direct {v0, p0}, Lorg/hongen/sonylutprobe/SuperInfoOverlay$1;-><init>(Lorg/hongen/sonylutprobe/SuperInfoOverlay;)V

    iput-object v0, p0, Lorg/hongen/sonylutprobe/SuperInfoOverlay;->ticker:Ljava/lang/Runnable;

    iput-object p1, p0, Lorg/hongen/sonylutprobe/SuperInfoOverlay;->activity:Landroid/app/Activity;

    iput p2, p0, Lorg/hongen/sonylutprobe/SuperInfoOverlay;->mode:I

    return-void
.end method

.method static synthetic access$000(Lorg/hongen/sonylutprobe/SuperInfoOverlay;)V
    .locals 0

    invoke-direct {p0}, Lorg/hongen/sonylutprobe/SuperInfoOverlay;->render()V

    return-void
.end method

.method static synthetic access$100(Lorg/hongen/sonylutprobe/SuperInfoOverlay;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lorg/hongen/sonylutprobe/SuperInfoOverlay;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method private static boolField(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 0

    invoke-static {p0, p1}, Lorg/hongen/sonylutprobe/SuperInfoOverlay;->staticField(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    instance-of p1, p0, Ljava/lang/Boolean;

    if-eqz p1, :cond_0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private close()V
    .locals 3

    iget-object v0, p0, Lorg/hongen/sonylutprobe/SuperInfoOverlay;->handler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    :try_start_0
    iget-object v0, p0, Lorg/hongen/sonylutprobe/SuperInfoOverlay;->root:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/hongen/sonylutprobe/SuperInfoOverlay;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/hongen/sonylutprobe/SuperInfoOverlay;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iget-object v2, p0, Lorg/hongen/sonylutprobe/SuperInfoOverlay;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    iput-object v1, p0, Lorg/hongen/sonylutprobe/SuperInfoOverlay;->root:Landroid/widget/FrameLayout;

    iput-object v1, p0, Lorg/hongen/sonylutprobe/SuperInfoOverlay;->text:Landroid/widget/TextView;

    sput-object v1, Lorg/hongen/sonylutprobe/SuperInfoOverlay;->current:Lorg/hongen/sonylutprobe/SuperInfoOverlay;

    return-void
.end method

.method private handle(Landroid/view/KeyEvent;)Z
    .locals 3

    const/4 v0, 0x1

    if-nez p1, :cond_0

    return v0

    :cond_0
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v1

    if-eqz v1, :cond_1

    return v0

    :cond_1
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v1

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getScanCode()I

    move-result p1

    const/4 v2, 0x4

    if-eq v1, v2, :cond_2

    const/16 v2, 0x52

    if-eq v1, v2, :cond_2

    const/16 v1, 0x202

    if-eq p1, v1, :cond_2

    if-ne p1, v1, :cond_3

    :cond_2
    invoke-direct {p0}, Lorg/hongen/sonylutprobe/SuperInfoOverlay;->close()V

    :cond_3
    return v0
.end method

.method public static handleKey(Landroid/view/KeyEvent;)Z
    .locals 1

    sget-object v0, Lorg/hongen/sonylutprobe/SuperInfoOverlay;->current:Lorg/hongen/sonylutprobe/SuperInfoOverlay;

    if-eqz v0, :cond_0

    invoke-direct {v0, p0}, Lorg/hongen/sonylutprobe/SuperInfoOverlay;->handle(Landroid/view/KeyEvent;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static intField(Ljava/lang/String;Ljava/lang/String;)I
    .locals 0

    invoke-static {p0, p1}, Lorg/hongen/sonylutprobe/SuperInfoOverlay;->staticField(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    instance-of p1, p0, Ljava/lang/Number;

    if-eqz p1, :cond_0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private networkStatus()Ljava/lang/String;
    .locals 5

    const-string v0, "."

    :try_start_0
    iget-object v1, p0, Lorg/hongen/sonylutprobe/SuperInfoOverlay;->activity:Landroid/app/Activity;

    const-string v2, "wifi"

    invoke-virtual {v1, v2}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/WifiManager;

    if-nez v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v1

    :goto_0
    if-nez v1, :cond_1

    const-string v2, "?"

    goto :goto_1

    :cond_1
    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->getSSID()Ljava/lang/String;

    move-result-object v2

    :goto_1
    if-nez v1, :cond_2

    const/4 v1, 0x0

    goto :goto_2

    :cond_2
    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->getIpAddress()I

    move-result v1

    :goto_2
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    and-int/lit16 v4, v1, 0xff

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    shr-int/lit8 v4, v1, 0x8

    and-int/lit16 v4, v4, 0xff

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    shr-int/lit8 v4, v1, 0x10

    and-int/lit16 v4, v4, 0xff

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    shr-int/lit8 v0, v1, 0x18

    and-int/lit16 v0, v0, 0xff

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Wi-Fi: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\n\u672c\u673a IP: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Wi-Fi: \u8bfb\u53d6\u5931\u8d25 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private open()V
    .locals 4

    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lorg/hongen/sonylutprobe/SuperInfoOverlay;->activity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lorg/hongen/sonylutprobe/SuperInfoOverlay;->root:Landroid/widget/FrameLayout;

    const/high16 v1, -0x27000000

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lorg/hongen/sonylutprobe/SuperInfoOverlay;->activity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lorg/hongen/sonylutprobe/SuperInfoOverlay;->text:Landroid/widget/TextView;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, p0, Lorg/hongen/sonylutprobe/SuperInfoOverlay;->text:Landroid/widget/TextView;

    const/high16 v2, 0x41900000    # 18.0f

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextSize(F)V

    iget-object v0, p0, Lorg/hongen/sonylutprobe/SuperInfoOverlay;->text:Landroid/widget/TextView;

    const/16 v2, 0x33

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setGravity(I)V

    iget-object v0, p0, Lorg/hongen/sonylutprobe/SuperInfoOverlay;->text:Landroid/widget/TextView;

    const/16 v2, 0x28

    const/16 v3, 0x18

    invoke-virtual {v0, v2, v3, v2, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object v0, p0, Lorg/hongen/sonylutprobe/SuperInfoOverlay;->root:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lorg/hongen/sonylutprobe/SuperInfoOverlay;->text:Landroid/widget/TextView;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lorg/hongen/sonylutprobe/SuperInfoOverlay;->activity:Landroid/app/Activity;

    iget-object v2, p0, Lorg/hongen/sonylutprobe/SuperInfoOverlay;->root:Landroid/widget/FrameLayout;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/app/Activity;->addContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-direct {p0}, Lorg/hongen/sonylutprobe/SuperInfoOverlay;->render()V

    iget-object v0, p0, Lorg/hongen/sonylutprobe/SuperInfoOverlay;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lorg/hongen/sonylutprobe/SuperInfoOverlay;->ticker:Ljava/lang/Runnable;

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private render()V
    .locals 4

    iget-object v0, p0, Lorg/hongen/sonylutprobe/SuperInfoOverlay;->text:Landroid/widget/TextView;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget v0, p0, Lorg/hongen/sonylutprobe/SuperInfoOverlay;->mode:I

    if-nez v0, :cond_1

    invoke-static {}, Lorg/hongen/sonylutprobe/SuperLog;->text()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x12

    invoke-direct {p0, v0, v1}, Lorg/hongen/sonylutprobe/SuperInfoOverlay;->tail(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u8fd0\u884c\u65e5\u5fd7"

    goto :goto_0

    :cond_1
    const/4 v1, 0x1

    if-ne v0, v1, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0}, Lorg/hongen/sonylutprobe/SuperInfoOverlay;->transferStatus()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n\n\u6700\u8fd1\u65e5\u5fd7:\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lorg/hongen/sonylutprobe/SuperLog;->text()Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0xa

    invoke-direct {p0, v1, v2}, Lorg/hongen/sonylutprobe/SuperInfoOverlay;->tail(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u624b\u673a\u4f20\u8f93\u72b6\u6001"

    goto :goto_0

    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0}, Lorg/hongen/sonylutprobe/SuperInfoOverlay;->networkStatus()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Lorg/hongen/sonylutprobe/SuperInfoOverlay;->transferStatus()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n\u70ed\u70b9\u7531\u76f8\u673a\u539f\u751f Wi-Fi \u8bbe\u7f6e\u51b3\u5b9a\uff1b\u624b\u673a\u9700\u8fde\u63a5\u540c\u4e00\u70ed\u70b9\u3002"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u7f51\u7edc\u4e0e\u4f20\u8f93"

    :goto_0
    iget-object v2, p0, Lorg/hongen/sonylutprobe/SuperInfoOverlay;->text:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "  (MENU/\u8fd4\u56de\u5173\u95ed)\n\n"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private static show(Landroid/app/Activity;I)V
    .locals 1

    sget-object v0, Lorg/hongen/sonylutprobe/SuperInfoOverlay;->current:Lorg/hongen/sonylutprobe/SuperInfoOverlay;

    if-eqz v0, :cond_0

    invoke-direct {v0}, Lorg/hongen/sonylutprobe/SuperInfoOverlay;->close()V

    :cond_0
    if-nez p0, :cond_1

    return-void

    :cond_1
    new-instance v0, Lorg/hongen/sonylutprobe/SuperInfoOverlay;

    invoke-direct {v0, p0, p1}, Lorg/hongen/sonylutprobe/SuperInfoOverlay;-><init>(Landroid/app/Activity;I)V

    sput-object v0, Lorg/hongen/sonylutprobe/SuperInfoOverlay;->current:Lorg/hongen/sonylutprobe/SuperInfoOverlay;

    invoke-direct {v0}, Lorg/hongen/sonylutprobe/SuperInfoOverlay;->open()V

    return-void
.end method

.method public static showLog(Landroid/app/Activity;)V
    .locals 1

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lorg/hongen/sonylutprobe/SuperInfoOverlay;->show(Landroid/app/Activity;I)V

    return-void
.end method

.method public static showNetwork(Landroid/app/Activity;)V
    .locals 1

    const/4 v0, 0x2

    invoke-static {p0, v0}, Lorg/hongen/sonylutprobe/SuperInfoOverlay;->show(Landroid/app/Activity;I)V

    return-void
.end method

.method public static showTransfer(Landroid/app/Activity;)V
    .locals 1

    const/4 v0, 0x1

    invoke-static {p0, v0}, Lorg/hongen/sonylutprobe/SuperInfoOverlay;->show(Landroid/app/Activity;I)V

    return-void
.end method

.method private static staticField(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;
    .locals 1

    const/4 v0, 0x0

    :try_start_0
    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    invoke-virtual {p0, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    return-object v0
.end method

.method private static stringField(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    invoke-static {p0, p1}, Lorg/hongen/sonylutprobe/SuperInfoOverlay;->staticField(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method private tail(Ljava/lang/String;I)Ljava/lang/String;
    .locals 2

    if-nez p1, :cond_0

    const-string p1, ""

    return-object p1

    :cond_0
    const-string v0, "\n"

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    array-length v1, p1

    sub-int/2addr v1, p2

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    :goto_0
    array-length v1, p1

    if-ge p2, v1, :cond_2

    aget-object v1, p1, p2

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1

    goto :goto_1

    :cond_1
    aget-object v1, p1, p2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_1
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private transferStatus()Ljava/lang/String;
    .locals 5

    const-string v0, "org.hongen.sonylutprobe.SuperTransfer"

    const-string v1, "running"

    invoke-static {v0, v1}, Lorg/hongen/sonylutprobe/SuperInfoOverlay;->boolField(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    const-string v2, "localIp"

    invoke-static {v0, v2}, Lorg/hongen/sonylutprobe/SuperInfoOverlay;->stringField(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "httpPort"

    invoke-static {v0, v3}, Lorg/hongen/sonylutprobe/SuperInfoOverlay;->intField(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u670d\u52a1: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v1, :cond_0

    const-string v1, "\u8fd0\u884c\u4e2d"

    goto :goto_0

    :cond_0
    const-string v1, "\u5df2\u505c\u6b62"

    :goto_0
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n\u76f8\u673a IP: "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez v2, :cond_1

    const-string v2, "-"

    :cond_1
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n\u7aef\u53e3: "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
