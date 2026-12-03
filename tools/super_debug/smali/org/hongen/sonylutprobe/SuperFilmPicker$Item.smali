.class final Lorg/hongen/sonylutprobe/SuperFilmPicker$Item;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/hongen/sonylutprobe/SuperFilmPicker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Item"
.end annotation


# instance fields
.field final category:Ljava/lang/String;

.field final id:Ljava/lang/String;

.field final name:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/hongen/sonylutprobe/SuperFilmPicker$Item;->id:Ljava/lang/String;

    iput-object p2, p0, Lorg/hongen/sonylutprobe/SuperFilmPicker$Item;->category:Ljava/lang/String;

    iput-object p3, p0, Lorg/hongen/sonylutprobe/SuperFilmPicker$Item;->name:Ljava/lang/String;

    return-void
.end method
