.class final Lorg/hongen/sonylutprobe/TweakTools;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/hongen/sonylutprobe/TweakTools$Status;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "SonyTweak"

.field private static final TELNET_CMD:[Ljava/lang/String;


# instance fields
.field private final connectivity:Landroid/net/ConnectivityManager;

.field private final context:Landroid/content/Context;

.field private infoLoaded:Z

.field private loadError:Ljava/lang/String;

.field private model:Ljava/lang/String;

.field private platform:Ljava/lang/String;

.field private region:Ljava/lang/String;

.field private serial:Ljava/lang/String;

.field private final wifi:Landroid/net/wifi/WifiManager;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "busybox"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "telnetd"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "-l"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "sh"

    aput-object v2, v0, v1

    sput-object v0, Lorg/hongen/sonylutprobe/TweakTools;->TELNET_CMD:[Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    iput-object v0, p0, Lorg/hongen/sonylutprobe/TweakTools;->model:Ljava/lang/String;

    iput-object v0, p0, Lorg/hongen/sonylutprobe/TweakTools;->region:Ljava/lang/String;

    iput-object v0, p0, Lorg/hongen/sonylutprobe/TweakTools;->serial:Ljava/lang/String;

    iput-object v0, p0, Lorg/hongen/sonylutprobe/TweakTools;->platform:Ljava/lang/String;

    iput-object v0, p0, Lorg/hongen/sonylutprobe/TweakTools;->loadError:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lorg/hongen/sonylutprobe/TweakTools;->context:Landroid/content/Context;

    const-string v0, "wifi"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/wifi/WifiManager;

    iput-object p1, p0, Lorg/hongen/sonylutprobe/TweakTools;->wifi:Landroid/net/wifi/WifiManager;

    iget-object p1, p0, Lorg/hongen/sonylutprobe/TweakTools;->context:Landroid/content/Context;

    const-string v0, "connectivity"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/ConnectivityManager;

    iput-object p1, p0, Lorg/hongen/sonylutprobe/TweakTools;->connectivity:Landroid/net/ConnectivityManager;

    return-void
.end method

.method static synthetic access$000(Lorg/hongen/sonylutprobe/TweakTools;)I
    .locals 0

    invoke-direct {p0}, Lorg/hongen/sonylutprobe/TweakTools;->telnetPid()I

    move-result p0

    return p0
.end method

.method static synthetic access$100(Lorg/hongen/sonylutprobe/TweakTools;)I
    .locals 0

    invoke-direct {p0}, Lorg/hongen/sonylutprobe/TweakTools;->adbPid()I

    move-result p0

    return p0
.end method

.method private adbPid()I
    .locals 3

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    invoke-direct {p0}, Lorg/hongen/sonylutprobe/TweakTools;->nativePath()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    invoke-static {v0}, Lcom/github/ma1co/openmemories/tweak/Procfs;->findProcess([Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method private loadInfo()V
    .locals 4

    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/hongen/sonylutprobe/TweakTools;->infoLoaded:Z

    :try_start_0
    sget-object v0, Lcom/github/ma1co/openmemories/tweak/NativeProperty$Key;->MODEL_NAME:Lcom/github/ma1co/openmemories/tweak/NativeProperty$Key;

    invoke-static {v0}, Lorg/hongen/sonylutprobe/TweakTools;->property(Lcom/github/ma1co/openmemories/tweak/NativeProperty$Key;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/hongen/sonylutprobe/TweakTools;->model:Ljava/lang/String;

    sget-object v0, Lcom/github/ma1co/openmemories/tweak/NativeProperty$Key;->BACKUP_REGION:Lcom/github/ma1co/openmemories/tweak/NativeProperty$Key;

    invoke-static {v0}, Lorg/hongen/sonylutprobe/TweakTools;->property(Lcom/github/ma1co/openmemories/tweak/NativeProperty$Key;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/hongen/sonylutprobe/TweakTools;->region:Ljava/lang/String;

    sget-object v0, Lcom/github/ma1co/openmemories/tweak/NativeProperty$Key;->SERIAL_NUMBER:Lcom/github/ma1co/openmemories/tweak/NativeProperty$Key;

    invoke-static {v0}, Lorg/hongen/sonylutprobe/TweakTools;->property(Lcom/github/ma1co/openmemories/tweak/NativeProperty$Key;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/hongen/sonylutprobe/TweakTools;->serial:Ljava/lang/String;

    sget-object v0, Lcom/github/ma1co/openmemories/tweak/NativeProperty$Key;->ANDROID_PLATFORM_VERSION:Lcom/github/ma1co/openmemories/tweak/NativeProperty$Key;

    invoke-static {v0}, Lorg/hongen/sonylutprobe/TweakTools;->property(Lcom/github/ma1co/openmemories/tweak/NativeProperty$Key;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/hongen/sonylutprobe/TweakTools;->platform:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_0

    const-string v2, ""

    goto :goto_0

    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, ": "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lorg/hongen/sonylutprobe/TweakTools;->loadError:Ljava/lang/String;

    const-string v1, "\u4e0d\u53ef\u7528"

    iput-object v1, p0, Lorg/hongen/sonylutprobe/TweakTools;->platform:Ljava/lang/String;

    iput-object v1, p0, Lorg/hongen/sonylutprobe/TweakTools;->serial:Ljava/lang/String;

    iput-object v1, p0, Lorg/hongen/sonylutprobe/TweakTools;->region:Ljava/lang/String;

    iput-object v1, p0, Lorg/hongen/sonylutprobe/TweakTools;->model:Ljava/lang/String;

    const-string v1, "SonyTweak"

    const-string v2, "info_unavailable"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_1
    return-void
.end method

.method private nativePath()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lorg/hongen/sonylutprobe/TweakTools;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    iget-object v1, v1, Landroid/content/pm/ApplicationInfo;->nativeLibraryDir:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/libadbd.so"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static property(Lcom/github/ma1co/openmemories/tweak/NativeProperty$Key;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    new-instance v0, Lcom/github/ma1co/openmemories/tweak/NativeProperty;

    invoke-direct {v0, p0}, Lcom/github/ma1co/openmemories/tweak/NativeProperty;-><init>(Lcom/github/ma1co/openmemories/tweak/NativeProperty$Key;)V

    invoke-virtual {v0}, Lcom/github/ma1co/openmemories/tweak/NativeProperty;->isAvailable()Z

    move-result p0

    if-nez p0, :cond_0

    const-string p0, "\u4e0d\u53ef\u7528"

    return-object p0

    :cond_0
    invoke-virtual {v0}, Lcom/github/ma1co/openmemories/tweak/NativeProperty;->getValue()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_1

    const-string p0, ""

    :cond_1
    return-object p0
.end method

.method private telnetPid()I
    .locals 1

    sget-object v0, Lorg/hongen/sonylutprobe/TweakTools;->TELNET_CMD:[Ljava/lang/String;

    invoke-static {v0}, Lcom/github/ma1co/openmemories/tweak/Procfs;->findProcess([Ljava/lang/String;)I

    move-result v0

    return v0
.end method


# virtual methods
.method adbRunning()Z
    .locals 3

    const/4 v0, 0x0

    :try_start_0
    invoke-direct {p0}, Lorg/hongen/sonylutprobe/TweakTools;->adbPid()I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    const/4 v0, 0x1

    :catchall_0
    :cond_0
    return v0
.end method

.method readStatus()Lorg/hongen/sonylutprobe/TweakTools$Status;
    .locals 8

    const-string v0, "\""

    const-string v1, "\u5df2\u5173\u95ed"

    new-instance v2, Lorg/hongen/sonylutprobe/TweakTools$Status;

    invoke-direct {v2}, Lorg/hongen/sonylutprobe/TweakTools$Status;-><init>()V

    iget-boolean v3, p0, Lorg/hongen/sonylutprobe/TweakTools;->infoLoaded:Z

    if-nez v3, :cond_0

    invoke-direct {p0}, Lorg/hongen/sonylutprobe/TweakTools;->loadInfo()V

    :cond_0
    iget-object v3, p0, Lorg/hongen/sonylutprobe/TweakTools;->model:Ljava/lang/String;

    iput-object v3, v2, Lorg/hongen/sonylutprobe/TweakTools$Status;->model:Ljava/lang/String;

    iget-object v3, p0, Lorg/hongen/sonylutprobe/TweakTools;->region:Ljava/lang/String;

    iput-object v3, v2, Lorg/hongen/sonylutprobe/TweakTools$Status;->region:Ljava/lang/String;

    iget-object v3, p0, Lorg/hongen/sonylutprobe/TweakTools;->serial:Ljava/lang/String;

    iput-object v3, v2, Lorg/hongen/sonylutprobe/TweakTools$Status;->serial:Ljava/lang/String;

    iget-object v3, p0, Lorg/hongen/sonylutprobe/TweakTools;->platform:Ljava/lang/String;

    iput-object v3, v2, Lorg/hongen/sonylutprobe/TweakTools$Status;->platform:Ljava/lang/String;

    iget-object v3, p0, Lorg/hongen/sonylutprobe/TweakTools;->loadError:Ljava/lang/String;

    iput-object v3, v2, Lorg/hongen/sonylutprobe/TweakTools$Status;->error:Ljava/lang/String;

    iget-object v3, p0, Lorg/hongen/sonylutprobe/TweakTools;->wifi:Landroid/net/wifi/WifiManager;

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v3, :cond_d

    invoke-virtual {v3}, Landroid/net/wifi/WifiManager;->getWifiState()I

    move-result v3

    const/4 v6, 0x3

    if-eq v3, v6, :cond_2

    iget-object v3, p0, Lorg/hongen/sonylutprobe/TweakTools;->wifi:Landroid/net/wifi/WifiManager;

    invoke-virtual {v3}, Landroid/net/wifi/WifiManager;->getWifiState()I

    move-result v3

    const/4 v6, 0x2

    if-ne v3, v6, :cond_1

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v3, 0x1

    :goto_1
    iput-boolean v3, v2, Lorg/hongen/sonylutprobe/TweakTools$Status;->wifiEnabled:Z

    :try_start_0
    iget-object v3, p0, Lorg/hongen/sonylutprobe/TweakTools;->connectivity:Landroid/net/ConnectivityManager;

    const/4 v6, 0x0

    if-nez v3, :cond_3

    move-object v3, v6

    goto :goto_2

    :cond_3
    iget-object v3, p0, Lorg/hongen/sonylutprobe/TweakTools;->connectivity:Landroid/net/ConnectivityManager;

    invoke-virtual {v3, v5}, Landroid/net/ConnectivityManager;->getNetworkInfo(I)Landroid/net/NetworkInfo;

    move-result-object v3

    :goto_2
    if-eqz v3, :cond_4

    invoke-virtual {v3}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v3

    if-eqz v3, :cond_4

    const/4 v3, 0x1

    goto :goto_3

    :cond_4
    const/4 v3, 0x0

    :goto_3
    iput-boolean v3, v2, Lorg/hongen/sonylutprobe/TweakTools$Status;->wifiConnected:Z

    iget-object v3, p0, Lorg/hongen/sonylutprobe/TweakTools;->wifi:Landroid/net/wifi/WifiManager;

    invoke-virtual {v3}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v3

    if-nez v3, :cond_5

    goto :goto_4

    :cond_5
    invoke-virtual {v3}, Landroid/net/wifi/WifiInfo;->getSSID()Ljava/lang/String;

    move-result-object v6

    :goto_4
    if-eqz v6, :cond_6

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v7

    if-le v7, v5, :cond_6

    invoke-virtual {v6, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_6

    invoke-virtual {v6, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, v5

    invoke-virtual {v6, v5, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    :cond_6
    if-nez v3, :cond_7

    const-string v0, "0.0.0.0"

    goto :goto_5

    :cond_7
    invoke-virtual {v3}, Landroid/net/wifi/WifiInfo;->getIpAddress()I

    move-result v0

    invoke-static {v0}, Landroid/text/format/Formatter;->formatIpAddress(I)Ljava/lang/String;

    move-result-object v0

    :goto_5
    iget-boolean v3, v2, Lorg/hongen/sonylutprobe/TweakTools$Status;->wifiConnected:Z

    if-eqz v3, :cond_a

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v6, :cond_8

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v7

    if-nez v7, :cond_9

    :cond_8
    const-string v6, "Wi-Fi"

    :cond_9
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " \u00b7 "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_6

    :cond_a
    iget-boolean v0, v2, Lorg/hongen/sonylutprobe/TweakTools$Status;->wifiEnabled:Z

    if-eqz v0, :cond_b

    const-string v0, "\u6b63\u5728\u8fde\u63a5"

    goto :goto_6

    :cond_b
    move-object v0, v1

    :goto_6
    iput-object v0, v2, Lorg/hongen/sonylutprobe/TweakTools$Status;->wifiDetail:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_7

    :catchall_0
    nop

    iget-boolean v0, v2, Lorg/hongen/sonylutprobe/TweakTools$Status;->wifiEnabled:Z

    if-eqz v0, :cond_c

    const-string v1, "Wi-Fi \u5df2\u5f00\u542f"

    :cond_c
    iput-object v1, v2, Lorg/hongen/sonylutprobe/TweakTools$Status;->wifiDetail:Ljava/lang/String;

    goto :goto_7

    :cond_d
    const-string v0, "Wi-Fi \u4e0d\u53ef\u7528"

    iput-object v0, v2, Lorg/hongen/sonylutprobe/TweakTools$Status;->wifiDetail:Ljava/lang/String;

    :goto_7
    :try_start_1
    invoke-direct {p0}, Lorg/hongen/sonylutprobe/TweakTools;->telnetPid()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_e

    const/4 v0, 0x1

    goto :goto_8

    :cond_e
    const/4 v0, 0x0

    :goto_8
    iput-boolean v0, v2, Lorg/hongen/sonylutprobe/TweakTools$Status;->telnetRunning:Z

    invoke-direct {p0}, Lorg/hongen/sonylutprobe/TweakTools;->adbPid()I

    move-result v0

    if-eq v0, v1, :cond_f

    const/4 v4, 0x1

    :cond_f
    iput-boolean v4, v2, Lorg/hongen/sonylutprobe/TweakTools$Status;->adbRunning:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_9

    :catchall_1
    move-exception v0

    iget-object v1, v2, Lorg/hongen/sonylutprobe/TweakTools$Status;->error:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_10

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v2, Lorg/hongen/sonylutprobe/TweakTools$Status;->error:Ljava/lang/String;

    :cond_10
    :goto_9
    return-object v2
.end method

.method setAdb(Z)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    invoke-direct {p0}, Lorg/hongen/sonylutprobe/TweakTools;->adbPid()I

    move-result v0

    const/4 v1, -0x1

    if-eqz p1, :cond_0

    if-ne v0, v1, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0}, Lorg/hongen/sonylutprobe/TweakTools;->nativePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " &"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/github/ma1co/openmemories/tweak/Shell;->execAndroid(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    if-eq v0, v1, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "kill -HUP "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/github/ma1co/openmemories/tweak/Shell;->exec(Ljava/lang/String;)V

    :cond_1
    :goto_0
    new-instance v0, Lorg/hongen/sonylutprobe/TweakTools$3;

    invoke-direct {v0, p0, p1}, Lorg/hongen/sonylutprobe/TweakTools$3;-><init>(Lorg/hongen/sonylutprobe/TweakTools;Z)V

    const-wide/16 v1, 0x1f4

    const-wide/16 v3, 0x7d0

    invoke-static {v0, v1, v2, v3, v4}, Lcom/github/ma1co/openmemories/tweak/Condition;->waitFor(Lcom/github/ma1co/openmemories/tweak/Condition$Runnable;JJ)V

    return-void
.end method

.method setTelnet(Z)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    invoke-direct {p0}, Lorg/hongen/sonylutprobe/TweakTools;->telnetPid()I

    move-result v0

    const/4 v1, -0x1

    if-eqz p1, :cond_0

    if-ne v0, v1, :cond_1

    const-string v0, "busybox telnetd -l sh"

    goto :goto_0

    :cond_0
    if-eq v0, v1, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "kill -HUP "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " $(ps -o pid= --ppid "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_0
    invoke-static {v0}, Lcom/github/ma1co/openmemories/tweak/Shell;->exec(Ljava/lang/String;)V

    :cond_1
    new-instance v0, Lorg/hongen/sonylutprobe/TweakTools$2;

    invoke-direct {v0, p0, p1}, Lorg/hongen/sonylutprobe/TweakTools$2;-><init>(Lorg/hongen/sonylutprobe/TweakTools;Z)V

    const-wide/16 v1, 0x1f4

    const-wide/16 v3, 0x7d0

    invoke-static {v0, v1, v2, v3, v4}, Lcom/github/ma1co/openmemories/tweak/Condition;->waitFor(Lcom/github/ma1co/openmemories/tweak/Condition$Runnable;JJ)V

    return-void
.end method

.method setWifi(Z)V
    .locals 1

    iget-object v0, p0, Lorg/hongen/sonylutprobe/TweakTools;->wifi:Landroid/net/wifi/WifiManager;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Landroid/net/wifi/WifiManager;->setWifiEnabled(Z)Z

    :cond_0
    return-void
.end method

.method setWifiAndWait(ZJ)Z
    .locals 6

    iget-object v0, p0, Lorg/hongen/sonylutprobe/TweakTools;->wifi:Landroid/net/wifi/WifiManager;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    invoke-virtual {p0}, Lorg/hongen/sonylutprobe/TweakTools;->wifiEnabled()Z

    move-result v0

    const/4 v2, 0x1

    if-ne v0, p1, :cond_1

    return v2

    :cond_1
    iget-object v0, p0, Lorg/hongen/sonylutprobe/TweakTools;->wifi:Landroid/net/wifi/WifiManager;

    invoke-virtual {v0, p1}, Landroid/net/wifi/WifiManager;->setWifiEnabled(Z)Z

    iget-object v0, p0, Lorg/hongen/sonylutprobe/TweakTools;->wifi:Landroid/net/wifi/WifiManager;

    :try_start_0
    new-instance v3, Lorg/hongen/sonylutprobe/TweakTools$1;

    invoke-direct {v3, p0, v0, p1}, Lorg/hongen/sonylutprobe/TweakTools$1;-><init>(Lorg/hongen/sonylutprobe/TweakTools;Landroid/net/wifi/WifiManager;Z)V

    const-wide/16 v4, 0xc8

    invoke-static {v3, v4, v5, p2, p3}, Lcom/github/ma1co/openmemories/tweak/Condition;->waitFor(Lcom/github/ma1co/openmemories/tweak/Condition$Runnable;JJ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p2

    const-string p3, "SonyTweak"

    const-string v0, "wifi_wait"

    invoke-static {p3, v0, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    invoke-virtual {p0}, Lorg/hongen/sonylutprobe/TweakTools;->wifiEnabled()Z

    move-result p2

    if-ne p2, p1, :cond_2

    const/4 v1, 0x1

    :cond_2
    return v1
.end method

.method stopDaemons()V
    .locals 6

    const-string v0, "kill -HUP "

    const-string v1, "SonyTweak"

    const/4 v2, -0x1

    :try_start_0
    invoke-direct {p0}, Lorg/hongen/sonylutprobe/TweakTools;->telnetPid()I

    move-result v3

    if-eq v3, v2, :cond_0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " $(ps -o pid= --ppid "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ")"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/github/ma1co/openmemories/tweak/Shell;->exec(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v3

    const-string v4, "telnet_stop"

    invoke-static {v1, v4, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_0
    :goto_0
    :try_start_1
    invoke-direct {p0}, Lorg/hongen/sonylutprobe/TweakTools;->adbPid()I

    move-result v3

    if-eq v3, v2, :cond_1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/github/ma1co/openmemories/tweak/Shell;->exec(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    const-string v2, "adb_stop"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_1
    :goto_1
    return-void
.end method

.method telnetRunning()Z
    .locals 3

    const/4 v0, 0x0

    :try_start_0
    invoke-direct {p0}, Lorg/hongen/sonylutprobe/TweakTools;->telnetPid()I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    const/4 v0, 0x1

    :catchall_0
    :cond_0
    return v0
.end method

.method wifiEnabled()Z
    .locals 2

    iget-object v0, p0, Lorg/hongen/sonylutprobe/TweakTools;->wifi:Landroid/net/wifi/WifiManager;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->getWifiState()I

    move-result v0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lorg/hongen/sonylutprobe/TweakTools;->wifi:Landroid/net/wifi/WifiManager;

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->getWifiState()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    :cond_0
    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
