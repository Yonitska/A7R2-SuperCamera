.class public final Lorg/hongen/sonylutprobe/SuperDebug;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/hongen/sonylutprobe/SuperDebug$Overlay;
    }
.end annotation


# static fields
.field private static volatile current:Landroid/app/Activity;

.field private static volatile overlay:Lorg/hongen/sonylutprobe/SuperDebug$Overlay;


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$002(Lorg/hongen/sonylutprobe/SuperDebug$Overlay;)Lorg/hongen/sonylutprobe/SuperDebug$Overlay;
    .locals 0

    sput-object p0, Lorg/hongen/sonylutprobe/SuperDebug;->overlay:Lorg/hongen/sonylutprobe/SuperDebug$Overlay;

    return-object p0
.end method

.method static currentActivity()Landroid/app/Activity;
    .locals 1

    sget-object v0, Lorg/hongen/sonylutprobe/SuperDebug;->current:Landroid/app/Activity;

    return-object v0
.end method

.method public static handleKey(Landroid/app/Activity;Landroid/view/KeyEvent;)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    sput-object p0, Lorg/hongen/sonylutprobe/SuperDebug;->current:Landroid/app/Activity;

    invoke-static {p0, p1}, Lorg/hongen/sonylutprobe/SuperNativeModes;->handleKey(Landroid/app/Activity;Landroid/view/KeyEvent;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    return v2

    :cond_1
    invoke-static {p0, p1}, Lorg/hongen/sonylutprobe/SuperFocusPoint;->handleKey(Landroid/app/Activity;Landroid/view/KeyEvent;)Z

    move-result v1

    if-eqz v1, :cond_2

    return v2

    :cond_2
    invoke-static {p0, p1}, Lorg/hongen/sonylutprobe/SuperFilmPicker;->handleKey(Landroid/app/Activity;Landroid/view/KeyEvent;)Z

    move-result v1

    if-eqz v1, :cond_3

    return v2

    :cond_3
    sget-object v1, Lorg/hongen/sonylutprobe/SuperDebug;->overlay:Lorg/hongen/sonylutprobe/SuperDebug$Overlay;

    if-eqz v1, :cond_4

    invoke-virtual {v1, p1}, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->handle(Landroid/view/KeyEvent;)Z

    move-result p0

    return p0

    :cond_4
    invoke-static {p0, p1}, Lorg/hongen/sonylutprobe/SuperFocusPoint;->handleDown(Landroid/app/Activity;Landroid/view/KeyEvent;)Z

    move-result v1

    if-eqz v1, :cond_5

    return v2

    :cond_5
    invoke-static {p0, p1}, Lorg/hongen/sonylutprobe/SuperApsc;->handleLeft(Landroid/app/Activity;Landroid/view/KeyEvent;)Z

    move-result p0

    if-eqz p0, :cond_6

    return v2

    :cond_6
    return v0
.end method

.method public static show(Landroid/app/Activity;)V
    .locals 1

    sput-object p0, Lorg/hongen/sonylutprobe/SuperDebug;->current:Landroid/app/Activity;

    sget-object v0, Lorg/hongen/sonylutprobe/SuperDebug;->overlay:Lorg/hongen/sonylutprobe/SuperDebug$Overlay;

    if-eqz v0, :cond_0

    sget-object p0, Lorg/hongen/sonylutprobe/SuperDebug;->overlay:Lorg/hongen/sonylutprobe/SuperDebug$Overlay;

    invoke-virtual {p0}, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->close()V

    return-void

    :cond_0
    new-instance v0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;

    invoke-direct {v0, p0}, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;-><init>(Landroid/app/Activity;)V

    sput-object v0, Lorg/hongen/sonylutprobe/SuperDebug;->overlay:Lorg/hongen/sonylutprobe/SuperDebug$Overlay;

    invoke-virtual {v0}, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->show()V

    return-void
.end method

.method public static showAttached()V
    .locals 1

    sget-object v0, Lorg/hongen/sonylutprobe/SuperDebug;->current:Landroid/app/Activity;

    if-eqz v0, :cond_0

    invoke-static {v0}, Lorg/hongen/sonylutprobe/SuperDebug;->show(Landroid/app/Activity;)V

    :cond_0
    return-void
.end method
