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

rows="""
020304141526 0513162536 0135 613 205 401 1551
0203041526 0514162536 0145 205 612 306 15044051
020304151626 0105142536 1360 410 510 205 0440
0203141526 0413162536 0134 613 206 512 15033051
030414152526 0205131624 0135 205 402 612 2662
030414152526 0205131636 0135 613 205 401 2662
030414152526 0205132436 2360 420 520 145 2662
030414152526 0513162436 0135 613 401 256 2662
0304141526 0205131625 0135 205 401 612 26511562
0304141526 0205132536 0135 205 401 632 26511562
0304141526 0205162536 1256 025 410 360 26511562
0304142526 0213152436 2360 420 134 521 26
0304142526 0213152436 6023 402 134 521 62
0304142526 0213152436 1245 024 310 623 14
0304142526 0213152436 4512 042 310 623 41
""".strip().splitlines()
def edge(i,j):return tuple(sorted((i,j)))
def parse(s):
    return {edge(int(x),int(y)) for x,y in zip(s[::2],s[1::2])}
def forward(i,j):return (j-i)%7
def initial(row):
    g,m,b,*seq,options=row.split()
    G,M=parse(g),parse(m)
    B,P,F,Q=map(int,b)
    assert 0<forward(B,P)<forward(B,F)<forward(B,Q)
    assert {edge(B,F),edge(P,Q)}<=G and {edge(B,Q),edge(P,F)}<=M
    assert not {edge(B,P),edge(F,Q)} & (G|M)
    hit={B,P,F,Q}
    for triple in seq:
        v,i,j=map(int,triple)
        assert v not in hit and i in hit and j in hit and i!=j
        assert {edge(v,i),edge(v,j)}<=G|M
        hit.add(v)
    assert hit==set(range(7))
    if len(options)==2:
        assert (B,P,F,Q)==(int(options[0]),(B+1)%7,int(options[1]),(F+1)%7)
    return g,m,options
tests=list(map(initial,rows))
counts=Counter()
others=Counter()
for G,A,M in labels(9):
    g,m=active(G,A,M)
    key=(len(m)//2,len(G))
    if len(m)!=10 or len(G)<5:
        others[key]+=1
        continue
    X,Y=sorted(set(range(9))-A,key=lambda i:-sum(i in e for e in M))
    assert edge(X,Y) not in M
    T=[sum(e)-X for e in M if X in e]
    assert len(T)==2 and set(T)<=A
    v=next(v for v in dihedral(7)
           if (show(perm(G,w:={i:v[j] for j,i in enumerate(sorted(A))})),
               show(perm([e for e in M if set(e)<=A],w)))==(g,m))
    s=1 if (v[1]-v[0])%7==1 else -1
    i,= [i for i in range(7) if {i,(i+1)%7}=={w[j] for j in T}]
    path=sorted(A,key=lambda j:s*(j-X)%9)
    k=w[path[-1]]
    assert w[path[0]]==(k+1)%7 and i!=k
    opt=str(i)+str(k)
    mode,=[n for n,(a,b,opts) in enumerate(tests) if (a,b)==(g,m) and opt in [opts[i:i+2] for i in range(0,len(opts),2)]]
    counts[mode]+=1
    if '--ledger' in sys.argv:print(show(G),show(M),X,Y,''.join(map(str,v)),mode,opt)
assert sum(counts.values())==310 and len(counts)==len(rows)
if '--input' in sys.argv:
    print(*rows,sep='\n')
else:
    for i,row in enumerate(rows):print(i,counts[i],row)
    print('removed',sum(counts.values()),'other counts (active marks,diameters)',sorted(others.items()))
