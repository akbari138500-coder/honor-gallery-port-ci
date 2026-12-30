.class public final Lcom/hihonor/port/SeqCompat;
.super Ljava/lang/Object;
# Java 21 List.getFirst()/... (API 35+) for API 31-34; calls are rewritten to these by seqfix.py

.method public static getFirst(Ljava/util/List;)Ljava/lang/Object;
.locals 1
invoke-interface {p0}, Ljava/util/List;->isEmpty()Z
move-result v0
if-nez v0, :empty
const/4 v0, 0x0
invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;
move-result-object v0
return-object v0
:empty
new-instance v0, Ljava/util/NoSuchElementException;
invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V
throw v0
.end method

.method public static getLast(Ljava/util/List;)Ljava/lang/Object;
.locals 1
invoke-interface {p0}, Ljava/util/List;->isEmpty()Z
move-result v0
if-nez v0, :empty
invoke-interface {p0}, Ljava/util/List;->size()I
move-result v0
add-int/lit8 v0, v0, -0x1
invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;
move-result-object v0
return-object v0
:empty
new-instance v0, Ljava/util/NoSuchElementException;
invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V
throw v0
.end method

.method public static removeFirst(Ljava/util/List;)Ljava/lang/Object;
.locals 1
invoke-interface {p0}, Ljava/util/List;->isEmpty()Z
move-result v0
if-nez v0, :empty
const/4 v0, 0x0
invoke-interface {p0, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;
move-result-object v0
return-object v0
:empty
new-instance v0, Ljava/util/NoSuchElementException;
invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V
throw v0
.end method

.method public static removeLast(Ljava/util/List;)Ljava/lang/Object;
.locals 1
invoke-interface {p0}, Ljava/util/List;->isEmpty()Z
move-result v0
if-nez v0, :empty
invoke-interface {p0}, Ljava/util/List;->size()I
move-result v0
add-int/lit8 v0, v0, -0x1
invoke-interface {p0, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;
move-result-object v0
return-object v0
:empty
new-instance v0, Ljava/util/NoSuchElementException;
invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V
throw v0
.end method

.method public static addFirst(Ljava/util/List;Ljava/lang/Object;)V
.locals 1
const/4 v0, 0x0
invoke-interface {p0, v0, p1}, Ljava/util/List;->add(ILjava/lang/Object;)V
return-void
.end method

.method public static addLast(Ljava/util/List;Ljava/lang/Object;)V
.locals 0
invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
return-void
.end method
