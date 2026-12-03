.class Lorg/hongen/sonylutprobe/SuperDebug$Overlay$2$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/hongen/sonylutprobe/SuperDebug$Overlay$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lorg/hongen/sonylutprobe/SuperDebug$Overlay$2;

.field final synthetic val$value:Lorg/hongen/sonylutprobe/TweakTools$Status;


# direct methods
.method constructor <init>(Lorg/hongen/sonylutprobe/SuperDebug$Overlay$2;Lorg/hongen/sonylutprobe/TweakTools$Status;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay$2$1;->this$1:Lorg/hongen/sonylutprobe/SuperDebug$Overlay$2;

    iput-object p2, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay$2$1;->val$value:Lorg/hongen/sonylutprobe/TweakTools$Status;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay$2$1;->this$1:Lorg/hongen/sonylutprobe/SuperDebug$Overlay$2;

    iget-object v0, v0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay$2;->this$0:Lorg/hongen/sonylutprobe/SuperDebug$Overlay;

    iget-object v1, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay$2$1;->val$value:Lorg/hongen/sonylutprobe/TweakTools$Status;

    invoke-static {v0, v1}, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->access$102(Lorg/hongen/sonylutprobe/SuperDebug$Overlay;Lorg/hongen/sonylutprobe/TweakTools$Status;)Lorg/hongen/sonylutprobe/TweakTools$Status;

    iget-object v0, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay$2$1;->this$1:Lorg/hongen/sonylutprobe/SuperDebug$Overlay$2;

    iget-object v0, v0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay$2;->this$0:Lorg/hongen/sonylutprobe/SuperDebug$Overlay;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->access$402(Lorg/hongen/sonylutprobe/SuperDebug$Overlay;Z)Z

    iget-object v0, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay$2$1;->this$1:Lorg/hongen/sonylutprobe/SuperDebug$Overlay$2;

    iget-object v0, v0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay$2;->this$0:Lorg/hongen/sonylutprobe/SuperDebug$Overlay;

    invoke-static {v0}, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->access$700(Lorg/hongen/sonylutprobe/SuperDebug$Overlay;)V

    return-void
.end method
