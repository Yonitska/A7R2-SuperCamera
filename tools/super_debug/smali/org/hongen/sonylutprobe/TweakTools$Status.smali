.class final Lorg/hongen/sonylutprobe/TweakTools$Status;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/hongen/sonylutprobe/TweakTools;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Status"
.end annotation


# instance fields
.field adbRunning:Z

.field error:Ljava/lang/String;

.field model:Ljava/lang/String;

.field platform:Ljava/lang/String;

.field region:Ljava/lang/String;

.field serial:Ljava/lang/String;

.field telnetRunning:Z

.field wifiConnected:Z

.field wifiDetail:Ljava/lang/String;

.field wifiEnabled:Z


# direct methods
.method constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    iput-object v0, p0, Lorg/hongen/sonylutprobe/TweakTools$Status;->model:Ljava/lang/String;

    iput-object v0, p0, Lorg/hongen/sonylutprobe/TweakTools$Status;->region:Ljava/lang/String;

    iput-object v0, p0, Lorg/hongen/sonylutprobe/TweakTools$Status;->serial:Ljava/lang/String;

    iput-object v0, p0, Lorg/hongen/sonylutprobe/TweakTools$Status;->platform:Ljava/lang/String;

    iput-object v0, p0, Lorg/hongen/sonylutprobe/TweakTools$Status;->wifiDetail:Ljava/lang/String;

    iput-object v0, p0, Lorg/hongen/sonylutprobe/TweakTools$Status;->error:Ljava/lang/String;

    return-void
.end method
