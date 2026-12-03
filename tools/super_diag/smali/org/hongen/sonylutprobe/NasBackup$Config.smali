.class final Lorg/hongen/sonylutprobe/NasBackup$Config;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/hongen/sonylutprobe/NasBackup;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Config"
.end annotation


# instance fields
.field final account:Ljava/lang/String;

.field final exists:Z

.field final host:Ljava/lang/String;

.field final https:Z

.field final overwrite:Z

.field final password:Ljava/lang/String;

.field final path:Ljava/lang/String;

.field final port:I


# direct methods
.method private constructor <init>(Ljava/lang/String;IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/hongen/sonylutprobe/NasBackup$Config;->host:Ljava/lang/String;

    iput p2, p0, Lorg/hongen/sonylutprobe/NasBackup$Config;->port:I

    iput-boolean p3, p0, Lorg/hongen/sonylutprobe/NasBackup$Config;->https:Z

    iput-object p4, p0, Lorg/hongen/sonylutprobe/NasBackup$Config;->account:Ljava/lang/String;

    iput-object p5, p0, Lorg/hongen/sonylutprobe/NasBackup$Config;->password:Ljava/lang/String;

    invoke-virtual {p6}, Ljava/lang/String;->length()I

    move-result p1

    if-nez p1, :cond_0

    const-string p6, "/"

    :cond_0
    iput-object p6, p0, Lorg/hongen/sonylutprobe/NasBackup$Config;->path:Ljava/lang/String;

    iput-boolean p7, p0, Lorg/hongen/sonylutprobe/NasBackup$Config;->overwrite:Z

    iput-boolean p8, p0, Lorg/hongen/sonylutprobe/NasBackup$Config;->exists:Z

    return-void
.end method

.method static load()Lorg/hongen/sonylutprobe/NasBackup$Config;
    .locals 18

    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v2

    const-string v3, "SONYLUT"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v2, "nas.conf"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v11

    const-string v1, ""

    const/4 v2, 0x0

    const-string v3, "/"

    const/16 v4, 0x1f40

    if-eqz v11, :cond_f

    :try_start_0
    new-instance v5, Ljava/io/FileInputStream;

    invoke-direct {v5, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v6, 0x1000

    new-array v6, v6, [B

    :goto_0
    invoke-virtual {v5, v6}, Ljava/io/FileInputStream;->read([B)I

    move-result v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    if-ltz v7, :cond_0

    :try_start_1
    invoke-virtual {v0, v6, v2, v7}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    move-object v4, v1

    move-object v6, v3

    goto/16 :goto_5

    :cond_0
    :try_start_2
    invoke-virtual {v5}, Ljava/io/FileInputStream;->close()V

    const-string v5, "UTF-8"

    invoke-virtual {v0, v5}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v5, "\n"

    invoke-virtual {v0, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v5, v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    move-object v4, v1

    move-object v6, v3

    const/16 v7, 0x1f40

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object v3, v4

    :goto_1
    if-ge v8, v5, :cond_e

    :try_start_3
    aget-object v12, v0, v8

    invoke-virtual {v12}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v13

    if-eqz v13, :cond_d

    const-string v13, "#"

    invoke-virtual {v12, v13}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_1

    goto/16 :goto_4

    :cond_1
    const/16 v13, 0x3d

    invoke-virtual {v12, v13}, Ljava/lang/String;->indexOf(I)I

    move-result v13

    if-gtz v13, :cond_2

    goto/16 :goto_4

    :cond_2
    invoke-virtual {v12, v2, v13}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v14

    sget-object v15, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v14, v15}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v14

    add-int/lit8 v13, v13, 0x1

    invoke-virtual {v12, v13}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v12

    const-string v13, "host"

    invoke-virtual {v14, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_3

    move-object v1, v12

    goto/16 :goto_4

    :cond_3
    const-string v13, "port"

    invoke-virtual {v14, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_4

    invoke-static {v12}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    goto :goto_4

    :cond_4
    const-string v13, "https"

    invoke-virtual {v14, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    const-string v15, "true"

    const-string v2, "1"

    const/16 v16, 0x1

    if-eqz v13, :cond_7

    :try_start_4
    invoke-virtual {v12, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_6

    invoke-virtual {v12, v15}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_5

    goto :goto_2

    :cond_5
    const/4 v9, 0x0

    goto :goto_4

    :cond_6
    :goto_2
    const/4 v9, 0x1

    goto :goto_4

    :cond_7
    const-string v13, "account"

    invoke-virtual {v14, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_8

    move-object v3, v12

    goto :goto_4

    :cond_8
    const-string v13, "password"

    invoke-virtual {v14, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_9

    move-object v4, v12

    goto :goto_4

    :cond_9
    const-string v13, "path"

    invoke-virtual {v14, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_a

    move-object v6, v12

    goto :goto_4

    :cond_a
    const-string v13, "overwrite"

    invoke-virtual {v14, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_d

    invoke-virtual {v12, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_c

    invoke-virtual {v12, v15}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    if-eqz v2, :cond_b

    goto :goto_3

    :cond_b
    const/4 v10, 0x0

    goto :goto_4

    :cond_c
    :goto_3
    const/4 v10, 0x1

    :cond_d
    :goto_4
    add-int/lit8 v8, v8, 0x1

    const/4 v2, 0x0

    goto/16 :goto_1

    :catchall_1
    move-exception v0

    move v2, v9

    goto :goto_6

    :cond_e
    move-object v8, v4

    move v5, v7

    move-object v4, v1

    move-object v7, v3

    move/from16 v17, v9

    move-object v9, v6

    move/from16 v6, v17

    goto :goto_7

    :catchall_2
    move-exception v0

    move-object v4, v1

    move-object v6, v3

    const/4 v2, 0x0

    :goto_5
    const/16 v7, 0x1f40

    const/4 v10, 0x0

    move-object v3, v4

    :goto_6
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "nas config fail "

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/hongen/sonylutprobe/SuperLog;->log(Ljava/lang/String;)V

    move-object v8, v4

    move-object v9, v6

    move v5, v7

    move-object v4, v1

    move v6, v2

    move-object v7, v3

    goto :goto_7

    :cond_f
    move-object v4, v1

    move-object v7, v4

    move-object v8, v7

    move-object v9, v3

    const/16 v5, 0x1f40

    const/4 v6, 0x0

    const/4 v10, 0x0

    :goto_7
    new-instance v0, Lorg/hongen/sonylutprobe/NasBackup$Config;

    move-object v3, v0

    invoke-direct/range {v3 .. v11}, Lorg/hongen/sonylutprobe/NasBackup$Config;-><init>(Ljava/lang/String;IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)V

    return-object v0
.end method


# virtual methods
.method file()Ljava/io/File;
    .locals 4

    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v2

    const-string v3, "SONYLUT"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v2, "nas.conf"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method
