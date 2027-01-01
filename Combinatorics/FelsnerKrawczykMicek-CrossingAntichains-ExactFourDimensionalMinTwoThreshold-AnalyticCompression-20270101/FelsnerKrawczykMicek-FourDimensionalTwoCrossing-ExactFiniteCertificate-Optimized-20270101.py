"""Exact certificate for f(2,4)=8. Python 3 + NumPy; integer arithmetic only."""
import itertools
import collections
import numpy as np

w=4
n=9
P=[p for p in itertools.product(range(-8,4),repeat=w)
   if sum(p)<=0 and max(p)>0 and min(p)<0
   and min(max(p),-min(p))<=1]
pts=np.array(P,dtype=np.int8)
N=len(P)
assert N==3424
S=[sum((p[i]&1)<<i for i in range(w)) for p in P]
A=[]
for p in pts:
    d=pts-p
    mx=d.max(axis=1); mn=d.min(axis=1)
    ok=(mx>0)&(mn<0)&((mx<=1)|(mn>=-1))&(mx<=8)&(mn>=-8)
    A.append(int.from_bytes(np.packbits(ok,bitorder='little').tobytes(),'little'))
D=[0]*16
for i,s in enumerate(S):
    D[s]|=1<<i
assert [d.bit_count() for d in D]==[
    0,124,124,226,124,226,226,301,124,226,226,301,226,301,301,368]
levels=[{k:0 for k in range(-8,4)} for i in range(w)]
for ii,p in enumerate(P):
    for i in range(w):
        levels[i][p[i]]|=1<<ii
perms=list(itertools.permutations(range(4)))
trans=[[sum((s>>i&1)<<pi[i] for i in range(4))
        for s in range(16)] for pi in perms]
reps=[s for s in itertools.combinations(range(1,16),8)
      if s==min(tuple(sorted(p[x] for x in s)) for p in trans)]
assert len(reps)==365
print('built',N,len(reps),flush=True)

nodes=0
def arc(dom,changed):
    todo=collections.deque(changed); on=set(changed)
    while True:
        while todo:
            j=todo.popleft(); on.remove(j); Dj=dom[j]
            for i in range(len(dom)):
                if i==j: continue
                old=dom[i]
                if Dj&(Dj-1)==0:
                    new=old&A[Dj.bit_length()-1]
                else:
                    q=old; new=old
                    while q:
                        b=q&-q; q^=b; u=b.bit_length()-1
                        if not A[u]&Dj:
                            new^=b
                if not new:
                    return False
                if new!=old:
                    dom[i]=new
                    if i not in on:
                        todo.append(i); on.add(i)
        U=0
        for d in dom:
            U|=d
        # Compression: every intermediate integer between 0 and a selected
        # coordinate value must occur in at least one selected vector.
        mask=U
        for i in range(w):
            lo=0; hi=0
            while lo>-8 and U&levels[i][lo-1]: lo-=1
            while hi<3 and U&levels[i][hi+1]: hi+=1
            m=0
            for x in range(lo,hi+1): m|=levels[i][x]
            mask&=m
        for i,d in enumerate(dom):
            new=d&mask
            if not new: return False
            if new!=d:
                dom[i]=new; todo.append(i); on.add(i)
        if not todo: return True

def rec(dom,changed):
    global nodes
    nodes+=1
    if not arc(dom,changed): return None
    ii=min((i for i,d in enumerate(dom) if d.bit_count()>1),
           key=lambda i:dom[i].bit_count(),default=None)
    if ii is None:
        # Singleton pair domains that have passed arc consistency.
        return [d.bit_length()-1 for d in dom]
    q=dom[ii]
    while q:
        b=q&-q; q^=b
        p=dom[:]; p[ii]=b
        # Forward-filter by the chosen actual vector.
        changed=[ii]; a=A[b.bit_length()-1]
        for i,d in enumerate(p):
            if i==ii: continue
            m=d&a
            if not m: break
            if m!=d:
                p[i]=m; changed.append(i)
        else:
            res=rec(p,changed)
            if res is not None: return res
    return None

for a,sigs in enumerate(reps,1):
    # Any compressed coordinate interval from 0 to +t or -t requires
    # ceil(t/2) odd distinct levels and floor(t/2)+1 even distinct levels.
    m=(1<<N)-1
    for i in range(w):
        odd=sum(s>>i&1 for s in sigs)
        even=9-odd
        r=max(t for t in range(9)
              if (t+1)//2<=odd and t//2+1<=even)
        mm=0
        for x in range(-r,min(r,3)+1):
            mm|=levels[i][x]
        m&=mm
    dom=[D[s]&m for s in sigs]
    if all(dom):
        res=rec(dom,range(8))
        assert res is None,(sigs,pts[res])
    if a%10==0: print('checked',a,'nodes',nodes,flush=True)
print('UNSAT',len(reps),'nodes',nodes)
