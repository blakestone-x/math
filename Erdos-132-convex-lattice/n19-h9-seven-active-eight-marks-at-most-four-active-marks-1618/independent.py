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
E=[(g,m,w) for g,m,n,w in B if n==5 and len(g)==4]
W=Counter()
assert len(E)==234
for G,M,w in E:
    S={u for e in G for u in e}
    V=set(range(9))-S
    assert len(V)==2 and tuple(sorted(V)) not in M
    hits={v:sum(v in e for e in M) for v in V}
    assert sorted(hits.values())==[1,2]
    X=next(v for v in hits if hits[v]==2)
    A=sorted(S)
    for p in moves(7):
        g=word(image(tuple((A.index(u),A.index(v)) for u,v in G),p))
        m=word(image(tuple((A.index(u),A.index(v)) for u,v in M if {u,v}<=S),p))
        if (g,m)==w:break
    local=[A[p.index(i)] for i in range(7)]
    direction=1 if (p[1]-p[0])%7==1 else -1
    z={local.index(next(y for y in e if y!=X)) for e in M if X in e}
    i,=[i for i in z if (i+1)%7 in z]
    assert i!=3
    k=i+4 if i<3 else i-4
    assert 0<((X-local[k])*direction)%9<((local[(k+1)%7]-local[k])*direction)%9
    W[w]+=1
print(sorted(W.items()))
assert W=={('03041526','0205141636'):39,('03041526','0205142536'):39,('03041526','0214162536'):78,('03041526','0205141625'):78}
