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
out=Counter()
targets=set()
for g,m,n,_ in B:
    if n!=4:continue
    A={x for e in g for x in e};V=tuple(sorted(set(range(9))-A))
    if V not in m:
        out['unmarked',len(g)]+=1
        continue
    x,y=sorted(V,key=lambda v:-sum(v in e for e in m))
    assert [sum(v in e for e in m) for v in (x,y)]==[3,2]
    out['marked',len(g)]+=1
    if len(g)>4:
        g0,m0=word(g),word(m);targets.add((g0,m0))
from pathlib import Path
import sys
path=Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).with_name('receipt.txt')
lines=path.read_text().splitlines()[:12]
def E(a,b):return tuple(sorted((a,b)))
def decode(s):return {tuple(map(int,s[i:i+2])) for i in range(0,len(s),2)}
for line in lines:
    row=line.split()
    if row[0]=='retain':continue
    g,m=row[-3:-1]
    X,Y,B,P,Z=map(int,row[-1]);G,M=decode(g),decode(m)
    assert (g,m) in targets
    targets.remove((g,m))
    assert {E(X,Y),E(X,B),E(X,P),E(Y,Z)}<=M
assert not targets
assert sum(v for (q,k),v in out.items() if q=='unmarked')==260
assert sum(v for (q,k),v in out.items() if q=='marked' and k==4)==6
assert sum(v for (q,k),v in out.items() if q=='marked' and k>4)==6
print(sorted(out.items()))
