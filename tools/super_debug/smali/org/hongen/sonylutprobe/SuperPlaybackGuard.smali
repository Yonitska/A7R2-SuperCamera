.class public final Lorg/hongen/sonylutprobe/SuperPlaybackGuard;
.super Ljava/lang/Object;


# static fields
.field private static volatile active:Z


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static active()Z
    .locals 1

    sget-boolean v0, Lorg/hongen/sonylutprobe/SuperPlaybackGuard;->active:Z

    return v0
.end method

.method public static set(Z)V
    .locals 0

    sput-boolean p0, Lorg/hongen/sonylutprobe/SuperPlaybackGuard;->active:Z

    return-void
.end method
