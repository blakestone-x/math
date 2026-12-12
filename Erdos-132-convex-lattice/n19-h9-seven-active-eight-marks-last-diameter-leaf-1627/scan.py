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
plans="""04051638 0306151726272837 276813 2 036 501
04051627 0306172628373848 832470 2 602 167""".splitlines()
all_rows=[]
for G,A,M in labels(9):
    if len(G)!=4 or sum(set(e)<=A for e in M)!=3:continue
    all_rows.append((show(G),show(M)))
assert len(all_rows)==6
for mode,row in enumerate(plans):
    g,m,data,n,*triples=row.split()
    all_rows.remove((g,m))
    G,M=({edge(int(x),int(y)) for x,y in zip(s[::2],s[1::2])} for s in (g,m))
    X,Y,B,P,F,Q=map(int,data)
    assert {X,Y}==set(range(9))-{i for e in G for i in e}
    assert (B,P,F,Q)==((Y-1)%9,(Y+1)%9,(X-1)%9,(X+1)%9)
    assert {edge(B,F),edge(P,Q)}<=G
    assert {edge(X,Y),edge(X,B),edge(X,P),edge(Y,F),edge(Y,Q)}<=M
    assert not {edge(B,P),edge(F,Q),edge(B,Y),edge(P,Y),edge(X,F),edge(X,Q)}&(G|M)
    seen=set(map(int,data))
    assert len(seen)==6 and int(n)==len(triples)==2
    for step in triples:
        v,i,j=map(int,step)
        assert v not in seen and i in seen and j in seen and i!=j
        assert {edge(v,i),edge(v,j)}<=G|M
        seen.add(v)
    K,O,H=(4,0,5) if mode==0 else (5,0,4)
    assert K not in seen and {edge(O,H),edge(K,O)}<=G
    assert not any(K in e and O not in e for e in G|M)
    if '--input' in sys.argv:print(row)
    else:print(mode,row,'KOH',K,O,H)
if '--input' not in sys.argv:
    for g,m in all_rows:print('retained',g,m)
