.class public abstract interface Lcom/obric/capabilitykit/common/intent/IntentFunction;
.super Ljava/lang/Object;

.method public abstract isTaskOnGoing(Lcom/obric/capabilitykit/common/DispatchContext;)Ljava/lang/Boolean;
.end method

.method public abstract isBlock()Z
.end method

.method public abstract doAction(Landroid/os/Parcelable;Lcom/obric/capabilitykit/common/DispatchContext;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end method

.method public abstract cancelTask(Ljava/lang/String;)Z
.end method

.method public abstract getName()Ljava/lang/String;
.end method

