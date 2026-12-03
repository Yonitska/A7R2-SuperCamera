.class public final Lorg/hongen/sonylutprobe/SuperNativeModes;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/hongen/sonylutprobe/SuperNativeModes$Mode;,
        Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay;
    }
.end annotation


# static fields
.field private static final MODES:[Lorg/hongen/sonylutprobe/SuperNativeModes$Mode;

.field private static volatile overlay:Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    const/16 v0, 0xb

    new-array v0, v0, [Lorg/hongen/sonylutprobe/SuperNativeModes$Mode;

    new-instance v1, Lorg/hongen/sonylutprobe/SuperNativeModes$Mode;

    const-string v2, "\u5173\u95ed / \u6062\u590d\u666e\u901a\u62cd\u6444"

    const-string v3, "off"

    invoke-direct {v1, v2, v3}, Lorg/hongen/sonylutprobe/SuperNativeModes$Mode;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x0

    aput-object v1, v0, v2

    new-instance v1, Lorg/hongen/sonylutprobe/SuperNativeModes$Mode;

    const-string v2, "\u591c\u666f \u00b7 \u624b\u6301\uff08\u591a\u5e27\u964d\u566a\uff09"

    const-string v3, "scene:hand_held_twilight"

    invoke-direct {v1, v2, v3}, Lorg/hongen/sonylutprobe/SuperNativeModes$Mode;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x1

    aput-object v1, v0, v2

    new-instance v1, Lorg/hongen/sonylutprobe/SuperNativeModes$Mode;

    const-string v2, "\u591c\u666f \u00b7 \u9ad8\u611f\uff08\u591a\u5e27\u964d\u566a\uff09"

    const-string v3, "scene:high-sensitivity"

    invoke-direct {v1, v2, v3}, Lorg/hongen/sonylutprobe/SuperNativeModes$Mode;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x2

    aput-object v1, v0, v2

    new-instance v1, Lorg/hongen/sonylutprobe/SuperNativeModes$Mode;

    const-string v2, "\u591c\u666f \u00b7 \u9ec4\u660f\uff08\u957f\u66dd\u5149\u503e\u5411\uff09"

    const-string v3, "scene:twilight"

    invoke-direct {v1, v2, v3}, Lorg/hongen/sonylutprobe/SuperNativeModes$Mode;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x3

    aput-object v1, v0, v2

    new-instance v1, Lorg/hongen/sonylutprobe/SuperNativeModes$Mode;

    const-string v2, "HDR \u00b7 \u80cc\u5149\u4fee\u6b63"

    const-string v3, "scene:back-light"

    invoke-direct {v1, v2, v3}, Lorg/hongen/sonylutprobe/SuperNativeModes$Mode;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x4

    aput-object v1, v0, v2

    new-instance v1, Lorg/hongen/sonylutprobe/SuperNativeModes$Mode;

    const-string v2, "HDR \u00b7 \u81ea\u52a8"

    const-string v3, "hdr:HdrAuto"

    invoke-direct {v1, v2, v3}, Lorg/hongen/sonylutprobe/SuperNativeModes$Mode;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x5

    aput-object v1, v0, v2

    new-instance v1, Lorg/hongen/sonylutprobe/SuperNativeModes$Mode;

    const-string v2, "DRO \u00b7 \u81ea\u52a8\uff08\u6697\u90e8\u63d0\u4eae\uff09"

    const-string v3, "dro:DroAuto"

    invoke-direct {v1, v2, v3}, Lorg/hongen/sonylutprobe/SuperNativeModes$Mode;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x6

    aput-object v1, v0, v2

    new-instance v1, Lorg/hongen/sonylutprobe/SuperNativeModes$Mode;

    const-string v2, "DRO \u00b7 Lv2"

    const-string v3, "dro:DroL2"

    invoke-direct {v1, v2, v3}, Lorg/hongen/sonylutprobe/SuperNativeModes$Mode;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x7

    aput-object v1, v0, v2

    new-instance v1, Lorg/hongen/sonylutprobe/SuperNativeModes$Mode;

    const-string v2, "DRO \u00b7 Lv4"

    const-string v3, "dro:DroL4"

    invoke-direct {v1, v2, v3}, Lorg/hongen/sonylutprobe/SuperNativeModes$Mode;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0x8

    aput-object v1, v0, v2

    new-instance v1, Lorg/hongen/sonylutprobe/SuperNativeModes$Mode;

    const-string v2, "\u4eba\u50cf \u00b7 \u67d4\u80a4"

    const-string v3, "scene:soft-skin"

    invoke-direct {v1, v2, v3}, Lorg/hongen/sonylutprobe/SuperNativeModes$Mode;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0x9

    aput-object v1, v0, v2

    new-instance v1, Lorg/hongen/sonylutprobe/SuperNativeModes$Mode;

    const-string v2, "\u901a\u900f \u00b7 DRO Lv3"

    const-string v3, "dro:DroL3"

    invoke-direct {v1, v2, v3}, Lorg/hongen/sonylutprobe/SuperNativeModes$Mode;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0xa

    aput-object v1, v0, v2

    sput-object v0, Lorg/hongen/sonylutprobe/SuperNativeModes;->MODES:[Lorg/hongen/sonylutprobe/SuperNativeModes$Mode;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$002(Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay;)Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay;
    .locals 0

    sput-object p0, Lorg/hongen/sonylutprobe/SuperNativeModes;->overlay:Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay;

    return-object p0
.end method

.method static synthetic access$100()[Lorg/hongen/sonylutprobe/SuperNativeModes$Mode;
    .locals 1

    sget-object v0, Lorg/hongen/sonylutprobe/SuperNativeModes;->MODES:[Lorg/hongen/sonylutprobe/SuperNativeModes$Mode;

    return-object v0
.end method

.method static synthetic access$200(Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    invoke-static {p0}, Lorg/hongen/sonylutprobe/SuperNativeModes;->applyNative(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static applyNative(Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, "off"

    const/4 v1, 0x1

    invoke-static {v1}, Lorg/hongen/sonylutprobe/SuperNativeModes;->menuState(Z)V

    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v3, "program-auto"

    if-eqz v2, :cond_0

    :try_start_1
    invoke-static {v3}, Lorg/hongen/sonylutprobe/SuperNativeModes;->setExposureMode(Ljava/lang/String;)V

    invoke-static {v0}, Lorg/hongen/sonylutprobe/SuperNativeModes;->droHdr(Ljava/lang/String;)V

    const-string p0, "\u5df2\u6062\u590d\u666e\u901a\u62cd\u6444"
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    invoke-static {v1}, Lorg/hongen/sonylutprobe/SuperNativeModes;->menuState(Z)V

    return-object p0

    :cond_0
    :try_start_2
    const-string v2, "scene:"

    invoke-virtual {p0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v2, 0x6

    invoke-virtual {p0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0}, Lorg/hongen/sonylutprobe/SuperNativeModes;->droHdr(Ljava/lang/String;)V

    invoke-static {p0}, Lorg/hongen/sonylutprobe/SuperNativeModes;->setScene(Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5df2\u5e94\u7528\u573a\u666f: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    invoke-static {v1}, Lorg/hongen/sonylutprobe/SuperNativeModes;->menuState(Z)V

    return-object p0

    :cond_1
    :try_start_3
    const-string v0, "hdr:"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v2, 0x4

    if-eqz v0, :cond_2

    invoke-static {v3}, Lorg/hongen/sonylutprobe/SuperNativeModes;->setExposureMode(Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/hongen/sonylutprobe/SuperNativeModes;->droHdr(Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u5df2\u5e94\u7528 HDR: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    invoke-static {v1}, Lorg/hongen/sonylutprobe/SuperNativeModes;->menuState(Z)V

    return-object p0

    :cond_2
    :try_start_4
    const-string v0, "dro:"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-static {v3}, Lorg/hongen/sonylutprobe/SuperNativeModes;->setExposureMode(Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/hongen/sonylutprobe/SuperNativeModes;->droHdr(Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u5df2\u5e94\u7528 DRO: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    invoke-static {v1}, Lorg/hongen/sonylutprobe/SuperNativeModes;->menuState(Z)V

    return-object p0

    :cond_3
    :try_start_5
    const-string p0, "\u672a\u77e5\u6a21\u5f0f"
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    invoke-static {v1}, Lorg/hongen/sonylutprobe/SuperNativeModes;->menuState(Z)V

    return-object p0

    :catchall_0
    move-exception p0

    invoke-static {v1}, Lorg/hongen/sonylutprobe/SuperNativeModes;->menuState(Z)V

    throw p0
.end method

.method private static droHdr(Ljava/lang/String;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, "com.sony.imaging.app.base.shooting.camera.DROAutoHDRController"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    const-string v3, "getInstance"

    invoke-virtual {v0, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, v1, [Ljava/lang/Object;

    const/4 v4, 0x0

    invoke-virtual {v2, v4, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    const/4 v3, 0x2

    new-array v4, v3, [Ljava/lang/Class;

    const-class v5, Ljava/lang/String;

    aput-object v5, v4, v1

    const-class v5, Ljava/lang/String;

    const/4 v6, 0x1

    aput-object v5, v4, v6

    const-string v5, "setValue"

    invoke-virtual {v0, v5, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v3, v3, [Ljava/lang/Object;

    const-string v4, "DroHdr"

    aput-object v4, v3, v1

    aput-object p0, v3, v6

    invoke-virtual {v0, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public static handleKey(Landroid/app/Activity;Landroid/view/KeyEvent;)Z
    .locals 0

    sget-object p0, Lorg/hongen/sonylutprobe/SuperNativeModes;->overlay:Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay;

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay;->handle(Landroid/view/KeyEvent;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static menuState(Z)V
    .locals 6

    :try_start_0
    const-string v0, "com.yuki.imaging.app.pictureeffectplus.shooting.PictureEffectEEState"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "setIsMenuStateAdd"

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    sget-object v4, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    aput-object p0, v2, v5

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private static setExposureMode(Ljava/lang/String;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, "com.sony.imaging.app.base.shooting.camera.ExposureModeController"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    const-string v3, "getInstance"

    invoke-virtual {v0, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, v1, [Ljava/lang/Object;

    const/4 v4, 0x0

    invoke-virtual {v2, v4, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    const/4 v3, 0x2

    new-array v4, v3, [Ljava/lang/Class;

    const-class v5, Ljava/lang/String;

    aput-object v5, v4, v1

    const-class v5, Ljava/lang/String;

    const/4 v6, 0x1

    aput-object v5, v4, v6

    const-string v5, "setValue"

    invoke-virtual {v0, v5, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v3, v3, [Ljava/lang/Object;

    const-string v4, "ExposureMode"

    aput-object v4, v3, v1

    aput-object p0, v3, v6

    invoke-virtual {v0, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static setScene(Ljava/lang/String;)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, "com.sony.imaging.app.base.shooting.camera.ExposureModeController"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    const-string v3, "getInstance"

    invoke-virtual {v0, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, v1, [Ljava/lang/Object;

    const/4 v4, 0x0

    invoke-virtual {v2, v4, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    const/4 v3, 0x2

    new-array v4, v3, [Ljava/lang/Class;

    const-class v5, Ljava/lang/String;

    aput-object v5, v4, v1

    const-class v5, Ljava/lang/String;

    const/4 v6, 0x1

    aput-object v5, v4, v6

    const-string v5, "setValue"

    invoke-virtual {v0, v5, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    new-array v7, v3, [Ljava/lang/Object;

    const-string v8, "ExposureMode"

    aput-object v8, v7, v1

    const-string v8, "SceneSelectionMode"

    aput-object v8, v7, v6

    invoke-virtual {v4, v2, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    new-array v4, v3, [Ljava/lang/Class;

    const-class v7, Ljava/lang/String;

    aput-object v7, v4, v1

    const-class v7, Ljava/lang/String;

    aput-object v7, v4, v6

    invoke-virtual {v0, v5, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v8, v3, v1

    aput-object p0, v3, v6

    invoke-virtual {v0, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public static show(Landroid/app/Activity;)V
    .locals 1

    sget-object v0, Lorg/hongen/sonylutprobe/SuperNativeModes;->overlay:Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay;

    if-eqz v0, :cond_0

    sget-object p0, Lorg/hongen/sonylutprobe/SuperNativeModes;->overlay:Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay;

    invoke-virtual {p0}, Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay;->close()V

    return-void

    :cond_0
    new-instance v0, Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay;

    invoke-direct {v0, p0}, Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay;-><init>(Landroid/app/Activity;)V

    sput-object v0, Lorg/hongen/sonylutprobe/SuperNativeModes;->overlay:Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay;

    invoke-virtual {v0}, Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay;->show()V

    return-void
.end method

.method public static showAttached()V
    .locals 1

    invoke-static {}, Lorg/hongen/sonylutprobe/SuperDebug;->currentActivity()Landroid/app/Activity;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {v0}, Lorg/hongen/sonylutprobe/SuperNativeModes;->show(Landroid/app/Activity;)V

    :cond_0
    return-void
.end method
