#!/usr/bin/env python3
"""Refill diagnostic: explicit order and abstract 7z selection-cost primitive."""
from collections import Counter
from fractions import Fraction
from itertools import product
import random

def refill(stack,d,cached):
    stack=[list(S) for S in stack]
    anchor=lambda: min((v for S in stack for v in S),default=float("inf"))
    Z=[]
    while stack and not Z: Z=stack.pop(0)
    if not Z: raise ValueError("nonempty input required")
    first=len(Z); z0=first; K=(2*z0+d-1)//d; cache=sorted(Z)[:K]
    buildcost=7*first if cached else 0
    othercost=0; growth=0; cases=[]; taken=0
    while True:
        z=len(Z); k=(z+d-1)//d
        if cached:
            assert z0<=z<2*z0 and k<=K<=len(Z)
            assert sorted(cache)==sorted(Z)[:K]
            othercost+=7*K
            v=sorted(cache)[k-1]
            assert v==sorted(Z)[k-1]
        else: v=sorted(Z)[k-1]
        U=[]; W=None; b=None
        while anchor()<v:
            b=anchor(); S=stack.pop(0); taken+=1
            if d*(len(U)+len(S))<z: U+=S
            else: W=S; break
        if W is None:
            F=[x for x in Z+U if x<=v]; W0=[x for x in Z+U if x>v]
            cases.append(("A",z,len(F),v))
            othercost+=2*z+2*z+2
            break
        assert b<v
        G=[x for x in (cache if cached else Z)+U if x<b]
        assert sorted(G)==sorted(x for x in Z+U if x<b)
        if cached: othercost+=len(cache)+len(U)
        if 2*d*len(G)>=z:
            F=G; W0=[x for x in Z+U if x>=b]+W
            cases.append(("B",z,len(F),b))
            othercost+=1
            break
        Y=U+W; delta=len(Y); assert d*delta>=z and d*len(U)<z
        growth+=delta; cases.append(("C",z,delta,b))
        othercost+=1
        Z+=Y
        if cached:
            if len(Z)>=2*z0:
                z0=len(Z); K=(2*z0+d-1)//d
                cache=sorted(Z)[:K]; buildcost+=7*z0
            else:
                othercost+=7*(len(cache)+len(Y))
                cache=sorted(cache+Y)[:K]
    assert growth==z-first and 2*d*len(F)>=z
    if cached: assert buildcost<=14*z and buildcost+othercost<=90*z
    return tuple(sorted(F)),tuple(sorted(W0)),tuple(tuple(sorted(S)) for S in stack),tuple(cases),taken

def run():
    total=stages=0; C=Counter(); rng=random.Random(20270101)
    for n in range(1,7):
        for choices in product(range(3),repeat=n):
            stack=[[i for i,j in enumerate(choices) if j==k] for k in range(3)]
            for d in (6,9,17,32):
                base=refill(stack,d,False); new=refill(stack,d,True); assert base==new
                total+=1; stages+=len(new[3]); C.update(a[0] for a in new[3])
    for trial in range(3000):
        n=rng.randrange(1,500); w=rng.randrange(1,50)
        stack=[[] for _ in range(w)]
        for i in range(n): stack[rng.randrange(w)].append(i)
        for d in (6,9,17,32,64):
            base=refill(stack,d,False); new=refill(stack,d,True); assert base==new
            total+=1; stages+=len(new[3]); C.update(a[0] for a in new[3])
    print(f"PASS {total} refill tests, {stages} stages; {dict(C)}; exact front/stack/anchors via sorted order and certified abstract selection accounting")
if __name__=="__main__": run()
