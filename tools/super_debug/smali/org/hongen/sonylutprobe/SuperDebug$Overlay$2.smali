.class Lorg/hongen/sonylutprobe/SuperDebug$Overlay$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->refresh()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/hongen/sonylutprobe/SuperDebug$Overlay;


# direct methods
.method constructor <init>(Lorg/hongen/sonylutprobe/SuperDebug$Overlay;)V
    .locals 0

    iput-object p1, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay$2;->this$0:Lorg/hongen/sonylutprobe/SuperDebug$Overlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    :try_start_0
    iget-object v0, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay$2;->this$0:Lorg/hongen/sonylutprobe/SuperDebug$Overlay;

    invoke-static {v0}, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->access$200(Lorg/hongen/sonylutprobe/SuperDebug$Overlay;)Lorg/hongen/sonylutprobe/TweakTools;

    move-result-object v0

    invoke-virtual {v0}, Lorg/hongen/sonylutprobe/TweakTools;->readStatus()Lorg/hongen/sonylutprobe/TweakTools$Status;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v1, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay$2;->this$0:Lorg/hongen/sonylutprobe/SuperDebug$Overlay;

    invoke-static {v1}, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->access$800(Lorg/hongen/sonylutprobe/SuperDebug$Overlay;)Landroid/app/Activity;

    move-result-object v1

    new-instance v2, Lorg/hongen/sonylutprobe/SuperDebug$Overlay$2$1;

    invoke-direct {v2, p0, v0}, Lorg/hongen/sonylutprobe/SuperDebug$Overlay$2$1;-><init>(Lorg/hongen/sonylutprobe/SuperDebug$Overlay$2;Lorg/hongen/sonylutprobe/TweakTools$Status;)V

    invoke-virtual {v1, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    :catchall_0
    move-exception v0

    iget-object v1, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay$2;->this$0:Lorg/hongen/sonylutprobe/SuperDebug$Overlay;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u8bfb\u53d6\u5931\u8d25: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->access$302(Lorg/hongen/sonylutprobe/SuperDebug$Overlay;Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay$2;->this$0:Lorg/hongen/sonylutprobe/SuperDebug$Overlay;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->access$402(Lorg/hongen/sonylutprobe/SuperDebug$Overlay;Z)Z

    iget-object v0, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay$2;->this$0:Lorg/hongen/sonylutprobe/SuperDebug$Overlay;

    invoke-static {v0}, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->access$600(Lorg/hongen/sonylutprobe/SuperDebug$Overlay;)V

    return-void
.end method
