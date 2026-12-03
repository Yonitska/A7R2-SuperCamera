.class public final Lorg/hongen/sonylutprobe/SuperFocusPoint;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;
    }
.end annotation


# static fields
.field private static volatile overlay:Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$002(Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;)Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;
    .locals 0

    sput-object p0, Lorg/hongen/sonylutprobe/SuperFocusPoint;->overlay:Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;

    return-object p0
.end method

.method public static handleDown(Landroid/app/Activity;Landroid/view/KeyEvent;)Z
    .locals 3

    sget-object v0, Lorg/hongen/sonylutprobe/SuperFocusPoint;->overlay:Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;

    const/4 v1, 0x0

    if-nez v0, :cond_5

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_5

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getScanCode()I

    move-result v0

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p1

    const/16 v2, 0x6c

    if-eq v0, v2, :cond_2

    const/16 v0, 0x14

    if-eq p1, v0, :cond_2

    return v1

    :cond_2
    invoke-static {}, Lorg/hongen/sonylutprobe/SuperPlaybackGuard;->active()Z

    move-result p1

    if-eqz p1, :cond_3

    return v1

    :cond_3
    invoke-static {}, Lorg/hongen/sonylutprobe/SuperFocusPoint;->menuAddsState()Z

    move-result p1

    if-nez p1, :cond_4

    return v1

    :cond_4
    new-instance p1, Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;

    invoke-direct {p1, p0}, Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;-><init>(Landroid/app/Activity;)V

    sput-object p1, Lorg/hongen/sonylutprobe/SuperFocusPoint;->overlay:Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;

    invoke-virtual {p1}, Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;->show()V

    const/4 p0, 0x1

    return p0

    :cond_5
    :goto_0
    return v1
.end method

.method public static handleKey(Landroid/app/Activity;Landroid/view/KeyEvent;)Z
    .locals 0

    sget-object p0, Lorg/hongen/sonylutprobe/SuperFocusPoint;->overlay:Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;->handle(Landroid/view/KeyEvent;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static menuAddsState()Z
    .locals 2

    :try_start_0
    const-string v0, "com.yuki.imaging.app.pictureeffectplus.shooting.PictureEffectEEState"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "mMenuStateAdd"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    :catchall_0
    const/4 v0, 0x1

    return v0
.end method

.method public static show(Landroid/app/Activity;)V
    .locals 1

    if-nez p0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lorg/hongen/sonylutprobe/SuperFocusPoint;->overlay:Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;

    if-eqz v0, :cond_1

    sget-object p0, Lorg/hongen/sonylutprobe/SuperFocusPoint;->overlay:Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;

    invoke-virtual {p0}, Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;->close()V

    return-void

    :cond_1
    new-instance v0, Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;

    invoke-direct {v0, p0}, Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;-><init>(Landroid/app/Activity;)V

    sput-object v0, Lorg/hongen/sonylutprobe/SuperFocusPoint;->overlay:Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;

    invoke-virtual {v0}, Lorg/hongen/sonylutprobe/SuperFocusPoint$Overlay;->show()V

    return-void
.end method
