.class Lorg/hongen/sonylutprobe/SuperInfoOverlay$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/hongen/sonylutprobe/SuperInfoOverlay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/hongen/sonylutprobe/SuperInfoOverlay;


# direct methods
.method constructor <init>(Lorg/hongen/sonylutprobe/SuperInfoOverlay;)V
    .locals 0

    iput-object p1, p0, Lorg/hongen/sonylutprobe/SuperInfoOverlay$1;->this$0:Lorg/hongen/sonylutprobe/SuperInfoOverlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lorg/hongen/sonylutprobe/SuperInfoOverlay$1;->this$0:Lorg/hongen/sonylutprobe/SuperInfoOverlay;

    invoke-static {v0}, Lorg/hongen/sonylutprobe/SuperInfoOverlay;->access$000(Lorg/hongen/sonylutprobe/SuperInfoOverlay;)V

    iget-object v0, p0, Lorg/hongen/sonylutprobe/SuperInfoOverlay$1;->this$0:Lorg/hongen/sonylutprobe/SuperInfoOverlay;

    invoke-static {v0}, Lorg/hongen/sonylutprobe/SuperInfoOverlay;->access$100(Lorg/hongen/sonylutprobe/SuperInfoOverlay;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x3e8

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
