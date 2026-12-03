.class Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay$1$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay$1;

.field final synthetic val$message:Ljava/lang/String;


# direct methods
.method constructor <init>(Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay$1;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay$1$1;->this$1:Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay$1;

    iput-object p2, p0, Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay$1$1;->val$message:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay$1$1;->this$1:Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay$1;

    iget-object v0, v0, Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay$1;->this$0:Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay;->access$302(Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay;Z)Z

    iget-object v0, p0, Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay$1$1;->this$1:Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay$1;

    iget-object v0, v0, Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay$1;->this$0:Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay;

    iget-object v1, p0, Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay$1$1;->val$message:Ljava/lang/String;

    invoke-static {v0, v1}, Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay;->access$402(Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay;Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, p0, Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay$1$1;->this$1:Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay$1;

    iget-object v0, v0, Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay$1;->this$0:Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay;

    invoke-static {v0}, Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay;->access$500(Lorg/hongen/sonylutprobe/SuperNativeModes$Overlay;)V

    return-void
.end method
