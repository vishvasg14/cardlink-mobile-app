.class Lio/flutter/plugins/imagepicker/Messages$PigeonCodec;
.super Lio/flutter/plugin/common/StandardMessageCodec;
.source "Messages.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/flutter/plugins/imagepicker/Messages;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "PigeonCodec"
.end annotation


# static fields
.field public static final INSTANCE:Lio/flutter/plugins/imagepicker/Messages$PigeonCodec;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 786
    new-instance v0, Lio/flutter/plugins/imagepicker/Messages$PigeonCodec;

    invoke-direct {v0}, Lio/flutter/plugins/imagepicker/Messages$PigeonCodec;-><init>()V

    sput-object v0, Lio/flutter/plugins/imagepicker/Messages$PigeonCodec;->INSTANCE:Lio/flutter/plugins/imagepicker/Messages$PigeonCodec;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 788
    invoke-direct {p0}, Lio/flutter/plugin/common/StandardMessageCodec;-><init>()V

    return-void
.end method


# virtual methods
.method protected readValueOfType(BLjava/nio/ByteBuffer;)Ljava/lang/Object;
    .locals 3
    .param p1, "type"    # B
    .param p2, "buffer"    # Ljava/nio/ByteBuffer;

    .line 792
    const/4 v0, 0x0

    packed-switch p1, :pswitch_data_0

    .line 823
    invoke-super {p0, p1, p2}, Lio/flutter/plugin/common/StandardMessageCodec;->readValueOfType(BLjava/nio/ByteBuffer;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 821
    :pswitch_0
    invoke-virtual {p0, p2}, Lio/flutter/plugins/imagepicker/Messages$PigeonCodec;->readValue(Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-static {v0}, Lio/flutter/plugins/imagepicker/Messages$CacheRetrievalResult;->fromList(Ljava/util/ArrayList;)Lio/flutter/plugins/imagepicker/Messages$CacheRetrievalResult;

    move-result-object v0

    return-object v0

    .line 819
    :pswitch_1
    invoke-virtual {p0, p2}, Lio/flutter/plugins/imagepicker/Messages$PigeonCodec;->readValue(Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-static {v0}, Lio/flutter/plugins/imagepicker/Messages$CacheRetrievalError;->fromList(Ljava/util/ArrayList;)Lio/flutter/plugins/imagepicker/Messages$CacheRetrievalError;

    move-result-object v0

    return-object v0

    .line 817
    :pswitch_2
    invoke-virtual {p0, p2}, Lio/flutter/plugins/imagepicker/Messages$PigeonCodec;->readValue(Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-static {v0}, Lio/flutter/plugins/imagepicker/Messages$SourceSpecification;->fromList(Ljava/util/ArrayList;)Lio/flutter/plugins/imagepicker/Messages$SourceSpecification;

    move-result-object v0

    return-object v0

    .line 815
    :pswitch_3
    invoke-virtual {p0, p2}, Lio/flutter/plugins/imagepicker/Messages$PigeonCodec;->readValue(Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-static {v0}, Lio/flutter/plugins/imagepicker/Messages$VideoSelectionOptions;->fromList(Ljava/util/ArrayList;)Lio/flutter/plugins/imagepicker/Messages$VideoSelectionOptions;

    move-result-object v0

    return-object v0

    .line 813
    :pswitch_4
    invoke-virtual {p0, p2}, Lio/flutter/plugins/imagepicker/Messages$PigeonCodec;->readValue(Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-static {v0}, Lio/flutter/plugins/imagepicker/Messages$MediaSelectionOptions;->fromList(Ljava/util/ArrayList;)Lio/flutter/plugins/imagepicker/Messages$MediaSelectionOptions;

    move-result-object v0

    return-object v0

    .line 811
    :pswitch_5
    invoke-virtual {p0, p2}, Lio/flutter/plugins/imagepicker/Messages$PigeonCodec;->readValue(Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-static {v0}, Lio/flutter/plugins/imagepicker/Messages$ImageSelectionOptions;->fromList(Ljava/util/ArrayList;)Lio/flutter/plugins/imagepicker/Messages$ImageSelectionOptions;

    move-result-object v0

    return-object v0

    .line 809
    :pswitch_6
    invoke-virtual {p0, p2}, Lio/flutter/plugins/imagepicker/Messages$PigeonCodec;->readValue(Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-static {v0}, Lio/flutter/plugins/imagepicker/Messages$GeneralOptions;->fromList(Ljava/util/ArrayList;)Lio/flutter/plugins/imagepicker/Messages$GeneralOptions;

    move-result-object v0

    return-object v0

    .line 805
    :pswitch_7
    invoke-virtual {p0, p2}, Lio/flutter/plugins/imagepicker/Messages$PigeonCodec;->readValue(Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    move-result-object v1

    .line 806
    .local v1, "value":Ljava/lang/Object;
    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {}, Lio/flutter/plugins/imagepicker/Messages$CacheRetrievalType;->values()[Lio/flutter/plugins/imagepicker/Messages$CacheRetrievalType;

    move-result-object v0

    move-object v2, v1

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->intValue()I

    move-result v2

    aget-object v0, v0, v2

    :goto_0
    return-object v0

    .line 800
    .end local v1    # "value":Ljava/lang/Object;
    :pswitch_8
    invoke-virtual {p0, p2}, Lio/flutter/plugins/imagepicker/Messages$PigeonCodec;->readValue(Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    move-result-object v1

    .line 801
    .restart local v1    # "value":Ljava/lang/Object;
    if-nez v1, :cond_1

    goto :goto_1

    :cond_1
    invoke-static {}, Lio/flutter/plugins/imagepicker/Messages$SourceType;->values()[Lio/flutter/plugins/imagepicker/Messages$SourceType;

    move-result-object v0

    move-object v2, v1

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->intValue()I

    move-result v2

    aget-object v0, v0, v2

    :goto_1
    return-object v0

    .line 795
    .end local v1    # "value":Ljava/lang/Object;
    :pswitch_9
    invoke-virtual {p0, p2}, Lio/flutter/plugins/imagepicker/Messages$PigeonCodec;->readValue(Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    move-result-object v1

    .line 796
    .restart local v1    # "value":Ljava/lang/Object;
    if-nez v1, :cond_2

    goto :goto_2

    :cond_2
    invoke-static {}, Lio/flutter/plugins/imagepicker/Messages$SourceCamera;->values()[Lio/flutter/plugins/imagepicker/Messages$SourceCamera;

    move-result-object v0

    move-object v2, v1

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->intValue()I

    move-result v2

    aget-object v0, v0, v2

    :goto_2
    return-object v0

    nop

    :pswitch_data_0
    .packed-switch -0x7f
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected writeValue(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V
    .locals 2
    .param p1, "stream"    # Ljava/io/ByteArrayOutputStream;
    .param p2, "value"    # Ljava/lang/Object;

    .line 829
    instance-of v0, p2, Lio/flutter/plugins/imagepicker/Messages$SourceCamera;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 830
    const/16 v0, 0x81

    invoke-virtual {p1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 831
    if-nez p2, :cond_0

    goto :goto_0

    :cond_0
    move-object v0, p2

    check-cast v0, Lio/flutter/plugins/imagepicker/Messages$SourceCamera;

    iget v0, v0, Lio/flutter/plugins/imagepicker/Messages$SourceCamera;->index:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    :goto_0
    invoke-virtual {p0, p1, v1}, Lio/flutter/plugins/imagepicker/Messages$PigeonCodec;->writeValue(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V

    goto/16 :goto_3

    .line 832
    :cond_1
    instance-of v0, p2, Lio/flutter/plugins/imagepicker/Messages$SourceType;

    if-eqz v0, :cond_3

    .line 833
    const/16 v0, 0x82

    invoke-virtual {p1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 834
    if-nez p2, :cond_2

    goto :goto_1

    :cond_2
    move-object v0, p2

    check-cast v0, Lio/flutter/plugins/imagepicker/Messages$SourceType;

    iget v0, v0, Lio/flutter/plugins/imagepicker/Messages$SourceType;->index:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    :goto_1
    invoke-virtual {p0, p1, v1}, Lio/flutter/plugins/imagepicker/Messages$PigeonCodec;->writeValue(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V

    goto/16 :goto_3

    .line 835
    :cond_3
    instance-of v0, p2, Lio/flutter/plugins/imagepicker/Messages$CacheRetrievalType;

    if-eqz v0, :cond_5

    .line 836
    const/16 v0, 0x83

    invoke-virtual {p1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 837
    if-nez p2, :cond_4

    goto :goto_2

    :cond_4
    move-object v0, p2

    check-cast v0, Lio/flutter/plugins/imagepicker/Messages$CacheRetrievalType;

    iget v0, v0, Lio/flutter/plugins/imagepicker/Messages$CacheRetrievalType;->index:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    :goto_2
    invoke-virtual {p0, p1, v1}, Lio/flutter/plugins/imagepicker/Messages$PigeonCodec;->writeValue(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V

    goto/16 :goto_3

    .line 838
    :cond_5
    instance-of v0, p2, Lio/flutter/plugins/imagepicker/Messages$GeneralOptions;

    if-eqz v0, :cond_6

    .line 839
    const/16 v0, 0x84

    invoke-virtual {p1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 840
    move-object v0, p2

    check-cast v0, Lio/flutter/plugins/imagepicker/Messages$GeneralOptions;

    invoke-virtual {v0}, Lio/flutter/plugins/imagepicker/Messages$GeneralOptions;->toList()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lio/flutter/plugins/imagepicker/Messages$PigeonCodec;->writeValue(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V

    goto/16 :goto_3

    .line 841
    :cond_6
    instance-of v0, p2, Lio/flutter/plugins/imagepicker/Messages$ImageSelectionOptions;

    if-eqz v0, :cond_7

    .line 842
    const/16 v0, 0x85

    invoke-virtual {p1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 843
    move-object v0, p2

    check-cast v0, Lio/flutter/plugins/imagepicker/Messages$ImageSelectionOptions;

    invoke-virtual {v0}, Lio/flutter/plugins/imagepicker/Messages$ImageSelectionOptions;->toList()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lio/flutter/plugins/imagepicker/Messages$PigeonCodec;->writeValue(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V

    goto :goto_3

    .line 844
    :cond_7
    instance-of v0, p2, Lio/flutter/plugins/imagepicker/Messages$MediaSelectionOptions;

    if-eqz v0, :cond_8

    .line 845
    const/16 v0, 0x86

    invoke-virtual {p1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 846
    move-object v0, p2

    check-cast v0, Lio/flutter/plugins/imagepicker/Messages$MediaSelectionOptions;

    invoke-virtual {v0}, Lio/flutter/plugins/imagepicker/Messages$MediaSelectionOptions;->toList()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lio/flutter/plugins/imagepicker/Messages$PigeonCodec;->writeValue(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V

    goto :goto_3

    .line 847
    :cond_8
    instance-of v0, p2, Lio/flutter/plugins/imagepicker/Messages$VideoSelectionOptions;

    if-eqz v0, :cond_9

    .line 848
    const/16 v0, 0x87

    invoke-virtual {p1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 849
    move-object v0, p2

    check-cast v0, Lio/flutter/plugins/imagepicker/Messages$VideoSelectionOptions;

    invoke-virtual {v0}, Lio/flutter/plugins/imagepicker/Messages$VideoSelectionOptions;->toList()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lio/flutter/plugins/imagepicker/Messages$PigeonCodec;->writeValue(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V

    goto :goto_3

    .line 850
    :cond_9
    instance-of v0, p2, Lio/flutter/plugins/imagepicker/Messages$SourceSpecification;

    if-eqz v0, :cond_a

    .line 851
    const/16 v0, 0x88

    invoke-virtual {p1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 852
    move-object v0, p2

    check-cast v0, Lio/flutter/plugins/imagepicker/Messages$SourceSpecification;

    invoke-virtual {v0}, Lio/flutter/plugins/imagepicker/Messages$SourceSpecification;->toList()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lio/flutter/plugins/imagepicker/Messages$PigeonCodec;->writeValue(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V

    goto :goto_3

    .line 853
    :cond_a
    instance-of v0, p2, Lio/flutter/plugins/imagepicker/Messages$CacheRetrievalError;

    if-eqz v0, :cond_b

    .line 854
    const/16 v0, 0x89

    invoke-virtual {p1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 855
    move-object v0, p2

    check-cast v0, Lio/flutter/plugins/imagepicker/Messages$CacheRetrievalError;

    invoke-virtual {v0}, Lio/flutter/plugins/imagepicker/Messages$CacheRetrievalError;->toList()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lio/flutter/plugins/imagepicker/Messages$PigeonCodec;->writeValue(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V

    goto :goto_3

    .line 856
    :cond_b
    instance-of v0, p2, Lio/flutter/plugins/imagepicker/Messages$CacheRetrievalResult;

    if-eqz v0, :cond_c

    .line 857
    const/16 v0, 0x8a

    invoke-virtual {p1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 858
    move-object v0, p2

    check-cast v0, Lio/flutter/plugins/imagepicker/Messages$CacheRetrievalResult;

    invoke-virtual {v0}, Lio/flutter/plugins/imagepicker/Messages$CacheRetrievalResult;->toList()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lio/flutter/plugins/imagepicker/Messages$PigeonCodec;->writeValue(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V

    goto :goto_3

    .line 860
    :cond_c
    invoke-super {p0, p1, p2}, Lio/flutter/plugin/common/StandardMessageCodec;->writeValue(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V

    .line 862
    :goto_3
    return-void
.end method
