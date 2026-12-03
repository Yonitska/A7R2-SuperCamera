.class Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay;->apply()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay;

.field final synthetic val$action:Ljava/lang/String;


# direct methods
.method constructor <init>(Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay$1;->this$0:Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay;

    iput-object p2, p0, Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay$1;->val$action:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    :try_start_0
    iget-object v0, p0, Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay$1;->val$action:Ljava/lang/String;

    invoke-static {v0}, Lorg/hongen/sonylutprobe/SuperNativeModes;->access$200(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5931\u8d25: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_0
    iget-object v1, p0, Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay$1;->this$0:Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay;

    invoke-static {v1}, Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay;->access$600(Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay;)Landroid/app/Activity;

    move-result-object v1

    new-instance v2, Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay$1$1;

    invoke-direct {v2, p0, v0}, Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay$1$1;-><init>(Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay$1;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
