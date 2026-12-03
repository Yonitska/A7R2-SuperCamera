.class Lorg/hongen/sonylutprobe/SuperApscIndicator$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/hongen/sonylutprobe/SuperApscIndicator;->refreshSoon(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    invoke-static {}, Lorg/hongen/sonylutprobe/SuperApscIndicator;->access$000()Ljava/lang/ref/WeakReference;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lorg/hongen/sonylutprobe/SuperApscIndicator;->isMovieMode()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-static {}, Lorg/hongen/sonylutprobe/SuperApscIndicator;->access$100()V

    return-void

    :cond_1
    const/4 v1, 0x1

    invoke-static {v1}, Lorg/hongen/sonylutprobe/SuperApscIndicator;->access$200(Z)V

    invoke-static {v0}, Lorg/hongen/sonylutprobe/SuperApscIndicator;->access$300(Landroid/app/Activity;)V

    return-void
.end method
