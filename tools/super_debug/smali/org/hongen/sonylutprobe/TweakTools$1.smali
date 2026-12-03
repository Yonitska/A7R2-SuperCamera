.class Lorg/hongen/sonylutprobe/TweakTools$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/github/ma1co/openmemories/tweak/Condition$Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/hongen/sonylutprobe/TweakTools;->setWifiAndWait(ZJ)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/hongen/sonylutprobe/TweakTools;

.field final synthetic val$enabled:Z

.field final synthetic val$manager:Landroid/net/wifi/WifiManager;


# direct methods
.method constructor <init>(Lorg/hongen/sonylutprobe/TweakTools;Landroid/net/wifi/WifiManager;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lorg/hongen/sonylutprobe/TweakTools$1;->this$0:Lorg/hongen/sonylutprobe/TweakTools;

    iput-object p2, p0, Lorg/hongen/sonylutprobe/TweakTools$1;->val$manager:Landroid/net/wifi/WifiManager;

    iput-boolean p3, p0, Lorg/hongen/sonylutprobe/TweakTools$1;->val$enabled:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()Z
    .locals 4

    iget-object v0, p0, Lorg/hongen/sonylutprobe/TweakTools$1;->val$manager:Landroid/net/wifi/WifiManager;

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->getWifiState()I

    move-result v0

    iget-boolean v1, p0, Lorg/hongen/sonylutprobe/TweakTools$1;->val$enabled:Z

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_1

    goto :goto_0

    :cond_0
    if-ne v0, v3, :cond_1

    :goto_0
    const/4 v2, 0x1

    :cond_1
    return v2
.end method
