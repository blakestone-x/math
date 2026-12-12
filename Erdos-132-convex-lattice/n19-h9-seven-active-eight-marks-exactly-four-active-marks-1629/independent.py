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
from pathlib import Path
import sys
here=Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).with_name('receipt.txt')
old=Path(sys.argv[2]) if len(sys.argv)>2 else here.parent.parent/'n19-h9-seven-active-eight-marks-last-diameter-leaf-1627'/'receipt.txt'
for row in old.read_text().splitlines()[:2]:
    ss=row.split();book.remove((ss[1],ss[2]))
Z=[l.split() for l in here.read_text().splitlines()[:4]]
assert book=={(s[1],s[2]) for s in Z}
for mode,g,m,q,*_ in Z:
    G,M=pairs(g),pairs(m)
    X,Y,B,P,F,Q=map(int,q);seen=set(map(int,q))
    assert set((X,Y))==set(range(9))-{x for edge0 in G for x in edge0}
    assert {edge(B,F),edge(P,Q)}<=G and {edge(X,Y),edge(X,B),edge(X,P),edge(Y,F),edge(Y,Q)}<=M
    def pivot(v,i,j):
        assert v not in seen and {i,j}<=seen and {edge(i,v),edge(i,j)}<=M and edge(v,j) not in G|M; seen.add(v)
    def meet(v,i,j):
        assert v not in seen and {i,j}<=seen and {edge(v,i),edge(v,j)}<=G|M;seen.add(v)
    def full(j,k,v,i):
        seq=[j,k,v,i]
        assert any(sum(((seq[(z+1)%4]-seq[z])*sgn)%9 for z in range(4))==9 for sgn in (-1,1))
        assert {edge(j,v),edge(k,i)}<=G and {edge(j,i),edge(k,v)}<=M
        assert not {edge(j,k),edge(v,i)}&(G|M)
    if mode=='0':
        pivot(6,0,3);meet(1,6,7);full(0,1,5,6);seen.add(5)
    elif mode=='1':
        pivot(1,7,3);meet(6,1,2);meet(5,0,1)
    elif mode=='2':
        pivot(0,3,7);full(0,8,4,3);seen.add(4);meet(5,0,1)
    else:
        meet(6,0,2);full(0,1,5,6);seen.update((1,5))
        assert not {edge(a,b) for a in (1,5) for b in (2,3,4,7,8)}&(G|M)
    assert seen==set(range(9))
print('four residual modes exactly covered')
