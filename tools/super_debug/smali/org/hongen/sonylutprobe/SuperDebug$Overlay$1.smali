.class Lorg/hongen/sonylutprobe/SuperDebug$Overlay$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->toggleSelected()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/hongen/sonylutprobe/SuperDebug$Overlay;

.field final synthetic val$action:I


# direct methods
.method constructor <init>(Lorg/hongen/sonylutprobe/SuperDebug$Overlay;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay$1;->this$0:Lorg/hongen/sonylutprobe/SuperDebug$Overlay;

    iput p2, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay$1;->val$action:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    const/4 v0, 0x0

    :try_start_0
    iget v1, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay$1;->val$action:I

    const/4 v2, 0x1

    if-nez v1, :cond_2

    iget-object v1, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay$1;->this$0:Lorg/hongen/sonylutprobe/SuperDebug$Overlay;

    invoke-static {v1}, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->access$100(Lorg/hongen/sonylutprobe/SuperDebug$Overlay;)Lorg/hongen/sonylutprobe/TweakTools$Status;

    move-result-object v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay$1;->this$0:Lorg/hongen/sonylutprobe/SuperDebug$Overlay;

    invoke-static {v1}, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->access$100(Lorg/hongen/sonylutprobe/SuperDebug$Overlay;)Lorg/hongen/sonylutprobe/TweakTools$Status;

    move-result-object v1

    iget-boolean v1, v1, Lorg/hongen/sonylutprobe/TweakTools$Status;->wifiEnabled:Z

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    iget-object v3, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay$1;->this$0:Lorg/hongen/sonylutprobe/SuperDebug$Overlay;

    invoke-static {v3}, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->access$200(Lorg/hongen/sonylutprobe/SuperDebug$Overlay;)Lorg/hongen/sonylutprobe/TweakTools;

    move-result-object v3

    if-nez v1, :cond_1

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    :goto_1
    const-wide/16 v4, 0x1f40

    invoke-virtual {v3, v2, v4, v5}, Lorg/hongen/sonylutprobe/TweakTools;->setWifiAndWait(ZJ)Z

    goto :goto_4

    :cond_2
    iget v1, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay$1;->val$action:I

    if-ne v1, v2, :cond_5

    iget-object v1, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay$1;->this$0:Lorg/hongen/sonylutprobe/SuperDebug$Overlay;

    invoke-static {v1}, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->access$200(Lorg/hongen/sonylutprobe/SuperDebug$Overlay;)Lorg/hongen/sonylutprobe/TweakTools;

    move-result-object v1

    iget-object v3, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay$1;->this$0:Lorg/hongen/sonylutprobe/SuperDebug$Overlay;

    invoke-static {v3}, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->access$100(Lorg/hongen/sonylutprobe/SuperDebug$Overlay;)Lorg/hongen/sonylutprobe/TweakTools$Status;

    move-result-object v3

    if-eqz v3, :cond_4

    iget-object v3, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay$1;->this$0:Lorg/hongen/sonylutprobe/SuperDebug$Overlay;

    invoke-static {v3}, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->access$100(Lorg/hongen/sonylutprobe/SuperDebug$Overlay;)Lorg/hongen/sonylutprobe/TweakTools$Status;

    move-result-object v3

    iget-boolean v3, v3, Lorg/hongen/sonylutprobe/TweakTools$Status;->adbRunning:Z

    if-nez v3, :cond_3

    goto :goto_2

    :cond_3
    const/4 v2, 0x0

    :cond_4
    :goto_2
    invoke-virtual {v1, v2}, Lorg/hongen/sonylutprobe/TweakTools;->setAdb(Z)V

    goto :goto_4

    :cond_5
    iget v1, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay$1;->val$action:I

    const/4 v3, 0x2

    if-ne v1, v3, :cond_8

    iget-object v1, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay$1;->this$0:Lorg/hongen/sonylutprobe/SuperDebug$Overlay;

    invoke-static {v1}, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->access$200(Lorg/hongen/sonylutprobe/SuperDebug$Overlay;)Lorg/hongen/sonylutprobe/TweakTools;

    move-result-object v1

    iget-object v3, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay$1;->this$0:Lorg/hongen/sonylutprobe/SuperDebug$Overlay;

    invoke-static {v3}, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->access$100(Lorg/hongen/sonylutprobe/SuperDebug$Overlay;)Lorg/hongen/sonylutprobe/TweakTools$Status;

    move-result-object v3

    if-eqz v3, :cond_7

    iget-object v3, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay$1;->this$0:Lorg/hongen/sonylutprobe/SuperDebug$Overlay;

    invoke-static {v3}, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->access$100(Lorg/hongen/sonylutprobe/SuperDebug$Overlay;)Lorg/hongen/sonylutprobe/TweakTools$Status;

    move-result-object v3

    iget-boolean v3, v3, Lorg/hongen/sonylutprobe/TweakTools$Status;->telnetRunning:Z

    if-nez v3, :cond_6

    goto :goto_3

    :cond_6
    const/4 v2, 0x0

    :cond_7
    :goto_3
    invoke-virtual {v1, v2}, Lorg/hongen/sonylutprobe/TweakTools;->setTelnet(Z)V

    :cond_8
    :goto_4
    iget-object v1, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay$1;->this$0:Lorg/hongen/sonylutprobe/SuperDebug$Overlay;

    const-string v2, ""

    invoke-static {v1, v2}, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->access$302(Lorg/hongen/sonylutprobe/SuperDebug$Overlay;Ljava/lang/String;)Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_5

    :catchall_0
    move-exception v1

    iget-object v2, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay$1;->this$0:Lorg/hongen/sonylutprobe/SuperDebug$Overlay;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u64cd\u4f5c\u5931\u8d25: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->access$302(Lorg/hongen/sonylutprobe/SuperDebug$Overlay;Ljava/lang/String;)Ljava/lang/String;

    :goto_5
    iget-object v1, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay$1;->this$0:Lorg/hongen/sonylutprobe/SuperDebug$Overlay;

    invoke-static {v1, v0}, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->access$402(Lorg/hongen/sonylutprobe/SuperDebug$Overlay;Z)Z

    iget-object v0, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay$1;->this$0:Lorg/hongen/sonylutprobe/SuperDebug$Overlay;

    invoke-static {v0}, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->access$500(Lorg/hongen/sonylutprobe/SuperDebug$Overlay;)V

    return-void
.end method
