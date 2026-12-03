.class Lorg/hongen/sonylutprobe/TweakTools$2;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/github/ma1co/openmemories/tweak/Condition$Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/hongen/sonylutprobe/TweakTools;->setTelnet(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/hongen/sonylutprobe/TweakTools;

.field final synthetic val$enabled:Z


# direct methods
.method constructor <init>(Lorg/hongen/sonylutprobe/TweakTools;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lorg/hongen/sonylutprobe/TweakTools$2;->this$0:Lorg/hongen/sonylutprobe/TweakTools;

    iput-boolean p2, p0, Lorg/hongen/sonylutprobe/TweakTools$2;->val$enabled:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()Z
    .locals 4

    iget-object v0, p0, Lorg/hongen/sonylutprobe/TweakTools$2;->this$0:Lorg/hongen/sonylutprobe/TweakTools;

    invoke-static {v0}, Lorg/hongen/sonylutprobe/TweakTools;->access$000(Lorg/hongen/sonylutprobe/TweakTools;)I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, -0x1

    if-eq v0, v3, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iget-boolean v3, p0, Lorg/hongen/sonylutprobe/TweakTools$2;->val$enabled:Z

    if-ne v0, v3, :cond_1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :goto_1
    return v1
.end method
