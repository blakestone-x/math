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

words=[
('03041526','020514162536'),
('0304141526','020513162536'),
('030414152526','020513162436'),
('03041415252636','020513162435'),
('03041415252636','02051316243546')]
assert sorted(active(*row) for row in labels(7))==sorted(words)
removed=Counter()
residual=Counter()
for G,A,M in labels(9):
    name=active(G,A,M)
    if len(name[1])>=12:
        i=words.index(name)
        key='remove-'+str(i)
        removed[i]+=1
    else:
        m=len(name[1])//2
        key='retain-'+str(m)
        residual[m]+=1
    if '--ledger' in sys.argv:print(show(G),show(M),key)
for i,(g,m) in enumerate(words):print(i,g,m,removed[i])
print('removed',sum(removed.values()),'residual',sum(residual.values()),sorted(residual.items()))
