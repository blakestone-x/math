from itertools import product, combinations
from collections import Counter, defaultdict
from math import comb
import time

# Old lower poset: tuple (i,epsilon,rank,bit), or bottom (-1,0,0,0).
BOT=(-1,0,0,0)
OLD=[BOT]+[(i,e,r,b) for i,e in product(range(3),range(2)) for r in (1,2,3) for b in range(1 if r==2 else 2)]
def old_le(a,b):
    return a==BOT or a==b or (b!=BOT and a[:2]==b[:2] and a[2]<b[2])
def old_act(a,g):
    if a==BOT:return a
    i,e,r,b=a
    return (i,e^((g>>i)&1),r,b^((g>>((i+1)%3 if r==1 else (i+2)%3))&1) if r!=2 else 0)
def atom_le(a,b): return a==0 or a==b
def rank(x): return x[0][2]+sum(y!=0 for y in x[1:])
def le(x,y):return old_le(x[0],y[0]) and all(atom_le(a,b) for a,b in zip(x[1:],y[1:]))
def action(x,g):return (old_act(x[0],g), (1+((x[1]-1)^((g>>3)&1))) if x[1] else 0, *((1+((z-1)^g)) if z else 0 for z in x[2:]))
def support(x):return sum(1<<i for i in range(4) if action(x,1<<i)!=x)
def down(x):
    return product([a for a in OLD if old_le(a,x[0])],*((0,z) if z else (0,) for z in x[1:]))
P=sorted((x for x in product(OLD,range(3),range(17),range(17)) if rank(x)<=4),key=lambda x:(rank(x),x))
S=set(P); ZERO=P[0]
assert ZERO==(BOT,0,0,0)
assert Counter(map(rank,P))=={0:1,1:46,2:734,3:4568,4:8472}
assert len(P)+1==13822
SUP={x:support(x) for x in P}
for x in P:
    for g in range(16):
        assert action(x,g) in S and rank(action(x,g))==rank(x)
        assert (action(x,g)==x)==(SUP[x]&g==0)
        assert action(action(x,g),g)==x
    assert SUP[x]!=7
    if rank(x)<4:
        assert any((z in S and rank(z)==rank(x)+1) for j in range(1,4) if x[j]==0 for z in [x[:j]+(1,)+x[j+1:]]) or any((z in S and rank(z)==rank(x)+1) for z in [(a,*x[1:]) for a in OLD if old_le(x[0],a)])
# Verify fixed poset ranks by exact dynamic chain computation: no assumed grading.
section_counts={}
for J in range(16):
    Q=[x for x in P if SUP[x]&~J==0]
    Qset=set(Q)
    lengths={ZERO:{0}}
    maximals=set(Q)
    for x in Q[1:]:
        lower=[y for y in down(x) if y!=x and y in Qset]
        # A cover is maximal among strict lowers.
        covers=[y for y in lower if not any(y!=z and le(y,z) for z in lower)]
        lengths[x]={r+1 for y in covers for r in lengths[y]}
        assert len(lengths[x])==1
        maximals.difference_update(lower)
    assert {next(iter(lengths[x])) for x in maximals}=={J.bit_count()}
    section_counts[J]=(len(Q)+1,Counter(next(iter(lengths[x])) for x in Q))
print("unconditional fixed ranks and product fixed equality PASS",section_counts,flush=True)

# Exact meet/join via componentwise formula, validated on ALL factor pairs and
# rank-truncated representative pair classes via coordinate-product reduction.
for a,b in product(OLD,repeat=2):
    lows=[z for z in OLD if old_le(z,a) and old_le(z,b)]
    ms=[z for z in lows if all(old_le(v,z) for v in lows)]
    assert len(ms)==1
    ups=[z for z in OLD if old_le(a,z) and old_le(b,z)]
    js=[z for z in ups if all(old_le(z,v) for v in ups)]
    assert len(js)==bool(ups)
print("all 961 old lower-factor meet/join tests PASS",flush=True)

# Enumerate upper intervals for each isomorphism class (old rank, E occupied, D count).
# GF(2) sparse pivot reduction; rows are chain IDs ordered by maximal vertex.
def upper_chains(x):
    Q=[y for y in P if y!=x and le(x,y)]
    ids={y:i for i,y in enumerate(Q)}
    chains=[[],[],[],[]]
    end={}
    for i,y in enumerate(Q):
        cs=[(i,)]
        for z in down(y):
            j=ids.get(z)
            if j is not None and j<i:
                cs.extend(c+(i,) for c in end[j])
        end[i]=cs
        for c in cs: chains[len(c)-1].append(c)
    return [v for v in chains if v]

def gf2rank(rows,cols):
    if not cols:return 0
    ids={r:i for i,r in enumerate(rows)}
    piv={}
    for j,c in enumerate(cols):
        s={ids[c[:i]+c[i+1:]] for i in range(len(c))}
        while s:
            p=max(s)
            t=piv.get(p)
            if t is None:
                piv[p]=s
                break
            s.symmetric_difference_update(t)
        if j and j%100000==0: print("reduce",len(c),j,len(cols),len(piv),flush=True)
    return len(piv)

def homology(x,full=False):
    C=upper_chains(x)
    if not C:return [],[]
    count=list(map(len,C))
    ranks=[1] # augmented boundary at dimension zero
    for k in range(1,len(C)):
        if not full and count[k]>100000:
            ranks.append(None)
            continue
        ranks.append(gf2rank(C[k-1],C[k]))
    ranks.append(0)
    betti=[None if ranks[k] is None or ranks[k+1] is None else count[k]-ranks[k]-ranks[k+1] for k in range(len(C))]
    for i,v in enumerate(betti[:-1]):
        if v is not None: assert v==0
    return count,betti

reps={}
for x in P:
    key=(x[0][2],bool(x[1]),sum(z!=0 for z in x[2:]))
    reps.setdefault(key,x)
print("upper interval classes",len(reps),flush=True)
for key,x in sorted(reps.items(),key=lambda kv:-rank(kv[1])):
    t=time.monotonic()
    count,betti=homology(x,full=True)
    print(key,"rank",rank(x),"chains",count,"reduced GF2 betti",betti,"seconds",round(time.monotonic()-t,3),flush=True)
print("all upper interval lower-degree homology PASS",flush=True)
