from itertools import combinations
from collections import Counter
def cross(e,f,N):
    i,j=e;k,l=f
    if len({i,j,k,l})<4:return True
    return (((k-i)%N<(j-i)%N)!=((l-i)%N<(j-i)%N))
def possible(e,f,D,N,m):
    if cross(e,f,N):return True
    a,b,c,d=sorted(e+f)
    return int((a,c) in D)+int((b,d) in D)>=m
def moves(N):return [tuple((k+s*i)%N for i in range(N)) for k in range(N) for s in (1,-1)]
def image(E,P):return tuple(sorted(tuple(sorted((P[i],P[j]))) for i,j in E))
def word(E):return ''.join(str(i)+str(j) for i,j in E)
def dfs(opts,valid,chosen=(),maxlen=99):
    yield chosen
    if len(chosen)==maxlen:return
    for i,e in enumerate(opts):
        yield from dfs([f for f in opts[i+1:] if valid(e,f)],valid,chosen+(e,),maxlen)
def census(N):
    own=moves(N); out=set()
    for g in dfs(list(combinations(range(N),2)),lambda e,f:cross(e,f,N)):
        d=set(g)
        a=tuple(sorted({v for e in g for v in e}))
        if len(a)!=7:continue
        gs=[image(g,p) for p in own]
        if g!=min(gs):continue
        opt=[e for e in combinations(range(N),2) if e not in d and all(possible(e,f,d,N,2) for f in g)]
        autos=[p for p,G in zip(own,gs) if G==g]
        for m in dfs(opt,lambda e,f:possible(e,f,d,N,1),maxlen=8 if N==9 else 21):
            if not (len(m)==8 if N==9 else len(m)>=6):continue
            keep=tuple(e for e in m if set(e)<=set(a))
            sm=tuple((a.index(i),a.index(j)) for i,j in keep)
            sg=tuple((a.index(i),a.index(j)) for i,j in g)
            active=min((image(sg,q),image(sm,q)) for q in moves(7))
            out.add((g,min(image(m,p) for p in autos),len(sm),tuple(map(word,active))))
    return out
B=census(9)
E=[(g,m,w) for g,m,n,w in B if n==3]
counts=Counter()
for G,M,_ in E:
    A={u for e in G for u in e}
    V=set(range(9))-A
    X,Y=sorted(V)
    deg=lambda v:sum(v in e for e in M)
    assert len(V)==2 and (X,Y) in M and deg(X)==deg(Y)==3
    B0,P=(Y-1)%9,(Y+1)%9
    F,Q=(X-1)%9,(X+1)%9
    q=[B0,Y,P,F,X,Q]
    assert len(set(q))==6 and set((B0,P,F,Q)) <= A
    edge=lambda a,b:tuple(sorted((a,b)))
    assert sum((q[(i+1)%6]-q[i])%9 for i in range(6))==9
    assert {edge(X,Y),edge(X,B0),edge(X,P),edge(Y,F),edge(Y,Q)}<=set(M)
    assert {edge(B0,F),edge(P,Q)}<=set(G)
    assert not ({edge(Y,B0),edge(Y,P),edge(X,F),edge(X,Q),edge(B0,Q),edge(P,F)}&(set(G)|set(M)))
    counts[len(G)]+=1
assert counts=={4:6,5:8,6:4}
print(sorted(counts.items()),"all 18 satisfy the six-site marked-pair incidences")
