from fractions import Fraction as Q
from itertools import combinations_with_replacement
from functools import reduce

SELECTED={0,1,2,4,5,6} # the six original internal selections, zero-indexed
compositions=set()
for i,j in combinations_with_replacement(range(7),2):
    s=[1]*7
    s[i]+=1; s[j]+=1
    compositions.add(tuple(s))
assert len(compositions)==28

survivors=[]
for shape in sorted(compositions):
    groups=[]; k=0
    for size in shape:
        groups.append(tuple(range(k,k+size))); k+=size
    assert k==9
    common=k
    edges=[[] for _ in range(k+1)]
    def edge(i,j,parity):
        edges[i].append((j,parity)); edges[j].append((i,parity))
    for g,h in zip(groups,groups[1:]): edge(g[-1],h[0],1)
    for i in SELECTED:
        if len(groups[i])==1: edge(groups[i][0],common,0)
    todo=[common]; sign={common:0}; fixed=False
    for i in todo:
        for j,b in edges[i]:
            s=sign[i]^b
            if j not in sign:
                sign[j]=s; todo.append(j)
            elif sign[j]!=s:
                fixed=True
    if any(len(groups[i])>1 and any(j in sign and (fixed or sign[j]==0) for j in groups[i])
           for i in SELECTED):
        continue
    survivors.append((shape,fixed))
assert survivors==[((1,1,1,3,1,1,1),True),((1,2,1,1,1,2,1),False)]
print("3020: all 28 original raw compositions, exactly the two analytic survivors")

def prod(p,q):
    r={}
    for a,u in p.items():
        for b,v in q.items():
            r[a+b]=r.get(a+b,0)+u*v
    return {k:v for k,v in r.items() if v}
def conj(p): return {-k:v for k,v in p.items()}
def sub(p,q): return {k:p.get(k,0)-q.get(k,0) for k in p.keys()|q.keys() if p.get(k,0)!=q.get(k,0)}
def fp(*coeff): return {k:v for k,v in enumerate(coeff) if v}
V=[k+(k>=4) for k in range(8)]
F={V[k]:(-1)**k for k in range(8)}
G={V[k]:(-1)**k for k in range(1,7)}
m=fp(-1,1); h=fp(1,0,1)
assert prod({8:1},sub(prod(F,conj(F)),prod(G,conj(G))))==reduce(prod,[{0:-1},m,m,m,m,fp(1,1),fp(1,1),h,h,h,fp(1,0,0,0,1)])
assert 1-Q(11,13)**2/2>Q(5,8)
print("3020: literal P9 midpoint Laurent factor and rational cosine guard")
