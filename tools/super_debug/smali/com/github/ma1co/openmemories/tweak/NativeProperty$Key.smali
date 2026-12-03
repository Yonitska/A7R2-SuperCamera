.class public final enum Lcom/github/ma1co/openmemories/tweak/NativeProperty$Key;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/github/ma1co/openmemories/tweak/NativeProperty;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Key"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/github/ma1co/openmemories/tweak/NativeProperty$Key;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/github/ma1co/openmemories/tweak/NativeProperty$Key;

.field public static final enum ANDROID_PLATFORM_VERSION:Lcom/github/ma1co/openmemories/tweak/NativeProperty$Key;

.field public static final enum BACKUP_REGION:Lcom/github/ma1co/openmemories/tweak/NativeProperty$Key;

.field public static final enum MODEL_NAME:Lcom/github/ma1co/openmemories/tweak/NativeProperty$Key;

.field public static final enum SERIAL_NUMBER:Lcom/github/ma1co/openmemories/tweak/NativeProperty$Key;


# instance fields
.field public final str:Ljava/lang/String;


# direct methods
.method private static synthetic $values()[Lcom/github/ma1co/openmemories/tweak/NativeProperty$Key;
    .locals 3

    const/4 v0, 0x4

    new-array v0, v0, [Lcom/github/ma1co/openmemories/tweak/NativeProperty$Key;

    sget-object v1, Lcom/github/ma1co/openmemories/tweak/NativeProperty$Key;->ANDROID_PLATFORM_VERSION:Lcom/github/ma1co/openmemories/tweak/NativeProperty$Key;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lcom/github/ma1co/openmemories/tweak/NativeProperty$Key;->BACKUP_REGION:Lcom/github/ma1co/openmemories/tweak/NativeProperty$Key;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    sget-object v1, Lcom/github/ma1co/openmemories/tweak/NativeProperty$Key;->MODEL_NAME:Lcom/github/ma1co/openmemories/tweak/NativeProperty$Key;

    const/4 v2, 0x2

    aput-object v1, v0, v2

    sget-object v1, Lcom/github/ma1co/openmemories/tweak/NativeProperty$Key;->SERIAL_NUMBER:Lcom/github/ma1co/openmemories/tweak/NativeProperty$Key;

    const/4 v2, 0x3

    aput-object v1, v0, v2

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 4

    new-instance v0, Lcom/github/ma1co/openmemories/tweak/NativeProperty$Key;

    const-string v1, "ANDROID_PLATFORM_VERSION"

    const/4 v2, 0x0

    const-string v3, "android_platform_version"

    invoke-direct {v0, v1, v2, v3}, Lcom/github/ma1co/openmemories/tweak/NativeProperty$Key;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/github/ma1co/openmemories/tweak/NativeProperty$Key;->ANDROID_PLATFORM_VERSION:Lcom/github/ma1co/openmemories/tweak/NativeProperty$Key;

    new-instance v0, Lcom/github/ma1co/openmemories/tweak/NativeProperty$Key;

    const-string v1, "BACKUP_REGION"

    const/4 v2, 0x1

    const-string v3, "backup_region"

    invoke-direct {v0, v1, v2, v3}, Lcom/github/ma1co/openmemories/tweak/NativeProperty$Key;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/github/ma1co/openmemories/tweak/NativeProperty$Key;->BACKUP_REGION:Lcom/github/ma1co/openmemories/tweak/NativeProperty$Key;

    new-instance v0, Lcom/github/ma1co/openmemories/tweak/NativeProperty$Key;

    const-string v1, "MODEL_NAME"

    const/4 v2, 0x2

    const-string v3, "model_name"

    invoke-direct {v0, v1, v2, v3}, Lcom/github/ma1co/openmemories/tweak/NativeProperty$Key;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/github/ma1co/openmemories/tweak/NativeProperty$Key;->MODEL_NAME:Lcom/github/ma1co/openmemories/tweak/NativeProperty$Key;

    new-instance v0, Lcom/github/ma1co/openmemories/tweak/NativeProperty$Key;

    const-string v1, "SERIAL_NUMBER"

    const/4 v2, 0x3

    const-string v3, "serial_number"

    invoke-direct {v0, v1, v2, v3}, Lcom/github/ma1co/openmemories/tweak/NativeProperty$Key;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/github/ma1co/openmemories/tweak/NativeProperty$Key;->SERIAL_NUMBER:Lcom/github/ma1co/openmemories/tweak/NativeProperty$Key;

    invoke-static {}, Lcom/github/ma1co/openmemories/tweak/NativeProperty$Key;->$values()[Lcom/github/ma1co/openmemories/tweak/NativeProperty$Key;

    move-result-object v0

    sput-object v0, Lcom/github/ma1co/openmemories/tweak/NativeProperty$Key;->$VALUES:[Lcom/github/ma1co/openmemories/tweak/NativeProperty$Key;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Lcom/github/ma1co/openmemories/tweak/NativeProperty$Key;->str:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/github/ma1co/openmemories/tweak/NativeProperty$Key;
    .locals 1

    const-class v0, Lcom/github/ma1co/openmemories/tweak/NativeProperty$Key;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/github/ma1co/openmemories/tweak/NativeProperty$Key;

    return-object p0
.end method

.method public static values()[Lcom/github/ma1co/openmemories/tweak/NativeProperty$Key;
    .locals 1

    sget-object v0, Lcom/github/ma1co/openmemories/tweak/NativeProperty$Key;->$VALUES:[Lcom/github/ma1co/openmemories/tweak/NativeProperty$Key;

    invoke-virtual {v0}, [Lcom/github/ma1co/openmemories/tweak/NativeProperty$Key;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/github/ma1co/openmemories/tweak/NativeProperty$Key;

    return-object v0
.end method
