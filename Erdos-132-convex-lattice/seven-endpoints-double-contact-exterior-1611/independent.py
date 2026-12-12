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
A={v[3] for v in census(7)}
assert len(A)==5
B=census(9)
c=Counter(v[3] for v in B if v[2]>=6)
r=Counter(v[2] for v in B if v[2]<6)
assert len(B)==1012 and set(c)==A
for j,(x,y) in enumerate(sorted(A,key=lambda z:(len(z[0]),z))):print(j,x,y,c[x,y])
print('removed',sum(c.values()),'residual',sum(r.values()),sorted(r.items()))
