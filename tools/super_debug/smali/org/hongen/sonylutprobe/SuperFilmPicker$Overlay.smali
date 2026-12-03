.class final Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/hongen/sonylutprobe/SuperFilmPicker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Overlay"
.end annotation


# instance fields
.field private final activity:Landroid/app/Activity;

.field private applied:Ljava/lang/String;

.field private final categories:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private category:I

.field private error:Ljava/lang/String;

.field private final items:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/hongen/sonylutprobe/SuperFilmPicker$Item;",
            ">;"
        }
    .end annotation
.end field

.field private root:Landroid/widget/FrameLayout;

.field private selected:I

.field private text:Landroid/widget/TextView;

.field private top:I


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->items:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->categories:Ljava/util/List;

    const-string v0, ""

    iput-object v0, p0, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->error:Ljava/lang/String;

    iput-object v0, p0, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->applied:Ljava/lang/String;

    iput-object p1, p0, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->activity:Landroid/app/Activity;

    return-void
.end method

.method private applyCurrent()V
    .locals 11

    const-string v0, "SuperPicker"

    invoke-direct {p0}, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->filtered()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    return-void

    :cond_0
    iget-object v2, p0, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->items:Ljava/util/List;

    iget v3, p0, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->selected:I

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/hongen/sonylutprobe/SuperFilmPicker$Item;

    iget-object v2, v1, Lorg/hongen/sonylutprobe/SuperFilmPicker$Item;->id:Ljava/lang/String;

    const-string v3, "lut:"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    const-string v3, ""

    const/4 v4, 0x1

    if-eqz v2, :cond_1

    invoke-direct {p0, v4}, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->setMenuState(Z)V

    iget-object v0, p0, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->activity:Landroid/app/Activity;

    iget-object v2, v1, Lorg/hongen/sonylutprobe/SuperFilmPicker$Item;->name:Ljava/lang/String;

    iget-object v4, v1, Lorg/hongen/sonylutprobe/SuperFilmPicker$Item;->id:Ljava/lang/String;

    const/4 v5, 0x4

    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v2, v4}, Lorg/hongen/sonylutprobe/SuperLut;->select(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, v1, Lorg/hongen/sonylutprobe/SuperFilmPicker$Item;->name:Ljava/lang/String;

    iput-object v0, p0, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->applied:Ljava/lang/String;

    iput-object v3, p0, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->error:Ljava/lang/String;

    invoke-direct {p0}, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->render()V

    return-void

    :cond_1
    iget-object v2, p0, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->activity:Landroid/app/Activity;

    invoke-static {v2}, Lorg/hongen/sonylutprobe/SuperLut;->stopAndClear(Landroid/app/Activity;)V

    :try_start_0
    invoke-direct {p0, v4}, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->setMenuState(Z)V

    const-string v2, "com.yuki.imaging.app.pictureeffectplus.shooting.camera.PictureEffectPlusController"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v5, "getInstance"

    const/4 v6, 0x0

    new-array v7, v6, [Ljava/lang/Class;

    invoke-virtual {v2, v5, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    const/4 v7, 0x0

    new-array v8, v6, [Ljava/lang/Object;

    invoke-virtual {v5, v7, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    const-string v7, "setValue"

    const/4 v8, 0x2

    new-array v9, v8, [Ljava/lang/Class;

    const-class v10, Ljava/lang/String;

    aput-object v10, v9, v6

    const-class v10, Ljava/lang/String;

    aput-object v10, v9, v4

    invoke-virtual {v2, v7, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v7, v8, [Ljava/lang/Object;

    const-string v8, "ApplicationTop"

    aput-object v8, v7, v6

    iget-object v6, v1, Lorg/hongen/sonylutprobe/SuperFilmPicker$Item;->id:Ljava/lang/String;

    aput-object v6, v7, v4

    invoke-virtual {v2, v5, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    iput-object v3, p0, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->error:Ljava/lang/String;

    iget-object v2, v1, Lorg/hongen/sonylutprobe/SuperFilmPicker$Item;->name:Ljava/lang/String;

    iput-object v2, p0, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->applied:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "apply "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v1, Lorg/hongen/sonylutprobe/SuperFilmPicker$Item;->id:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u5e94\u7528\u5931\u8d25: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->error:Ljava/lang/String;

    iput-object v3, p0, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->applied:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "apply_failed "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v1, Lorg/hongen/sonylutprobe/SuperFilmPicker$Item;->id:Ljava/lang/String;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    invoke-direct {p0}, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->render()V

    :goto_0
    return-void
.end method

.method private changeCategory(I)V
    .locals 1

    iget-object v0, p0, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->categories:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget v0, p0, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->category:I

    add-int/2addr v0, p1

    iget-object p1, p0, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->categories:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    add-int/2addr v0, p1

    iget-object p1, p0, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->categories:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    rem-int/2addr v0, p1

    iput v0, p0, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->category:I

    const/4 p1, 0x0

    iput p1, p0, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->selected:I

    iput p1, p0, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->top:I

    invoke-direct {p0}, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->render()V

    invoke-direct {p0}, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->applyCurrent()V

    return-void
.end method

.method private filtered()Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->categories:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const-string v2, "\u5168\u90e8"

    if-eqz v1, :cond_0

    move-object v1, v2

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->categories:Ljava/util/List;

    iget v3, p0, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->category:I

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    :goto_0
    const/4 v3, 0x0

    :goto_1
    iget-object v4, p0, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->items:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_3

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    iget-object v4, p0, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->items:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/hongen/sonylutprobe/SuperFilmPicker$Item;

    iget-object v4, v4, Lorg/hongen/sonylutprobe/SuperFilmPicker$Item;->category:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    :cond_1
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_3
    return-object v0
.end method

.method private load()V
    .locals 7

    :try_start_0
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/InputStreamReader;

    iget-object v2, p0, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->activity:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    const-string v3, "super_films.tsv"

    invoke-virtual {v2, v3}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v2

    const-string v3, "UTF-8"

    invoke-direct {v1, v2, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    :cond_0
    :goto_0
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_2

    const-string v2, "\t"

    const/4 v3, 0x3

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v1

    array-length v2, v1

    if-ne v2, v3, :cond_0

    const/4 v2, 0x0

    aget-object v3, v1, v2

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_1

    goto :goto_0

    :cond_1
    iget-object v3, p0, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->items:Ljava/util/List;

    new-instance v4, Lorg/hongen/sonylutprobe/SuperFilmPicker$Item;

    aget-object v2, v1, v2

    const/4 v5, 0x1

    aget-object v5, v1, v5

    const/4 v6, 0x2

    aget-object v1, v1, v6

    invoke-direct {v4, v2, v5, v1}, Lorg/hongen/sonylutprobe/SuperFilmPicker$Item;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u8bfb\u53d6\u80f6\u7247\u6e05\u5355\u5931\u8d25: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->error:Ljava/lang/String;

    :goto_1
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    const-string v1, "\u5168\u90e8"

    invoke-virtual {v0, v1}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->items:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/hongen/sonylutprobe/SuperFilmPicker$Item;

    iget-object v2, v2, Lorg/hongen/sonylutprobe/SuperFilmPicker$Item;->category:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_3
    iget-object v1, p0, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->categories:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-void
.end method

.method private move(I)V
    .locals 2

    invoke-direct {p0}, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->filtered()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    :cond_0
    iget v1, p0, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->selected:I

    add-int/2addr v1, p1

    iput v1, p0, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->selected:I

    if-gez v1, :cond_1

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->selected:I

    :cond_1
    iget p1, p0, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->selected:I

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lt p1, v0, :cond_2

    const/4 p1, 0x0

    iput p1, p0, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->selected:I

    :cond_2
    iget p1, p0, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->selected:I

    iget v0, p0, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->top:I

    if-ge p1, v0, :cond_3

    iput p1, p0, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->top:I

    :cond_3
    iget p1, p0, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->selected:I

    iget v0, p0, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->top:I

    add-int/lit8 v0, v0, 0x8

    if-lt p1, v0, :cond_4

    add-int/lit8 p1, p1, -0x7

    iput p1, p0, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->top:I

    :cond_4
    invoke-direct {p0}, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->render()V

    invoke-direct {p0}, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->applyCurrent()V

    return-void
.end method

.method private render()V
    .locals 7

    iget-object v0, p0, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->text:Landroid/widget/TextView;

    if-nez v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "A7R2 \u8d85\u7ea7\u76f8\u673a \u00b7 \u80f6\u7247/\u914d\u65b9\n\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    :goto_0
    iget-object v2, p0, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->categories:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_2

    iget v2, p0, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->category:I

    if-ne v1, v2, :cond_1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u3010"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->categories:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\u3011"

    goto :goto_1

    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->categories:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_1
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    const-string v1, "\n\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->filtered()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    const/16 v3, 0xa

    if-eqz v2, :cond_3

    const-string v1, "(\u6b64\u5206\u7c7b\u6ca1\u6709\u9879\u76ee)\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_4

    :cond_3
    iget v2, p0, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->top:I

    add-int/lit8 v2, v2, 0x8

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    invoke-static {v2, v4}, Ljava/lang/Math;->min(II)I

    move-result v2

    iget v4, p0, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->top:I

    :goto_2
    if-ge v4, v2, :cond_5

    iget-object v5, p0, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->items:Ljava/util/List;

    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-interface {v5, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/hongen/sonylutprobe/SuperFilmPicker$Item;

    iget v6, p0, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->selected:I

    if-ne v4, v6, :cond_4

    const-string v6, "\u25b6 "

    goto :goto_3

    :cond_4
    const-string v6, "   "

    :goto_3
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v5, Lorg/hongen/sonylutprobe/SuperFilmPicker$Item;->name:Ljava/lang/String;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :cond_5
    const-string v2, "\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->selected:I

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " / "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_4
    iget-object v1, p0, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->applied:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_6

    const-string v1, "\u5df2\u9009: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->applied:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_6
    iget-object v1, p0, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->error:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_7

    iget-object v1, p0, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->error:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_7
    const-string v1, "\n\u4e0a\u4e0b/\u8f6c\u76d8\u9009\u62e9 \u00b7 \u5de6\u53f3\u6362\u5206\u7c7b \u00b7 OK \u5173\u95ed \u00b7 MENU/\u8fd4\u56de\u53d6\u6d88\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\u5f53\u524d\u9009\u9879\u4f1a\u7acb\u5373\u5957\u7528\u5230\u53d6\u666f\u5668\u3002\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->text:Landroid/widget/TextView;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private setMenuState(Z)V
    .locals 6

    :try_start_0
    const-string v0, "com.yuki.imaging.app.pictureeffectplus.shooting.PictureEffectEEState"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "setIsMenuStateAdd"

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    sget-object v4, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    aput-object p1, v2, v5

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method


# virtual methods
.method close()V
    .locals 2

    :try_start_0
    iget-object v0, p0, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->root:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iget-object v1, p0, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->setMenuState(Z)V

    const/4 v0, 0x0

    iput-object v0, p0, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->root:Landroid/widget/FrameLayout;

    iput-object v0, p0, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->text:Landroid/widget/TextView;

    invoke-static {v0}, Lorg/hongen/sonylutprobe/SuperFilmPicker;->access$002(Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;)Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;

    return-void
.end method

.method handle(Landroid/view/KeyEvent;)Z
    .locals 4

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    :cond_0
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getScanCode()I

    move-result v0

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p1

    const/16 v2, 0x202

    if-eq v0, v2, :cond_c

    if-eq v0, v2, :cond_c

    const/4 v2, 0x4

    if-eq p1, v2, :cond_c

    const/16 v2, 0x52

    if-ne p1, v2, :cond_1

    goto :goto_5

    :cond_1
    const/16 v2, 0x67

    const/4 v3, -0x1

    if-eq v0, v2, :cond_b

    const/16 v2, 0x13

    if-eq p1, v2, :cond_b

    const/16 v2, 0x20e

    if-eq v0, v2, :cond_b

    const/16 v2, 0x211

    if-eq v0, v2, :cond_b

    const/16 v2, 0x27a

    if-ne v0, v2, :cond_2

    goto :goto_4

    :cond_2
    const/16 v2, 0x6c

    if-eq v0, v2, :cond_a

    const/16 v2, 0x14

    if-eq p1, v2, :cond_a

    const/16 v2, 0x20d

    if-eq v0, v2, :cond_a

    const/16 v2, 0x210

    if-eq v0, v2, :cond_a

    const/16 v2, 0x27b

    if-ne v0, v2, :cond_3

    goto :goto_3

    :cond_3
    const/16 v2, 0x69

    if-eq v0, v2, :cond_9

    const/16 v2, 0x15

    if-ne p1, v2, :cond_4

    goto :goto_2

    :cond_4
    const/16 v2, 0x6a

    if-eq v0, v2, :cond_8

    const/16 v2, 0x16

    if-ne p1, v2, :cond_5

    goto :goto_1

    :cond_5
    const/16 v2, 0xe8

    if-eq v0, v2, :cond_7

    const/16 v0, 0x17

    if-eq p1, v0, :cond_7

    const/16 v0, 0x42

    if-ne p1, v0, :cond_6

    goto :goto_0

    :cond_6
    return v1

    :cond_7
    :goto_0
    invoke-virtual {p0}, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->close()V

    return v1

    :cond_8
    :goto_1
    invoke-direct {p0, v1}, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->changeCategory(I)V

    return v1

    :cond_9
    :goto_2
    invoke-direct {p0, v3}, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->changeCategory(I)V

    return v1

    :cond_a
    :goto_3
    invoke-direct {p0, v1}, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->move(I)V

    return v1

    :cond_b
    :goto_4
    invoke-direct {p0, v3}, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->move(I)V

    return v1

    :cond_c
    :goto_5
    invoke-virtual {p0}, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->close()V

    return v1
.end method

.method show()V
    .locals 4

    invoke-direct {p0}, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->load()V

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->setMenuState(Z)V

    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->activity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->root:Landroid/widget/FrameLayout;

    const/high16 v1, -0x5a000000

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->activity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->text:Landroid/widget/TextView;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, p0, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->text:Landroid/widget/TextView;

    const/high16 v2, 0x41a80000    # 21.0f

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextSize(F)V

    iget-object v0, p0, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->text:Landroid/widget/TextView;

    const/16 v2, 0x33

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setGravity(I)V

    iget-object v0, p0, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->text:Landroid/widget/TextView;

    const/16 v2, 0x2c

    const/16 v3, 0x1c

    invoke-virtual {v0, v2, v3, v2, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object v0, p0, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->root:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->text:Landroid/widget/TextView;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->activity:Landroid/app/Activity;

    iget-object v2, p0, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->root:Landroid/widget/FrameLayout;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/app/Activity;->addContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v0, 0x0

    iput v0, p0, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->selected:I

    iput v0, p0, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->top:I

    invoke-direct {p0}, Lorg/hongen/sonylutprobe/SuperFilmPicker$Overlay;->render()V

    return-void
.end method
