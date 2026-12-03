.class Lorg/hongen/sonylutprobe/NasBackup$4;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/hongen/sonylutprobe/NasBackup;->test(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$current:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lorg/hongen/sonylutprobe/NasBackup$4;->val$current:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    invoke-static {}, Lorg/hongen/sonylutprobe/NasBackup$Config;->load()Lorg/hongen/sonylutprobe/NasBackup$Config;

    move-result-object v0

    iget-object v1, v0, Lorg/hongen/sonylutprobe/NasBackup$Config;->host:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_0

    iget-object v0, p0, Lorg/hongen/sonylutprobe/NasBackup$4;->val$current:Landroid/app/Activity;

    const-string v1, "\u672a\u914d\u7f6e NAS \u5730\u5740"

    invoke-static {v0, v1}, Lorg/hongen/sonylutprobe/SuperLog;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    return-void

    :cond_0
    :try_start_0
    invoke-static {v0}, Lorg/hongen/sonylutprobe/NasBackup;->access$200(Lorg/hongen/sonylutprobe/NasBackup$Config;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_1

    iget-object v0, p0, Lorg/hongen/sonylutprobe/NasBackup$4;->val$current:Landroid/app/Activity;

    const-string v1, "NAS \u767b\u5f55\u5931\u8d25"

    invoke-static {v0, v1}, Lorg/hongen/sonylutprobe/SuperLog;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    return-void

    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "portal/apis/fileExplorer/fileExplorer.cgi?act=file_list&sid="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v1}, Lorg/hongen/sonylutprobe/NasBackup;->access$300(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "&path="

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v0, Lorg/hongen/sonylutprobe/NasBackup$Config;->path:Ljava/lang/String;

    invoke-static {v1}, Lorg/hongen/sonylutprobe/NasBackup;->access$300(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "&filter=&start=0&limit=10&onlydir=false"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lorg/hongen/sonylutprobe/NasBackup;->access$400(Lorg/hongen/sonylutprobe/NasBackup$Config;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "nas test list "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/hongen/sonylutprobe/SuperLog;->log(Ljava/lang/String;)V

    iget-object v0, p0, Lorg/hongen/sonylutprobe/NasBackup$4;->val$current:Landroid/app/Activity;

    const-string v1, "NAS \u8fde\u63a5\u6210\u529f\uff0c\u76ee\u5f55\u53ef\u8bbf\u95ee"

    invoke-static {v0, v1}, Lorg/hongen/sonylutprobe/SuperLog;->toast(Landroid/app/Activity;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "nas test fail "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lorg/hongen/sonylutprobe/SuperLog;->log(Ljava/lang/String;)V

    iget-object v1, p0, Lorg/hongen/sonylutprobe/NasBackup$4;->val$current:Landroid/app/Activity;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "NAS \u6d4b\u8bd5\u5931\u8d25: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lorg/hongen/sonylutprobe/SuperLog;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    :goto_0
    return-void
.end method
