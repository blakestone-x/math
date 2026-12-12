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
030405151638 0614172627283748 276813 3 418 034 501
0304051638 0615172627283748 276813 3 036 501 408
030405272838 0206151617263748 165702 3 307 823 408
0304052738 0615161726283748 165702 3 307 823 408
0304151638 0514172627283748 276813 3 418 034 501
040515162627 0306141728373848 832470 3 147 612 501
040515162627 0306142528373848 832470 3 602 502 156
0405151627 0306141728373848 832470 3 147 501 601
0405151627 0306142628373848 832470 3 602 146 501
0405151627 0306172628373848 832470 3 602 167 501
0405151627 0314172628373848 832470 3 147 501 612
0405152627 0314162528373848 832470 3 502 145 612
""".strip().splitlines()
hits=[]
others=[]
for G,A,M in labels(9):
    if sum(set(e)<=A for e in M)!=3:continue
    T=sorted(set(range(9))-A)
    X,Y=T
    if len(G)>4:
        X,Y=map(int,plans[len(hits)].split()[2][:2])
        assert sorted([X,Y])==T
    B,P,F,Q=[(i+j)%9 for i in (Y,X) for j in (-1,1)]
    assert len({X,Y,B,P,F,Q})==6
    assert {edge(B,F),edge(P,Q)}<=G
    core={edge(X,Y),edge(X,B),edge(X,P),edge(Y,F),edge(Y,Q)}
    assert core<=M
    assert not {edge(B,P),edge(F,Q)}&G
    assert not {edge(B,Y),edge(P,Y),
                edge(X,F),edge(X,Q),edge(B,Q),edge(P,F)}&(G|M)
    if len(G)==4:
        others.append((show(G),show(M)))
        continue
    g,m,order,n,*triples=plans[len(hits)].split()
    assert (g,m)==(show(G),show(M))
    assert list(map(int,order))==[X,Y,B,P,F,Q]
    assert len(triples)==int(n)==3
    seen=set(map(int,order))
    for step in triples:
        v,i,j=map(int,step)
        assert v not in seen and i in seen and j in seen and i!=j
        assert {edge(v,i),edge(v,j)}<=G|M
        seen.add(v)
    assert len(seen)==9
    hits.append((g,m))
assert len(hits)==len(plans)==12 and len(others)==6
if '--input' in sys.argv:
    print(*plans,sep='\n')
else:
    for i,line in enumerate(plans):print(i,line)
    for g,m in others:print('retained',g,m)
