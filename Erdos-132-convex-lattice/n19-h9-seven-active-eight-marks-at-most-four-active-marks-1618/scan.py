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
modes=['0205141636','0205142536','0214162536','0205141625']
counts=Counter()
others=Counter()
for G,A,M in labels(9):
    g,m=active(G,A,M)
    key=(len(m)//2,len(G))
    if len(m)!=10 or len(G)!=4:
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
    assert g=='03041526'
    assert i in (0,1,2,4,5,6) and k==(i+4 if i<3 else i-4)
    mode=modes.index(m)
    counts[mode,i]+=1
    if '--ledger' in sys.argv:print(show(G),show(M),X,Y,''.join(map(str,v)),mode,i,k)
assert sum(counts.values())==234
for t,m in enumerate(modes):
    print(t,m,'by support 0,1,2,4,5,6:',*(counts[t,i] for i in (0,1,2,4,5,6)))
print('removed',sum(counts.values()),'other counts (active marks,diameters)',sorted(others.items()))
