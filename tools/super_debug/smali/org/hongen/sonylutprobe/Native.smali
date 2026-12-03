.class final Lorg/hongen/sonylutprobe/Native;
.super Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, "sonylut"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    return-void
.end method

.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static native compileLut(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
.end method

.method static native create(Ljava/lang/String;I)J
.end method

.method static native createCompiled(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)J
.end method

.method static native destroy(J)V
.end method

.method static native deviceInfo(Ljava/lang/Object;)Ljava/lang/String;
.end method

.method static native deviceLut(Ljava/lang/Object;Ljava/lang/String;IZ)Ljava/lang/String;
.end method

.method static native deviceLutCached(Ljava/lang/Object;JZ)Ljava/lang/String;
.end method

.method static native deviceLutLoadInfo(J)Ljava/lang/String;
.end method

.method static native deviceLutReview(Ljava/lang/Object;JLandroid/graphics/Bitmap;Z)Ljava/lang/String;
.end method

.method static native deviceLutReviewBeauty(Ljava/lang/Object;JLandroid/graphics/Bitmap;ZII)Ljava/lang/String;
.end method

.method static native devicePreview(Ljava/lang/Object;Landroid/graphics/Bitmap;Z)V
.end method

.method static native deviceRead(Ljava/lang/Object;II)[B
.end method

.method static native file(JLjava/lang/String;Ljava/lang/String;IZ)Ljava/lang/String;
.end method

.method static native filePipelined(JLjava/lang/String;Ljava/lang/String;IZ)Ljava/lang/String;
.end method

.method static native fitPreview(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.end method

.method static native frame(JLjava/nio/ByteBuffer;ILandroid/graphics/Bitmap;)Ljava/lang/String;
.end method

.method static native inspectLut(Ljava/lang/String;)I
.end method

.method static native prepareDeviceLut(Ljava/lang/String;I)J
.end method

.method static native prepareDeviceLutCompiled(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)J
.end method

.method static native releaseDeviceLut(J)V
.end method

.method static native saveSonyStream(Ljava/io/InputStream;Ljava/lang/String;)J
.end method
