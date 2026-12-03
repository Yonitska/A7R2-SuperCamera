.class Lorg/hongen/sonylutprobe/SuperDebug$Overlay$3;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->postRender()V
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

    iput-object p1, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay$3;->this$0:Lorg/hongen/sonylutprobe/SuperDebug$Overlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Lorg/hongen/sonylutprobe/SuperDebug$Overlay$3;->this$0:Lorg/hongen/sonylutprobe/SuperDebug$Overlay;

    invoke-static {v0}, Lorg/hongen/sonylutprobe/SuperDebug$Overlay;->access$700(Lorg/hongen/sonylutprobe/SuperDebug$Overlay;)V

    return-void
.end method
