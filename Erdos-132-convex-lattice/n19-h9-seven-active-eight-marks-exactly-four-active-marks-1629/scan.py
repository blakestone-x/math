"""Seven-endpoint masks, then nonagons with seven endpoints/eight marks."""
from itertools import combinations
from collections import Counter
import sys

def show(E):return ''.join(str(i)+str(j) for i,j in sorted(E))
def perm(E,v):
    return tuple(sorted(tuple(sorted((v[i],v[j]))) for i,j in E))

def diagonal(e,f,G,need):
    if set(e)&set(f):return True
    a,b,c,d=sorted(e+f)
    diag={(a,c),(b,d)}
    return e in diag or len(diag&G)>=need

def dihedral(n):
    return [tuple((k+s*i)%n for i in range(n)) for k in range(n) for s in (1,-1)]

def labels(n):
    D=dihedral(n)
    edges=list(combinations(range(n),2))
    def graphs(G,tail):
        A={i for e in G for i in e}
        if len(A)==7 and tuple(sorted(G))==min(perm(G,v) for v in D):
            yield G,A
        for k,e in enumerate(tail):
            after=[f for f in tail[k+1:] if diagonal(e,f,set(),1)]
            yield from graphs(G|{e},after)

    for G,A in graphs(set(),edges):
        cand=[e for e in edges if e not in G and all(diagonal(e,f,G,2) for f in G)]
        auto=[v for v in D if perm(G,v)==tuple(sorted(G))]
        for m in (range(6,len(cand)+1) if n==7 else [8]):
            for U in combinations(cand,m):
                if not all(diagonal(e,f,G,1) for e,f in combinations(U,2)):continue
                if U==min(perm(U,v) for v in auto):yield G,A,set(U)

def active(G,A,M):
    data=[]
    for v in dihedral(7):
        w={i:v[j] for j,i in enumerate(sorted(A))}
        data.append((show(perm(G,w)),show(perm([e for e in M if set(e)<=A],w))))
    return min(data)

def edge(i,j):return tuple(sorted((i,j)))
plans="""
04051627 0306151728373848 832470 0
04051627 0315172628373848 832470 0
04051638 0315172627283748 276813 0
04051627 0306152628373848 832470 1 602
""".strip().splitlines()
left=[]
for G,A,M in labels(9):
    if len(G)==4 and sum(set(e)<=A for e in M)==3:
        left.append((show(G),show(M)))
assert len(left)==6
for old in [('04051638','0306151726272837'),('04051627','0306172628373848')]:
    left.remove(old)
for mode,row in enumerate(plans):
    g,m,data,n,*steps=row.split()
    left.remove((g,m))
    G,M=({edge(int(x),int(y)) for x,y in zip(s[::2],s[1::2])} for s in (g,m))
    X,Y,B,P,F,Q=map(int,data)
    assert {X,Y}==set(range(9))-{i for e in G for i in e}
    assert (B,P,F,Q)==((Y-1)%9,(Y+1)%9,(X-1)%9,(X+1)%9)
    assert {edge(B,F),edge(P,Q)}<=G
    assert {edge(X,Y),edge(X,B),edge(X,P),edge(Y,F),edge(Y,Q)}<=M
    assert not {edge(B,P),edge(F,Q),edge(B,Y),edge(P,Y),edge(X,F),edge(X,Q),
                edge(B,Q),edge(P,F)}&(G|M)
    seen=set(map(int,data))
    assert len(seen)==6 and int(n)==len(steps)==(mode==3)
    def pivot(v,i,j):
        assert v not in seen and {i,j}<=seen
        assert {edge(i,v),edge(i,j)}<=M and edge(v,j) not in G|M
        seen.add(v)
    def meet(v,i,j):
        assert v not in seen and {i,j}<=seen and i!=j
        assert {edge(v,i),edge(v,j)}<=G|M
        seen.add(v)
    def full(j,b,v,i):
        # j,b,v,i in cyclic order, either sense.
        f=lambda r,s:(r-j)*s%9
        assert any(0<f(b,s)<f(v,s)<f(i,s) for s in (1,-1))
        assert {edge(j,v),edge(b,i)}<=G and {edge(j,i),edge(b,v)}<=M
        assert not {edge(j,b),edge(v,i)}&(G|M)
    if mode==0:
        pivot(6,0,3);meet(1,6,7);full(0,1,5,6)
        assert 5 not in seen and {0,1,6}<=seen
        seen.add(5)
    elif mode==1:
        pivot(1,7,3);meet(6,1,2);meet(5,0,1)
    elif mode==2:
        pivot(0,3,7);full(0,8,4,3)
        assert 4 not in seen and {0,8,3}<=seen
        seen.add(4);meet(5,0,1)
    else:
        assert steps==['602']
        meet(6,0,2);full(0,1,5,6)
        assert {0,6}<=seen and not {1,5}&seen
        assert not {edge(a,b) for a in (1,5) for b in (2,3,4,7,8)}&(G|M)
        seen.update((1,5))
    assert seen==set(range(9))
    if '--input' in sys.argv:print(row)
    else:print(mode,row)
assert not left
