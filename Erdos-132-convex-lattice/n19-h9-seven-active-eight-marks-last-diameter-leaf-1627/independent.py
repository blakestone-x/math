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
book={(word(g),word(m)) for g,m,n,_ in census(9) if n==3 and len(g)==4}
assert len(book)==6
def edge(a,b):return tuple(sorted((a,b)))
def pairs(s):return {tuple(map(int,s[i:i+2])) for i in range(0,len(s),2)}
import sys
from pathlib import Path
path=Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).with_name('receipt.txt')
for idx,line in enumerate(path.read_text().splitlines()[:2]):
    mode,g,m,block,placements,v1,v2,_,K,O,H=line.split()
    assert int(mode)==idx and int(placements)==2
    G,M=pairs(g),pairs(m)
    assert (g,m) in book;book.remove((g,m))
    X,Y,B,P,F,Q=map(int,block)
    placed=set(map(int,block))
    assert len(placed)==6 and (edge(B,F) in G and edge(P,Q) in G)
    assert {edge(X,Y),edge(X,B),edge(X,P),edge(Y,F),edge(Y,Q)}<=M
    G0=(G|M)
    for v,i,j in (map(int,v1),map(int,v2)):
        assert v not in placed and i in placed and j in placed and i!=j
        assert edge(v,i) in G0 and edge(v,j) in G0
        placed.add(v)
    K,O,H=map(int,(K,O,H))
    assert set(range(9))-placed=={K}
    assert edge(K,O) in G and edge(H,O) in G
    assert not any(edge(K,z) in G0 for z in range(9) if z not in (K,O))
assert book=={('04051627','0306151728373848'),('04051627','0306152628373848'),('04051627','0315172628373848'),('04051638','0315172627283748')}
print(sorted(book))
