.class public Lcom/meizu/imageproc/SurfaceTextureWrapper;
.super Landroid/graphics/SurfaceTexture;
.implements Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/meizu/imageproc/SurfaceTextureWrapper$a;
    }
.end annotation

.field private volatile mListener:Lcom/meizu/imageproc/SurfaceTextureWrapper$a;
.field private mSurface:Landroid/view/Surface;

.method public constructor <init>(I)V
    .locals 0
    invoke-direct {p0, p1}, Landroid/graphics/SurfaceTexture;-><init>(I)V
    return-void
.end method

.method public constructor <init>(IZ)V
    .locals 0
    invoke-direct {p0, p1, p2}, Landroid/graphics/SurfaceTexture;-><init>(IZ)V
    return-void
.end method

.method public constructor <init>(Z)V
    .locals 0
    invoke-direct {p0, p1}, Landroid/graphics/SurfaceTexture;-><init>(Z)V
    return-void
.end method

.method public createSurface()Landroid/view/Surface;
    .locals 1
    iget-object v0, p0, Lcom/meizu/imageproc/SurfaceTextureWrapper;->mSurface:Landroid/view/Surface;
    if-nez v0, :ready

    new-instance v0, Landroid/view/Surface;
    invoke-direct {v0, p0}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V
    iput-object v0, p0, Lcom/meizu/imageproc/SurfaceTextureWrapper;->mSurface:Landroid/view/Surface;

    :ready
    return-object v0
.end method

.method public setOnFrameAvailableListener(Lcom/meizu/imageproc/SurfaceTextureWrapper$a;)V
    .locals 1
    const/4 v0, 0x0
    invoke-virtual {p0, p1, v0}, Lcom/meizu/imageproc/SurfaceTextureWrapper;->setOnFrameAvailableListener(Lcom/meizu/imageproc/SurfaceTextureWrapper$a;Landroid/os/Handler;)V
    return-void
.end method

.method public setOnFrameAvailableListener(Lcom/meizu/imageproc/SurfaceTextureWrapper$a;Landroid/os/Handler;)V
    .locals 1
    iput-object p1, p0, Lcom/meizu/imageproc/SurfaceTextureWrapper;->mListener:Lcom/meizu/imageproc/SurfaceTextureWrapper$a;
    const/4 v0, 0x0
    if-eqz p1, :register
    move-object v0, p0

    :register
    invoke-super {p0, v0, p2}, Landroid/graphics/SurfaceTexture;->setOnFrameAvailableListener(Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;Landroid/os/Handler;)V
    return-void
.end method

.method public onFrameAvailable(Landroid/graphics/SurfaceTexture;)V
    .locals 1
    iget-object v0, p0, Lcom/meizu/imageproc/SurfaceTextureWrapper;->mListener:Lcom/meizu/imageproc/SurfaceTextureWrapper$a;
    if-eqz v0, :done
    invoke-interface {v0, p0}, Lcom/meizu/imageproc/SurfaceTextureWrapper$a;->a(Lcom/meizu/imageproc/SurfaceTextureWrapper;)V

    :done
    return-void
.end method

.method public release()V
    .locals 2
    const/4 v0, 0x0
    invoke-virtual {p0, v0}, Lcom/meizu/imageproc/SurfaceTextureWrapper;->setOnFrameAvailableListener(Lcom/meizu/imageproc/SurfaceTextureWrapper$a;)V

    iget-object v1, p0, Lcom/meizu/imageproc/SurfaceTextureWrapper;->mSurface:Landroid/view/Surface;
    if-eqz v1, :done
    iput-object v0, p0, Lcom/meizu/imageproc/SurfaceTextureWrapper;->mSurface:Landroid/view/Surface;
    invoke-virtual {v1}, Landroid/view/Surface;->release()V

    :done
    invoke-super {p0}, Landroid/graphics/SurfaceTexture;->release()V
    return-void
.end method
