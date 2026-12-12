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
rows="""
040515162627 0306141725283738 38702
040515162627 0306141725373848 38704
0405151627 0306141726283738 38702
0405151627 0306141726283848 83240
0405151627 0306141726373848 38704
0405151627 0614172628373848 83247
04051627 0306151726283738 38702
04051627 0306151726283848 83240
04051627 0306151726373848 38704
04051627 0615172628373848 83247
04051638 0306151726272848 27681
04051638 0306151726273748 72136
""".strip().splitlines()
out=[]
active_words=['06141725','06141726','06151726','03061548']
for G,A,M in labels(9):
    if sum(set(e)<=A for e in M)!=4:continue
    X,Y=sorted(set(range(9))-A,key=lambda i:-sum(i in e for e in M))
    support=lambda i:sorted(sum(e)-i for e in M if i in e and sum(e)-i in A)
    if edge(X,Y) not in M:
        assert len(support(X))==len(support(Y))==2
        out.append((show(G),show(M)))
        continue
    B,P=(Y-1)%9,(Y+1)%9
    assert {B,P}==set(support(X))
    Z,=support(Y)
    s=''.join(map(str,[X,Y,B,P,Z]))
    word=' '.join([show(G),show(M),s])
    mode=rows.index(word)
    assert show({e for e in M if set(e)<=A})==active_words[0 if mode<2 else 1 if mode<6 else 2 if mode<10 else 3]
    assert len(G)==(6 if mode<2 else 5 if mode<6 else 4)
    if '--input' not in sys.argv:print('prior' if mode<6 else 'remove' if mode<10 else 'retain',mode,word)
    rows[mode]=(word,)
assert len(out)==260 and all(isinstance(r,tuple) for r in rows)
if '--input' in sys.argv:
    for w, in rows[6:10]:print(w)
else:
    print('other four-active-mark labels, inactive pair low:',len(out))
