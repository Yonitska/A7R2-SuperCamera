.class public final Lorg/hongen/sonylutprobe/SuperFilmPicker;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;,
        Lorg/hongen/sonylutprobe/SuperFilmPicker$Item;
    }
.end annotation


# static fields
.field private static volatile overlay:Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$002(Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;)Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;
    .locals 0

    sput-object p0, Lorg/hongen/sonylutprobe/SuperFilmPicker;->overlay:Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;

    return-object p0
.end method

.method public static handleKey(Landroid/app/Activity;Landroid/view/KeyEvent;)Z
    .locals 0

    sget-object p0, Lorg/hongen/sonylutprobe/SuperFilmPicker;->overlay:Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->handle(Landroid/view/KeyEvent;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static show(Landroid/app/Activity;)V
    .locals 1

    sget-object v0, Lorg/hongen/sonylutprobe/SuperFilmPicker;->overlay:Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;

    if-eqz v0, :cond_0

    sget-object p0, Lorg/hongen/sonylutprobe/SuperFilmPicker;->overlay:Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;

    invoke-virtual {p0}, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->close()V

    return-void

    :cond_0
    new-instance v0, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;

    invoke-direct {v0, p0}, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;-><init>(Landroid/app/Activity;)V

    sput-object v0, Lorg/hongen/sonylutprobe/SuperFilmPicker;->overlay:Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;

    invoke-virtual {v0}, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->show()V

    return-void
.end method
