.class final Lorg/hongen/sonylutprobe/SuperNativeModes$Mode;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/hongen/sonylutprobe/SuperNativeModes;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Mode"
.end annotation


# instance fields
.field final action:Ljava/lang/String;

.field final label:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/hongen/sonylutprobe/SuperNativeModes$Mode;->label:Ljava/lang/String;

    iput-object p2, p0, Lorg/hongen/sonylutprobe/SuperNativeModes$Mode;->action:Ljava/lang/String;

    return-void
.end method
