.class public Lcom/github/ma1co/openmemories/tweak/Condition;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/github/ma1co/openmemories/tweak/Condition$Runnable;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static waitFor(Lcom/github/ma1co/openmemories/tweak/Condition$Runnable;JJ)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;,
            Ljava/util/concurrent/TimeoutException;
        }
    .end annotation

    invoke-interface {p0}, Lcom/github/ma1co/openmemories/tweak/Condition$Runnable;->run()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const-wide/16 v0, 0x0

    :goto_0
    cmp-long v2, v0, p3

    if-gez v2, :cond_2

    invoke-static {p1, p2}, Ljava/lang/Thread;->sleep(J)V

    invoke-interface {p0}, Lcom/github/ma1co/openmemories/tweak/Condition$Runnable;->run()Z

    move-result v2

    if-eqz v2, :cond_1

    return-void

    :cond_1
    add-long/2addr v0, p1

    goto :goto_0

    :cond_2
    new-instance p0, Ljava/util/concurrent/TimeoutException;

    const-string p1, "waitFor timed out"

    invoke-direct {p0, p1}, Ljava/util/concurrent/TimeoutException;-><init>(Ljava/lang/String;)V

    goto :goto_2

    :goto_1
    throw p0

    :goto_2
    goto :goto_1
.end method
