.class public interface abstract Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$PreviewHostApi;
.super Ljava/lang/Object;
.source "GeneratedCameraXLibrary.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/flutter/plugins/camerax/GeneratedCameraXLibrary;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "PreviewHostApi"
.end annotation


# direct methods
.method public static getCodec()Lio/flutter/plugin/common/MessageCodec;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/flutter/plugin/common/MessageCodec<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 1743
    sget-object v0, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$PreviewHostApiCodec;->INSTANCE:Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$PreviewHostApiCodec;

    return-object v0
.end method

.method public static synthetic lambda$setup$0(Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$PreviewHostApi;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V
    .locals 11
    .param p0, "api"    # Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$PreviewHostApi;
    .param p1, "message"    # Ljava/lang/Object;
    .param p2, "reply"    # Lio/flutter/plugin/common/BasicMessageChannel$Reply;

    .line 1754
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1755
    .local v0, "wrapped":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    move-object v1, p1

    check-cast v1, Ljava/util/ArrayList;

    .line 1756
    .local v1, "args":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    .line 1757
    .local v3, "identifierArg":Ljava/lang/Number;
    const/4 v4, 0x1

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    .line 1758
    .local v4, "rotationArg":Ljava/lang/Number;
    const/4 v5, 0x2

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Number;

    .line 1760
    .local v5, "resolutionSelectorIdArg":Ljava/lang/Number;
    nop

    .line 1761
    const/4 v6, 0x0

    if-nez v3, :cond_0

    move-object v7, v6

    goto :goto_0

    :cond_0
    :try_start_0
    invoke-virtual {v3}, Ljava/lang/Number;->longValue()J

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    .line 1762
    :goto_0
    if-nez v4, :cond_1

    move-object v8, v6

    goto :goto_1

    :cond_1
    invoke-virtual {v4}, Ljava/lang/Number;->longValue()J

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    .line 1763
    :goto_1
    if-nez v5, :cond_2

    .line 1764
    move-object v9, v6

    goto :goto_2

    .line 1765
    :cond_2
    invoke-virtual {v5}, Ljava/lang/Number;->longValue()J

    move-result-wide v9

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    .line 1760
    :goto_2
    invoke-interface {p0, v7, v8, v9}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$PreviewHostApi;->create(Ljava/lang/Long;Ljava/lang/Long;Ljava/lang/Long;)V

    .line 1766
    invoke-virtual {v0, v2, v6}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1770
    goto :goto_3

    .line 1767
    :catchall_0
    move-exception v2

    .line 1768
    .local v2, "exception":Ljava/lang/Throwable;
    invoke-static {v2}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary;->wrapError(Ljava/lang/Throwable;)Ljava/util/ArrayList;

    move-result-object v6

    .line 1769
    .local v6, "wrappedError":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    move-object v0, v6

    .line 1771
    .end local v2    # "exception":Ljava/lang/Throwable;
    .end local v6    # "wrappedError":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    :goto_3
    invoke-interface {p2, v0}, Lio/flutter/plugin/common/BasicMessageChannel$Reply;->reply(Ljava/lang/Object;)V

    .line 1772
    return-void
.end method

.method public static synthetic lambda$setup$1(Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$PreviewHostApi;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V
    .locals 6
    .param p0, "api"    # Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$PreviewHostApi;
    .param p1, "message"    # Ljava/lang/Object;
    .param p2, "reply"    # Lio/flutter/plugin/common/BasicMessageChannel$Reply;

    .line 1786
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1787
    .local v0, "wrapped":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    move-object v1, p1

    check-cast v1, Ljava/util/ArrayList;

    .line 1788
    .local v1, "args":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    .line 1790
    .local v3, "identifierArg":Ljava/lang/Number;
    nop

    .line 1792
    if-nez v3, :cond_0

    const/4 v4, 0x0

    goto :goto_0

    :cond_0
    :try_start_0
    invoke-virtual {v3}, Ljava/lang/Number;->longValue()J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    .line 1791
    :goto_0
    invoke-interface {p0, v4}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$PreviewHostApi;->setSurfaceProvider(Ljava/lang/Long;)Ljava/lang/Long;

    move-result-object v4

    .line 1793
    .local v4, "output":Ljava/lang/Long;
    invoke-virtual {v0, v2, v4}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1797
    .end local v4    # "output":Ljava/lang/Long;
    goto :goto_1

    .line 1794
    :catchall_0
    move-exception v2

    .line 1795
    .local v2, "exception":Ljava/lang/Throwable;
    invoke-static {v2}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary;->wrapError(Ljava/lang/Throwable;)Ljava/util/ArrayList;

    move-result-object v4

    .line 1796
    .local v4, "wrappedError":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    move-object v0, v4

    .line 1798
    .end local v2    # "exception":Ljava/lang/Throwable;
    .end local v4    # "wrappedError":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    :goto_1
    invoke-interface {p2, v0}, Lio/flutter/plugin/common/BasicMessageChannel$Reply;->reply(Ljava/lang/Object;)V

    .line 1799
    return-void
.end method

.method public static synthetic lambda$setup$2(Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$PreviewHostApi;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V
    .locals 3
    .param p0, "api"    # Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$PreviewHostApi;
    .param p1, "message"    # Ljava/lang/Object;
    .param p2, "reply"    # Lio/flutter/plugin/common/BasicMessageChannel$Reply;

    .line 1813
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1815
    .local v0, "wrapped":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    :try_start_0
    invoke-interface {p0}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$PreviewHostApi;->releaseFlutterSurfaceTexture()V

    .line 1816
    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1820
    goto :goto_0

    .line 1817
    :catchall_0
    move-exception v1

    .line 1818
    .local v1, "exception":Ljava/lang/Throwable;
    invoke-static {v1}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary;->wrapError(Ljava/lang/Throwable;)Ljava/util/ArrayList;

    move-result-object v2

    .line 1819
    .local v2, "wrappedError":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    move-object v0, v2

    .line 1821
    .end local v1    # "exception":Ljava/lang/Throwable;
    .end local v2    # "wrappedError":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    :goto_0
    invoke-interface {p2, v0}, Lio/flutter/plugin/common/BasicMessageChannel$Reply;->reply(Ljava/lang/Object;)V

    .line 1822
    return-void
.end method

.method public static synthetic lambda$setup$3(Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$PreviewHostApi;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V
    .locals 6
    .param p0, "api"    # Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$PreviewHostApi;
    .param p1, "message"    # Ljava/lang/Object;
    .param p2, "reply"    # Lio/flutter/plugin/common/BasicMessageChannel$Reply;

    .line 1834
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1835
    .local v0, "wrapped":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    move-object v1, p1

    check-cast v1, Ljava/util/ArrayList;

    .line 1836
    .local v1, "args":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    .line 1838
    .local v3, "identifierArg":Ljava/lang/Number;
    nop

    .line 1840
    if-nez v3, :cond_0

    const/4 v4, 0x0

    goto :goto_0

    :cond_0
    :try_start_0
    invoke-virtual {v3}, Ljava/lang/Number;->longValue()J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    .line 1839
    :goto_0
    invoke-interface {p0, v4}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$PreviewHostApi;->getResolutionInfo(Ljava/lang/Long;)Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ResolutionInfo;

    move-result-object v4

    .line 1841
    .local v4, "output":Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ResolutionInfo;
    invoke-virtual {v0, v2, v4}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1845
    .end local v4    # "output":Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ResolutionInfo;
    goto :goto_1

    .line 1842
    :catchall_0
    move-exception v2

    .line 1843
    .local v2, "exception":Ljava/lang/Throwable;
    invoke-static {v2}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary;->wrapError(Ljava/lang/Throwable;)Ljava/util/ArrayList;

    move-result-object v4

    .line 1844
    .local v4, "wrappedError":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    move-object v0, v4

    .line 1846
    .end local v2    # "exception":Ljava/lang/Throwable;
    .end local v4    # "wrappedError":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    :goto_1
    invoke-interface {p2, v0}, Lio/flutter/plugin/common/BasicMessageChannel$Reply;->reply(Ljava/lang/Object;)V

    .line 1847
    return-void
.end method

.method public static synthetic lambda$setup$4(Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$PreviewHostApi;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V
    .locals 9
    .param p0, "api"    # Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$PreviewHostApi;
    .param p1, "message"    # Ljava/lang/Object;
    .param p2, "reply"    # Lio/flutter/plugin/common/BasicMessageChannel$Reply;

    .line 1859
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1860
    .local v0, "wrapped":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    move-object v1, p1

    check-cast v1, Ljava/util/ArrayList;

    .line 1861
    .local v1, "args":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    .line 1862
    .local v3, "identifierArg":Ljava/lang/Number;
    const/4 v4, 0x1

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    .line 1864
    .local v4, "rotationArg":Ljava/lang/Number;
    nop

    .line 1865
    const/4 v5, 0x0

    if-nez v3, :cond_0

    move-object v6, v5

    goto :goto_0

    :cond_0
    :try_start_0
    invoke-virtual {v3}, Ljava/lang/Number;->longValue()J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    .line 1866
    :goto_0
    if-nez v4, :cond_1

    move-object v7, v5

    goto :goto_1

    :cond_1
    invoke-virtual {v4}, Ljava/lang/Number;->longValue()J

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    .line 1864
    :goto_1
    invoke-interface {p0, v6, v7}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$PreviewHostApi;->setTargetRotation(Ljava/lang/Long;Ljava/lang/Long;)V

    .line 1867
    invoke-virtual {v0, v2, v5}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1871
    goto :goto_2

    .line 1868
    :catchall_0
    move-exception v2

    .line 1869
    .local v2, "exception":Ljava/lang/Throwable;
    invoke-static {v2}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary;->wrapError(Ljava/lang/Throwable;)Ljava/util/ArrayList;

    move-result-object v5

    .line 1870
    .local v5, "wrappedError":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    move-object v0, v5

    .line 1872
    .end local v2    # "exception":Ljava/lang/Throwable;
    .end local v5    # "wrappedError":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    :goto_2
    invoke-interface {p2, v0}, Lio/flutter/plugin/common/BasicMessageChannel$Reply;->reply(Ljava/lang/Object;)V

    .line 1873
    return-void
.end method

.method public static synthetic lambda$setup$5(Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$PreviewHostApi;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V
    .locals 3
    .param p0, "api"    # Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$PreviewHostApi;
    .param p1, "message"    # Ljava/lang/Object;
    .param p2, "reply"    # Lio/flutter/plugin/common/BasicMessageChannel$Reply;

    .line 1887
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1889
    .local v0, "wrapped":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    :try_start_0
    invoke-interface {p0}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$PreviewHostApi;->surfaceProducerHandlesCropAndRotation()Ljava/lang/Boolean;

    move-result-object v1

    .line 1890
    .local v1, "output":Ljava/lang/Boolean;
    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1894
    .end local v1    # "output":Ljava/lang/Boolean;
    goto :goto_0

    .line 1891
    :catchall_0
    move-exception v1

    .line 1892
    .local v1, "exception":Ljava/lang/Throwable;
    invoke-static {v1}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary;->wrapError(Ljava/lang/Throwable;)Ljava/util/ArrayList;

    move-result-object v2

    .line 1893
    .local v2, "wrappedError":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    move-object v0, v2

    .line 1895
    .end local v1    # "exception":Ljava/lang/Throwable;
    .end local v2    # "wrappedError":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    :goto_0
    invoke-interface {p2, v0}, Lio/flutter/plugin/common/BasicMessageChannel$Reply;->reply(Ljava/lang/Object;)V

    .line 1896
    return-void
.end method

.method public static setup(Lio/flutter/plugin/common/BinaryMessenger;Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$PreviewHostApi;)V
    .locals 4
    .param p0, "binaryMessenger"    # Lio/flutter/plugin/common/BinaryMessenger;
    .param p1, "api"    # Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$PreviewHostApi;

    .line 1748
    new-instance v0, Lio/flutter/plugin/common/BasicMessageChannel;

    .line 1750
    invoke-static {}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$PreviewHostApi;->getCodec()Lio/flutter/plugin/common/MessageCodec;

    move-result-object v1

    const-string v2, "dev.flutter.pigeon.PreviewHostApi.create"

    invoke-direct {v0, p0, v2, v1}, Lio/flutter/plugin/common/BasicMessageChannel;-><init>(Lio/flutter/plugin/common/BinaryMessenger;Ljava/lang/String;Lio/flutter/plugin/common/MessageCodec;)V

    .line 1751
    .local v0, "channel":Lio/flutter/plugin/common/BasicMessageChannel;, "Lio/flutter/plugin/common/BasicMessageChannel<Ljava/lang/Object;>;"
    const/4 v1, 0x0

    if-eqz p1, :cond_0

    .line 1752
    new-instance v2, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$PreviewHostApi$$ExternalSyntheticLambda0;

    invoke-direct {v2, p1}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$PreviewHostApi$$ExternalSyntheticLambda0;-><init>(Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$PreviewHostApi;)V

    invoke-virtual {v0, v2}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    goto :goto_0

    .line 1774
    :cond_0
    invoke-virtual {v0, v1}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    .line 1778
    .end local v0    # "channel":Lio/flutter/plugin/common/BasicMessageChannel;, "Lio/flutter/plugin/common/BasicMessageChannel<Ljava/lang/Object;>;"
    :goto_0
    new-instance v0, Lio/flutter/plugin/common/BasicMessageChannel;

    .line 1782
    invoke-static {}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$PreviewHostApi;->getCodec()Lio/flutter/plugin/common/MessageCodec;

    move-result-object v2

    const-string v3, "dev.flutter.pigeon.PreviewHostApi.setSurfaceProvider"

    invoke-direct {v0, p0, v3, v2}, Lio/flutter/plugin/common/BasicMessageChannel;-><init>(Lio/flutter/plugin/common/BinaryMessenger;Ljava/lang/String;Lio/flutter/plugin/common/MessageCodec;)V

    .line 1783
    .restart local v0    # "channel":Lio/flutter/plugin/common/BasicMessageChannel;, "Lio/flutter/plugin/common/BasicMessageChannel<Ljava/lang/Object;>;"
    if-eqz p1, :cond_1

    .line 1784
    new-instance v2, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$PreviewHostApi$$ExternalSyntheticLambda1;

    invoke-direct {v2, p1}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$PreviewHostApi$$ExternalSyntheticLambda1;-><init>(Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$PreviewHostApi;)V

    invoke-virtual {v0, v2}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    goto :goto_1

    .line 1801
    :cond_1
    invoke-virtual {v0, v1}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    .line 1805
    .end local v0    # "channel":Lio/flutter/plugin/common/BasicMessageChannel;, "Lio/flutter/plugin/common/BasicMessageChannel<Ljava/lang/Object;>;"
    :goto_1
    new-instance v0, Lio/flutter/plugin/common/BasicMessageChannel;

    .line 1809
    invoke-static {}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$PreviewHostApi;->getCodec()Lio/flutter/plugin/common/MessageCodec;

    move-result-object v2

    const-string v3, "dev.flutter.pigeon.PreviewHostApi.releaseFlutterSurfaceTexture"

    invoke-direct {v0, p0, v3, v2}, Lio/flutter/plugin/common/BasicMessageChannel;-><init>(Lio/flutter/plugin/common/BinaryMessenger;Ljava/lang/String;Lio/flutter/plugin/common/MessageCodec;)V

    .line 1810
    .restart local v0    # "channel":Lio/flutter/plugin/common/BasicMessageChannel;, "Lio/flutter/plugin/common/BasicMessageChannel<Ljava/lang/Object;>;"
    if-eqz p1, :cond_2

    .line 1811
    new-instance v2, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$PreviewHostApi$$ExternalSyntheticLambda2;

    invoke-direct {v2, p1}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$PreviewHostApi$$ExternalSyntheticLambda2;-><init>(Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$PreviewHostApi;)V

    invoke-virtual {v0, v2}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    goto :goto_2

    .line 1824
    :cond_2
    invoke-virtual {v0, v1}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    .line 1828
    .end local v0    # "channel":Lio/flutter/plugin/common/BasicMessageChannel;, "Lio/flutter/plugin/common/BasicMessageChannel<Ljava/lang/Object;>;"
    :goto_2
    new-instance v0, Lio/flutter/plugin/common/BasicMessageChannel;

    .line 1830
    invoke-static {}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$PreviewHostApi;->getCodec()Lio/flutter/plugin/common/MessageCodec;

    move-result-object v2

    const-string v3, "dev.flutter.pigeon.PreviewHostApi.getResolutionInfo"

    invoke-direct {v0, p0, v3, v2}, Lio/flutter/plugin/common/BasicMessageChannel;-><init>(Lio/flutter/plugin/common/BinaryMessenger;Ljava/lang/String;Lio/flutter/plugin/common/MessageCodec;)V

    .line 1831
    .restart local v0    # "channel":Lio/flutter/plugin/common/BasicMessageChannel;, "Lio/flutter/plugin/common/BasicMessageChannel<Ljava/lang/Object;>;"
    if-eqz p1, :cond_3

    .line 1832
    new-instance v2, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$PreviewHostApi$$ExternalSyntheticLambda3;

    invoke-direct {v2, p1}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$PreviewHostApi$$ExternalSyntheticLambda3;-><init>(Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$PreviewHostApi;)V

    invoke-virtual {v0, v2}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    goto :goto_3

    .line 1849
    :cond_3
    invoke-virtual {v0, v1}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    .line 1853
    .end local v0    # "channel":Lio/flutter/plugin/common/BasicMessageChannel;, "Lio/flutter/plugin/common/BasicMessageChannel<Ljava/lang/Object;>;"
    :goto_3
    new-instance v0, Lio/flutter/plugin/common/BasicMessageChannel;

    .line 1855
    invoke-static {}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$PreviewHostApi;->getCodec()Lio/flutter/plugin/common/MessageCodec;

    move-result-object v2

    const-string v3, "dev.flutter.pigeon.PreviewHostApi.setTargetRotation"

    invoke-direct {v0, p0, v3, v2}, Lio/flutter/plugin/common/BasicMessageChannel;-><init>(Lio/flutter/plugin/common/BinaryMessenger;Ljava/lang/String;Lio/flutter/plugin/common/MessageCodec;)V

    .line 1856
    .restart local v0    # "channel":Lio/flutter/plugin/common/BasicMessageChannel;, "Lio/flutter/plugin/common/BasicMessageChannel<Ljava/lang/Object;>;"
    if-eqz p1, :cond_4

    .line 1857
    new-instance v2, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$PreviewHostApi$$ExternalSyntheticLambda4;

    invoke-direct {v2, p1}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$PreviewHostApi$$ExternalSyntheticLambda4;-><init>(Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$PreviewHostApi;)V

    invoke-virtual {v0, v2}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    goto :goto_4

    .line 1875
    :cond_4
    invoke-virtual {v0, v1}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    .line 1879
    .end local v0    # "channel":Lio/flutter/plugin/common/BasicMessageChannel;, "Lio/flutter/plugin/common/BasicMessageChannel<Ljava/lang/Object;>;"
    :goto_4
    new-instance v0, Lio/flutter/plugin/common/BasicMessageChannel;

    .line 1883
    invoke-static {}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$PreviewHostApi;->getCodec()Lio/flutter/plugin/common/MessageCodec;

    move-result-object v2

    const-string v3, "dev.flutter.pigeon.PreviewHostApi.surfaceProducerHandlesCropAndRotation"

    invoke-direct {v0, p0, v3, v2}, Lio/flutter/plugin/common/BasicMessageChannel;-><init>(Lio/flutter/plugin/common/BinaryMessenger;Ljava/lang/String;Lio/flutter/plugin/common/MessageCodec;)V

    .line 1884
    .restart local v0    # "channel":Lio/flutter/plugin/common/BasicMessageChannel;, "Lio/flutter/plugin/common/BasicMessageChannel<Ljava/lang/Object;>;"
    if-eqz p1, :cond_5

    .line 1885
    new-instance v1, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$PreviewHostApi$$ExternalSyntheticLambda5;

    invoke-direct {v1, p1}, Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$PreviewHostApi$$ExternalSyntheticLambda5;-><init>(Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$PreviewHostApi;)V

    invoke-virtual {v0, v1}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    goto :goto_5

    .line 1898
    :cond_5
    invoke-virtual {v0, v1}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    .line 1901
    .end local v0    # "channel":Lio/flutter/plugin/common/BasicMessageChannel;, "Lio/flutter/plugin/common/BasicMessageChannel<Ljava/lang/Object;>;"
    :goto_5
    return-void
.end method


# virtual methods
.method public abstract create(Ljava/lang/Long;Ljava/lang/Long;Ljava/lang/Long;)V
.end method

.method public abstract getResolutionInfo(Ljava/lang/Long;)Lio/flutter/plugins/camerax/GeneratedCameraXLibrary$ResolutionInfo;
.end method

.method public abstract releaseFlutterSurfaceTexture()V
.end method

.method public abstract setSurfaceProvider(Ljava/lang/Long;)Ljava/lang/Long;
.end method

.method public abstract setTargetRotation(Ljava/lang/Long;Ljava/lang/Long;)V
.end method

.method public abstract surfaceProducerHandlesCropAndRotation()Ljava/lang/Boolean;
.end method
