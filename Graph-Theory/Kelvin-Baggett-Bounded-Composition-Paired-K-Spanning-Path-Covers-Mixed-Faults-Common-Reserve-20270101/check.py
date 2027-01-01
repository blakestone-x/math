from itertools import product, combinations
from collections import defaultdict

def vertices(cap,s):
    out=[]
    def rec(i,left,prefix):
        if i==len(cap):
            if left==0:out.append(tuple(prefix))
            return
        for a in range(min(cap[i],left)+1):
            rec(i+1,left-a,prefix+[a])
    rec(0,s,[])
    return out

def adjacent(x,y):
    return sum(abs(a-b) for a,b in zip(x,y))==2

def add(x,j,val):
    y=list(x);y[j]+=val;return tuple(y)

def hp(V,x,y):
    """Exact finite witness search only; the proof invokes Baggett instead."""
    if len(V)==1:
        assert x==y==V[0];return [x]
    assert x!=y and x in V and y in V
    adj={v:{w for w in V if adjacent(v,w)} for v in V}
    remaining=set(V)-{x,y}
    path=[x]
    def go(v):
        if not remaining:return y in adj[v]
        choices=sorted(adj[v]&remaining,key=lambda w:(len(adj[w]&remaining),w))
        for w in choices:
            remaining.remove(w);path.append(w)
            if go(w):return True
            path.pop();remaining.add(w)
        return False
    assert go(x)
    return path+[y]

def build(cap,s,base_n,pairs,FV,FE):
    d=len(cap);r=d-base_n;k=len(pairs)
    assert r==3*(k-1)+len(FV)+len(FE)
    V=vertices(cap,s);B=[v for v in V if not any(v[base_n:])]
    X={v for p in pairs for v in p};assert len(X)==2*k and not X&FV
    assert (X|FV|{v for e in FE for v in e})<=set(B)
    assert all(len(e)==2 and adjacent(*tuple(e)) for e in FE)
    C=[[v for v in V if v[j]>0 and not any(v[base_n:j])] for j in range(base_n,d)]
    assert len(B)+sum(map(len,C))==len(V)
    assert set.union(set(B),*map(set,C))==set(V)
    main=hp(B,*pairs[0]);other=X-set(pairs[0]);rm=other|FV
    keep=[i for i,v in enumerate(main) if v not in rm]
    gap=[(main[a],main[b]) for a,b in zip(keep,keep[1:]) if b>a+1 or frozenset((main[a],main[b])) in FE]
    slots=gap+list(pairs[1:])
    if not slots and r:
        slots=[(main[0],main[1])];gap=slots[:]
    assert len(slots)<=r or (r==0 and not slots)
    S=[[] for _ in slots]
    for i in range(r):S[min(i,len(slots)-1)].append(i)
    Z=[v+(0,)*r for v in vertices(cap[:base_n],s-1)]
    def red(x):return [add(x,j,-1) for j in range(base_n) if x[j]]
    def chain(x,y,inds):
        assert inds
        if s==1:return [x]+[C[i][0] for i in inds]+[y]
        L=len(inds)
        if L==1:
            u,v=next((u,v) for u in red(x) for v in red(y) if u!=v)
            z=[u,v]
        else:
            z=[red(x)[0]];last=red(y)[0]
            for t in range(1,L):
                z.append(next(w for w in Z if w!=z[-1] and (t<L-1 or w!=last)))
            z.append(last)
        path=[x]
        for t,i in enumerate(inds):
            a=add(z[t],base_n+i,1);b=add(z[t+1],base_n+i,1)
            path.extend(hp(C[i],a,b))
        return path+[y]
    repaired={p:chain(*p,S[i]) for i,p in enumerate(gap)}
    paths=[[main[keep[0]]]]
    for a,b in zip(keep,keep[1:]):
        xy=(main[a],main[b])
        paths[0].extend(repaired[xy][1:] if xy in repaired else [xy[1]])
    for i,p in enumerate(pairs[1:]):paths.append(chain(*p,S[len(gap)+i]))
    used=[]
    for P,p in zip(paths,pairs):
        assert (P[0],P[-1])==p
        assert all(adjacent(u,v) and frozenset((u,v)) not in FE for u,v in zip(P,P[1:]))
        used.extend(P)
    assert len(used)==len(set(used)) and set(used)==set(V)-FV
    complement=lambda v:tuple(a-x for a,x in zip(cap,v))
    vbar={complement(v) for v in V}; fbar={complement(v) for v in FV}
    ebar={frozenset(complement(v) for v in e) for e in FE}
    pbar=[list(map(complement,P)) for P in paths]
    assert set(v for P in pbar for v in P)==vbar-fbar
    assert all(adjacent(u,v) and frozenset((u,v)) not in ebar for P in pbar for u,v in zip(P,P[1:]))
    assert all((P[0],P[-1])==tuple(map(complement,p)) for P,p in zip(pbar,pairs))
    return len(V),len(B),len(gap),max(map(len,S),default=0),sum(len(P)-1 for P in paths)

def example(base,s,k,f_v,f_e,tags):
    cap=base+tags;base_n=len(base);r=len(tags)
    B=[v+(0,)*r for v in vertices(base,s)]
    pairs=[(B[2*i],B[2*i+1]) for i in range(k)]
    FV=set(B[2*k:2*k+f_v])
    FE=set(frozenset(e) for e in list((x,y) for x,y in combinations(B,2) if adjacent(x,y))[:f_e])
    assert f_e==len(FE)
    return build(cap,s,base_n,pairs,FV,FE)

cases=[
([1]*4,1,2,0,0,[1,2,1]),
([1]*4,2,2,0,0,[1,1,1]),
([1]*4,2,3,0,0,[1]*6),
([1]*5,2,2,1,1,[1,2,1,1,2]),
([1,2,2,1],3,2,0,0,[1,1,1]),
([2,2,1,1],3,2,1,0,[1,1,2,1]),
([1]*4,2,1,1,1,[1,2]),
([1]*4,2,1,0,1,[1]),
([1]*4,2,1,0,0,[])
]
# Force a forbidden edge actually on the deterministic base HP (not merely
# a forbidden non-path edge). Both endpoints are in the base.
base=[1]*4;tags=[1];cap=base+tags;s=2
B=[v+(0,)*len(tags) for v in vertices(base,s)]
P=hp(B,B[0],B[1])
forced=build(cap,s,len(base),[(B[0],B[1])],set(),{frozenset((P[2],P[3]))})
print('forced path edge',*forced)
total,edges=forced[0],forced[-1]
for i,c in enumerate(cases):
    n,b,g,L,e=example(*c);total+=n;edges+=e
    print(i+1,n,b,g,L,e)
print('PASS',len(cases)+1,'empty cases and their full complements',total,'vertices per orientation',edges,'path edges per orientation')
