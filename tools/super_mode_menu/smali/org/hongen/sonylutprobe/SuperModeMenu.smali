.class public final Lorg/hongen/sonylutprobe/SuperModeMenu;
.super Ljava/lang/Object;


# static fields
.field private static final MODES:[[Ljava/lang/String;

.field private static final PREFIX:Ljava/lang/String; = "SuperMode_"


# direct methods
.method static constructor <clinit>()V
    .locals 7

    const/16 v0, 0xb

    new-array v0, v0, [[Ljava/lang/String;

    const/4 v1, 0x3

    new-array v2, v1, [Ljava/lang/String;

    const-string v3, "SuperMode_Off"

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const-string v3, "\u5173\u95ed\u7279\u6b8a\u6a21\u5f0f"

    const/4 v5, 0x1

    aput-object v3, v2, v5

    const-string v3, "off"

    const/4 v6, 0x2

    aput-object v3, v2, v6

    aput-object v2, v0, v4

    new-array v2, v1, [Ljava/lang/String;

    const-string v3, "SuperMode_NightHandheld"

    aput-object v3, v2, v4

    const-string v3, "\u591c\u666f\u00b7\u624b\u6301"

    aput-object v3, v2, v5

    const-string v3, "scene:hand_held_twilight"

    aput-object v3, v2, v6

    aput-object v2, v0, v5

    new-array v2, v1, [Ljava/lang/String;

    const-string v3, "SuperMode_NightHighSens"

    aput-object v3, v2, v4

    const-string v3, "\u591c\u666f\u00b7\u9ad8\u611f"

    aput-object v3, v2, v5

    const-string v3, "scene:high-sensitivity"

    aput-object v3, v2, v6

    aput-object v2, v0, v6

    new-array v2, v1, [Ljava/lang/String;

    const-string v3, "SuperMode_NightTwilight"

    aput-object v3, v2, v4

    const-string v3, "\u591c\u666f\u00b7\u9ec4\u660f"

    aput-object v3, v2, v5

    const-string v3, "scene:twilight"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    new-array v2, v1, [Ljava/lang/String;

    const-string v3, "SuperMode_HdrBacklight"

    aput-object v3, v2, v4

    const-string v3, "HDR\u00b7\u80cc\u5149\u4fee\u6b63"

    aput-object v3, v2, v5

    const-string v3, "scene:back-light"

    aput-object v3, v2, v6

    const/4 v3, 0x4

    aput-object v2, v0, v3

    new-array v2, v1, [Ljava/lang/String;

    const-string v3, "SuperMode_HdrAuto"

    aput-object v3, v2, v4

    const-string v3, "HDR\u00b7\u81ea\u52a8"

    aput-object v3, v2, v5

    const-string v3, "hdr:HdrAuto"

    aput-object v3, v2, v6

    const/4 v3, 0x5

    aput-object v2, v0, v3

    new-array v2, v1, [Ljava/lang/String;

    const-string v3, "SuperMode_DroAuto"

    aput-object v3, v2, v4

    const-string v3, "DRO\u00b7\u81ea\u52a8"

    aput-object v3, v2, v5

    const-string v3, "dro:DroAuto"

    aput-object v3, v2, v6

    const/4 v3, 0x6

    aput-object v2, v0, v3

    new-array v2, v1, [Ljava/lang/String;

    const-string v3, "SuperMode_DroL2"

    aput-object v3, v2, v4

    const-string v3, "DRO\u00b7Lv2"

    aput-object v3, v2, v5

    const-string v3, "dro:DroL2"

    aput-object v3, v2, v6

    const/4 v3, 0x7

    aput-object v2, v0, v3

    new-array v2, v1, [Ljava/lang/String;

    const-string v3, "SuperMode_DroL3"

    aput-object v3, v2, v4

    const-string v3, "DRO\u00b7Lv3"

    aput-object v3, v2, v5

    const-string v3, "dro:DroL3"

    aput-object v3, v2, v6

    const/16 v3, 0x8

    aput-object v2, v0, v3

    new-array v2, v1, [Ljava/lang/String;

    const-string v3, "SuperMode_DroL4"

    aput-object v3, v2, v4

    const-string v3, "DRO\u00b7Lv4"

    aput-object v3, v2, v5

    const-string v3, "dro:DroL4"

    aput-object v3, v2, v6

    const/16 v3, 0x9

    aput-object v2, v0, v3

    new-array v1, v1, [Ljava/lang/String;

    const-string v2, "SuperMode_Portrait"

    aput-object v2, v1, v4

    const-string v2, "\u4eba\u50cf\u00b7\u67d4\u80a4"

    aput-object v2, v1, v5

    const-string v2, "scene:soft-skin"

    aput-object v2, v1, v6

    const/16 v2, 0xa

    aput-object v1, v0, v2

    sput-object v0, Lorg/hongen/sonylutprobe/SuperModeMenu;->MODES:[[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Landroid/app/Activity;
    .locals 1

    invoke-static {}, Lorg/hongen/sonylutprobe/SuperModeMenu;->activity()Landroid/app/Activity;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$100()[[Ljava/lang/String;
    .locals 1

    sget-object v0, Lorg/hongen/sonylutprobe/SuperModeMenu;->MODES:[[Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$200(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1}, Lorg/hongen/sonylutprobe/SuperModeMenu;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method

.method private static activity()Landroid/app/Activity;
    .locals 5

    const/4 v0, 0x0

    :try_start_0
    const-string v1, "org.hongen.sonylutprobe.SuperActivity"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "get"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/Activity;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v1

    :catchall_0
    return-object v0
.end method

.method public static applyDelayed(Ljava/lang/String;)V
    .locals 2

    invoke-static {p0}, Lorg/hongen/sonylutprobe/SuperModeMenu;->index(Ljava/lang/String;)I

    move-result p0

    if-gez p0, :cond_0

    return-void

    :cond_0
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lorg/hongen/sonylutprobe/SuperModeMenu$1;

    invoke-direct {v1, p0}, Lorg/hongen/sonylutprobe/SuperModeMenu$1;-><init>(I)V

    const-string p0, "super-mode-menu"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private static index(Ljava/lang/String;)I
    .locals 5

    const/4 v0, -0x1

    if-nez p0, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    sget-object v3, Lorg/hongen/sonylutprobe/SuperModeMenu;->MODES:[[Ljava/lang/String;

    array-length v4, v3

    if-ge v2, v4, :cond_2

    aget-object v3, v3, v2

    aget-object v3, v3, v1

    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    return v2

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return v0
.end method

.method public static isMode(Ljava/lang/String;)Z
    .locals 1

    if-eqz p0, :cond_0

    const-string v0, "SuperMode_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static label(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    invoke-static {p0}, Lorg/hongen/sonylutprobe/SuperModeMenu;->index(Ljava/lang/String;)I

    move-result p0

    if-gez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    sget-object v0, Lorg/hongen/sonylutprobe/SuperModeMenu;->MODES:[[Ljava/lang/String;

    aget-object p0, v0, p0

    const/4 v0, 0x1

    aget-object p0, p0, v0

    :goto_0
    return-object p0
.end method

.method private static toast(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    :try_start_0
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
