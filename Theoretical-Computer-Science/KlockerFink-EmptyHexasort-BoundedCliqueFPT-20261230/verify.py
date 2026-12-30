"""Exact arithmetic and placement strategy diagnostics, not a proof."""
from math import lcm, ceil
from random import Random
from itertools import product

rng=Random(72163)
def place(a, adj, x, c, h, t):
    assert a[x] is None
    total=h
    for y in adj[x]:
        if a[y] is not None and a[y][0]==c:
            total+=a[y][1];a[y]=None
    a[x]=None if total>=t else (c,total)

def star(seq,t,q):
    # One center, 2t reserved leaves per color.
    adj=[set(range(1,2*t*q+1))]+[{0} for _ in range(2*t*q)]
    a=[None]*len(adj); plans={}
    for c in range(q):
        ids=[i for i,(cc,h) in enumerate(seq) if cc==c]
        if not ids:continue
        leaves=list(range(1+2*t*c,1+2*t*(c+1)))
        if seq[ids[-1]][1]==t:
            hsum=0; j=0
            for i in ids:
                h=seq[i][1]
                if hsum+h>=t:plans[i]=0;hsum=0;j=0
                else:plans[i]=leaves[j];j+=1;hsum+=h
        else:
            low=[i for i in ids if seq[i][1]<t]; batches=[]; cur=[]; hsum=0
            for i in low:
                cur.append(i);hsum+=seq[i][1]
                if hsum>=t:batches.append(cur);cur=[];hsum=0
            if not batches:return False
            batches[-1]+=cur
            for block in batches:
                for j,i in enumerate(block[:-1]):plans[i]=leaves[j]
                plans[block[-1]]=0
            for i in ids:
                if seq[i][1]==t:plans[i]=leaves[-1]
    for i,(c,h) in enumerate(seq):
        place(a,adj,plans[i],c,h,t)
        assert a[0] is None
    assert all(x is None for x in a)
    return True

def feasible_mass(seq,t,q):
    for c in range(q):
        hs=[h for cc,h in seq if cc==c]
        if hs and hs[-1]<t and sum(h for h in hs if h<t)<t:return False
    return True

stars=0; sy=0
for t in range(2,6):
    for l in range(1,6):
        for hs in product(range(1,t+1),repeat=l):
            seq=[(0,h) for h in hs]
            got=star(seq,t,1)
            assert got==feasible_mass(seq,t,1)
            stars+=1;sy+=got
    for _ in range(300):
        q=rng.randrange(1,5)
        seq=[(rng.randrange(q),rng.randrange(1,t+1)) for _ in range(rng.randrange(1,40))]
        got=star(seq,t,q)
        assert got==feasible_mass(seq,t,q)
        stars+=1;sy+=got

# For each threshold, ordered position stream is mixed by random
# interleaving of copies. Within each copy, positions arrive in order.
batches=0; items=0
for t in range(2,9):
    Q=lcm(*[ceil(t/h) for h in range(1,t)])
    for _ in range(80):
        hs=[rng.randrange(1,t+1) for _ in range(rng.randrange(1,9))]
        count=Q*rng.randrange(1,4)
        prog=[0]*count; available=list(range(count))
        n=len(hs); a=[None]*(2*n);adj=[{i^1} for i in range(2*n)]
        while available:
            k=rng.randrange(len(available));i=available[k]; j=prog[i]
            x=2*j if a[2*j] is None else 2*j+1
            place(a,adj,x,0,hs[j],t)
            prog[i]+=1;items+=1
            if prog[i]==n:
                available[k]=available[-1];available.pop()
        assert all(x is None for x in a)
        batches+=1
print('induced-star exact prescription checks:',stars,'positive:',sy)
print('interleaved repeated-template position batch checks:',batches,'items:',items)
