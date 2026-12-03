.class public final Lorg/hongen/sonylutprobe/SuperBoot;
.super Ljava/lang/Object;


# static fields
.field private static volatile started:Z


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Ljava/lang/Object;Ljava/lang/String;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    invoke-static {p0, p1}, Lorg/hongen/sonylutprobe/SuperBoot;->fieldBool(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private static fieldBool(Ljava/lang/Object;Ljava/lang/String;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static start(Landroid/content/Context;)V
    .locals 3

    sget-boolean v0, Lorg/hongen/sonylutprobe/SuperBoot;->started:Z

    if-nez v0, :cond_1

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, Lorg/hongen/sonylutprobe/SuperBoot;->started:Z

    invoke-static {}, Lorg/hongen/sonylutprobe/CrashLog;->install()V

    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lorg/hongen/sonylutprobe/SuperBoot$1;

    invoke-direct {v2, p0}, Lorg/hongen/sonylutprobe/SuperBoot$1;-><init>(Landroid/content/Context;)V

    const-string p0, "super-boot"

    invoke-direct {v1, v2, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    :cond_1
    :goto_0
    return-void
.end method
