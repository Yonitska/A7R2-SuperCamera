.class public Lcom/github/ma1co/openmemories/tweak/NativeProperty;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/github/ma1co/openmemories/tweak/NativeProperty$Key;
    }
.end annotation


# instance fields
.field private final key:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, "tweak"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Lcom/github/ma1co/openmemories/tweak/NativeProperty$Key;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iget-object p1, p1, Lcom/github/ma1co/openmemories/tweak/NativeProperty$Key;->str:Ljava/lang/String;

    iput-object p1, p0, Lcom/github/ma1co/openmemories/tweak/NativeProperty;->key:Ljava/lang/String;

    return-void
.end method

.method private static native nativeGetStringValue(Ljava/lang/String;)Ljava/lang/String;
.end method

.method private static native nativeIsAvailable(Ljava/lang/String;)Z
.end method


# virtual methods
.method public getValue()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/github/ma1co/openmemories/tweak/NativeProperty;->key:Ljava/lang/String;

    invoke-static {v0}, Lcom/github/ma1co/openmemories/tweak/NativeProperty;->nativeGetStringValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public isAvailable()Z
    .locals 1

    iget-object v0, p0, Lcom/github/ma1co/openmemories/tweak/NativeProperty;->key:Ljava/lang/String;

    invoke-static {v0}, Lcom/github/ma1co/openmemories/tweak/NativeProperty;->nativeIsAvailable(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method
