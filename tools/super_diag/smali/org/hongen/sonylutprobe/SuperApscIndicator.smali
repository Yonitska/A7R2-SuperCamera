.class public final Lorg/hongen/sonylutprobe/SuperApscIndicator;
.super Ljava/lang/Object;


# static fields
.field private static final HANDLER:Landroid/os/Handler;

.field private static final STATE_READ_INTERVAL:J = 0x9c4L

.field private static activityRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation
.end field

.field private static label:Landroid/widget/TextView;

.field private static lastRead:J

.field private static lastState:Ljava/lang/String;

.field private static rootView:Landroid/widget/FrameLayout;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lorg/hongen/sonylutprobe/SuperApscIndicator;->HANDLER:Landroid/os/Handler;

    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lorg/hongen/sonylutprobe/SuperApscIndicator;->activityRef:Ljava/lang/ref/WeakReference;

    const-string v0, ""

    sput-object v0, Lorg/hongen/sonylutprobe/SuperApscIndicator;->lastState:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Ljava/lang/ref/WeakReference;
    .locals 1

    sget-object v0, Lorg/hongen/sonylutprobe/SuperApscIndicator;->activityRef:Ljava/lang/ref/WeakReference;

    return-object v0
.end method

.method static synthetic access$100()V
    .locals 0

    invoke-static {}, Lorg/hongen/sonylutprobe/SuperApscIndicator;->hide()V

    return-void
.end method

.method static synthetic access$200(Z)V
    .locals 0

    invoke-static {p0}, Lorg/hongen/sonylutprobe/SuperApscIndicator;->refreshState(Z)V

    return-void
.end method

.method static synthetic access$300(Landroid/app/Activity;)V
    .locals 0

    invoke-static {p0}, Lorg/hongen/sonylutprobe/SuperApscIndicator;->refresh(Landroid/app/Activity;)V

    return-void
.end method

.method private static ensureView(Landroid/app/Activity;)V
    .locals 7

    sget-object v0, Lorg/hongen/sonylutprobe/SuperApscIndicator;->rootView:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/4 v3, -0x1

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v4, 0x41600000    # 14.0f

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 v4, 0x11

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setGravity(I)V

    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/high16 v5, 0x66000000

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v5, 0x40c00000    # 6.0f

    mul-float v5, v5, v0

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v4, 0x41000000    # 8.0f

    mul-float v4, v4, v0

    float-to-int v4, v4

    const/high16 v5, 0x40400000    # 3.0f

    mul-float v5, v5, v0

    float-to-int v5, v5

    invoke-virtual {v2, v4, v5, v4, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v5, v6, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    iput v4, v5, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    const/high16 v4, 0x42300000    # 44.0f

    mul-float v0, v0, v4

    float-to-int v0, v0

    iput v0, v5, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    invoke-virtual {v1, v2, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v0, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v1, v0}, Landroid/app/Activity;->addContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    sput-object v1, Lorg/hongen/sonylutprobe/SuperApscIndicator;->rootView:Landroid/widget/FrameLayout;

    sput-object v2, Lorg/hongen/sonylutprobe/SuperApscIndicator;->label:Landroid/widget/TextView;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    const/4 p0, 0x0

    sput-object p0, Lorg/hongen/sonylutprobe/SuperApscIndicator;->rootView:Landroid/widget/FrameLayout;

    sput-object p0, Lorg/hongen/sonylutprobe/SuperApscIndicator;->label:Landroid/widget/TextView;

    :goto_0
    return-void
.end method

.method public static expectToggle(Landroid/app/Activity;)V
    .locals 4

    if-eqz p0, :cond_5

    invoke-static {}, Lorg/hongen/sonylutprobe/SuperApscIndicator;->isMovieMode()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    sget-object v0, Lorg/hongen/sonylutprobe/SuperApscIndicator;->lastState:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1

    invoke-static {}, Lorg/hongen/sonylutprobe/SuperApscIndicator;->readApscMode()Ljava/lang/String;

    move-result-object v0

    :cond_1
    const-string v1, "on"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const-string v3, "off"

    if-eqz v2, :cond_2

    move-object v1, v3

    goto :goto_0

    :cond_2
    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_0

    :cond_3
    const-string v1, ""

    :goto_0
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_4

    return-void

    :cond_4
    sput-object v1, Lorg/hongen/sonylutprobe/SuperApscIndicator;->lastState:Ljava/lang/String;

    const-wide/16 v0, 0x0

    sput-wide v0, Lorg/hongen/sonylutprobe/SuperApscIndicator;->lastRead:J

    invoke-static {p0}, Lorg/hongen/sonylutprobe/SuperApscIndicator;->refresh(Landroid/app/Activity;)V

    :cond_5
    :goto_1
    return-void
.end method

.method private static hide()V
    .locals 2

    sget-object v0, Lorg/hongen/sonylutprobe/SuperApscIndicator;->rootView:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method public static isMovieMode()Z
    .locals 4

    const/4 v0, 0x0

    :try_start_0
    const-string v1, "org.hongen.sonylutprobe.SuperApsc"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "isMovieModeForMenu"

    new-array v3, v0, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    const/4 v2, 0x0

    new-array v3, v0, [Ljava/lang/Object;

    invoke-virtual {v1, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v2, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return v0
.end method

.method private static isRecording()Z
    .locals 4

    const/4 v0, 0x0

    :try_start_0
    const-string v1, "com.sony.imaging.app.base.shooting.movie.MovieShootingExecutor"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "isMovieRecording"

    new-array v3, v0, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    const/4 v2, 0x0

    new-array v3, v0, [Ljava/lang/Object;

    invoke-virtual {v1, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v2, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return v0
.end method

.method public static onKey(Landroid/app/Activity;Landroid/view/KeyEvent;)V
    .locals 0

    if-eqz p0, :cond_4

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-eqz p1, :cond_1

    return-void

    :cond_1
    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object p1, Lorg/hongen/sonylutprobe/SuperApscIndicator;->activityRef:Ljava/lang/ref/WeakReference;

    invoke-static {}, Lorg/hongen/sonylutprobe/SuperApscIndicator;->isMovieMode()Z

    move-result p1

    if-nez p1, :cond_2

    invoke-static {}, Lorg/hongen/sonylutprobe/SuperApscIndicator;->hide()V

    return-void

    :cond_2
    sget-object p1, Lorg/hongen/sonylutprobe/SuperApscIndicator;->lastState:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-nez p1, :cond_3

    const/4 p1, 0x1

    invoke-static {p1}, Lorg/hongen/sonylutprobe/SuperApscIndicator;->refreshState(Z)V

    :cond_3
    invoke-static {p0}, Lorg/hongen/sonylutprobe/SuperApscIndicator;->refresh(Landroid/app/Activity;)V

    :cond_4
    :goto_0
    return-void
.end method

.method private static readApscMode()Ljava/lang/String;
    .locals 11

    const-string v0, "apsc_mode_condition"

    const-string v1, ""

    const-string v2, "getInstance"

    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x0

    :try_start_0
    const-string v6, "com.sony.imaging.app.base.shooting.camera.ApscModeController"

    invoke-static {v6}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    new-array v7, v5, [Ljava/lang/Class;

    invoke-virtual {v6, v2, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v7

    new-array v8, v5, [Ljava/lang/Object;

    invoke-virtual {v7, v3, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    const-string v8, "isAvailable"

    new-array v9, v4, [Ljava/lang/Class;

    const-class v10, Ljava/lang/String;

    aput-object v10, v9, v5

    invoke-virtual {v6, v8, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v8

    new-array v9, v4, [Ljava/lang/Object;

    aput-object v0, v9, v5

    invoke-virtual {v8, v7, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    sget-object v9, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v9, v8}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_0

    const-string v8, "getValue"

    new-array v9, v4, [Ljava/lang/Class;

    const-class v10, Ljava/lang/String;

    aput-object v10, v9, v5

    invoke-virtual {v6, v8, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    new-array v8, v4, [Ljava/lang/Object;

    aput-object v0, v8, v5

    invoke-virtual {v6, v7, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    sget-object v6, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    :cond_0
    :try_start_1
    const-string v0, "com.sony.imaging.app.base.shooting.camera.CameraSetting"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    new-array v6, v5, [Ljava/lang/Class;

    invoke-virtual {v0, v2, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v6, v5, [Ljava/lang/Object;

    invoke-virtual {v2, v3, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    const-string v3, "getCamera"

    new-array v6, v5, [Ljava/lang/Class;

    invoke-virtual {v0, v3, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v3, v5, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "getNormalCamera"

    new-array v6, v5, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, v5, [Ljava/lang/Object;

    invoke-virtual {v2, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "getParameters"

    new-array v6, v5, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, v5, [Ljava/lang/Object;

    invoke-virtual {v2, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "get"

    new-array v6, v4, [Ljava/lang/Class;

    const-class v7, Ljava/lang/String;

    aput-object v7, v6, v5

    invoke-virtual {v2, v3, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, v4, [Ljava/lang/Object;

    const-string v4, "apsc-mode"

    aput-object v4, v3, v5

    invoke-virtual {v2, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_1

    return-object v1

    :cond_1
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    return-object v0

    :catchall_1
    return-object v1
.end method

.method private static refresh(Landroid/app/Activity;)V
    .locals 1

    if-eqz p0, :cond_5

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    invoke-static {p0}, Lorg/hongen/sonylutprobe/SuperApscIndicator;->ensureView(Landroid/app/Activity;)V

    sget-object p0, Lorg/hongen/sonylutprobe/SuperApscIndicator;->rootView:Landroid/widget/FrameLayout;

    if-nez p0, :cond_1

    return-void

    :cond_1
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/widget/FrameLayout;->setVisibility(I)V

    sget-object p0, Lorg/hongen/sonylutprobe/SuperApscIndicator;->label:Landroid/widget/TextView;

    if-eqz p0, :cond_4

    sget-object p0, Lorg/hongen/sonylutprobe/SuperApscIndicator;->lastState:Ljava/lang/String;

    const-string v0, "on"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    const-string p0, "APS-C"

    goto :goto_0

    :cond_2
    sget-object p0, Lorg/hongen/sonylutprobe/SuperApscIndicator;->lastState:Ljava/lang/String;

    const-string v0, "off"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const-string p0, "\u5168\u753b\u5e45"

    goto :goto_0

    :cond_3
    const-string p0, "\u753b\u5e45"

    :goto_0
    sget-object v0, Lorg/hongen/sonylutprobe/SuperApscIndicator;->label:Landroid/widget/TextView;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_4
    return-void

    :cond_5
    :goto_1
    invoke-static {}, Lorg/hongen/sonylutprobe/SuperApscIndicator;->hide()V

    return-void
.end method

.method public static refreshSoon(Landroid/app/Activity;)V
    .locals 3

    if-eqz p0, :cond_0

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lorg/hongen/sonylutprobe/SuperApscIndicator;->activityRef:Ljava/lang/ref/WeakReference;

    :cond_0
    sget-object p0, Lorg/hongen/sonylutprobe/SuperApscIndicator;->HANDLER:Landroid/os/Handler;

    new-instance v0, Lorg/hongen/sonylutprobe/SuperApscIndicator$1;

    invoke-direct {v0}, Lorg/hongen/sonylutprobe/SuperApscIndicator$1;-><init>()V

    const-wide/16 v1, 0xc80

    invoke-virtual {p0, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private static refreshSoon2()V
    .locals 4

    sget-object v0, Lorg/hongen/sonylutprobe/SuperApscIndicator;->HANDLER:Landroid/os/Handler;

    new-instance v1, Lorg/hongen/sonylutprobe/SuperApscIndicator$2;

    invoke-direct {v1}, Lorg/hongen/sonylutprobe/SuperApscIndicator$2;-><init>()V

    const-wide/16 v2, 0xa28

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private static refreshState(Z)V
    .locals 7

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    if-nez p0, :cond_0

    sget-wide v2, Lorg/hongen/sonylutprobe/SuperApscIndicator;->lastRead:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x9c4

    cmp-long v6, v2, v4

    if-gez v6, :cond_0

    return-void

    :cond_0
    if-nez p0, :cond_1

    invoke-static {}, Lorg/hongen/sonylutprobe/SuperApscIndicator;->isRecording()Z

    move-result p0

    if-eqz p0, :cond_1

    sget-object p0, Lorg/hongen/sonylutprobe/SuperApscIndicator;->lastState:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-lez p0, :cond_1

    return-void

    :cond_1
    sput-wide v0, Lorg/hongen/sonylutprobe/SuperApscIndicator;->lastRead:J

    invoke-static {}, Lorg/hongen/sonylutprobe/SuperApscIndicator;->readApscMode()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_2

    sput-object p0, Lorg/hongen/sonylutprobe/SuperApscIndicator;->lastState:Ljava/lang/String;

    :cond_2
    return-void
.end method
