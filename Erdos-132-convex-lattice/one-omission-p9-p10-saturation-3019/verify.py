from itertools import combinations
from functools import reduce

def prod(p,q):
    r={}
    for a,u in p.items():
        for b,v in q.items():
            r[a+b]=r.get(a+b,0)+u*v
    return {k:v for k,v in r.items() if v}

def fpoly(*coeff):
    return {k:v for k,v in enumerate(coeff) if v}

def conj(p): return {-k:v for k,v in p.items()}
def sub(p,q): return {k:p.get(k,0)-q.get(k,0) for k in p.keys()|q.keys() if p.get(k,0)!=q.get(k,0)}

def normdiff(r,j):
    V=[k+(k>=j) for k in range(r-1)]
    f={V[k]:(-1)**k for k in range(8)}
    g={V[k]:(-1)**k for k in range(1,7 if r==9 else 9)}
    return prod({8 if r==9 else 9:1},sub(prod(f,conj(f)),prod(g,conj(g))))

def factors(*p): return reduce(prod,p,{0:1})
m=fpoly(-1,1); p=fpoly(1,1); p2=fpoly(1,0,1); p4=fpoly(1,0,0,0,1)
assert normdiff(9,4)==factors({0:-1},m,m,m,m,p,p,p2,p2,p2,p4)
C3=fpoly(1,1,1); C9=fpoly(1,0,0,1,0,0,1)
C6=fpoly(1,-1,1); C10=fpoly(1,-1,1,-1,1)
for j,mon,c in [(2,{2:1},C10),(3,{3:-1},C6),(4,{4:1},{0:1}),
                (5,{4:-1},{0:1}),(6,{3:1},C6),(7,{2:-1},C10)]:
    assert normdiff(10,j)==factors(mon,m,m,C3,C9,c)
print("3019: exact P9 and six interior P10 closing-leg Laurent factorizations")

for r in (9,10):
    piv=tuple(range(1,r-1))
    masks=[set(c) for c in combinations(piv,6) if not any(set(range(j,j+4))<=set(c) for j in range(1,r-4))]
    assert len(masks)==(1 if r==9 else 10)
    for sel in masks:
        for j in piv:
            plain=sel-{j}
            assert any(k+1 in plain for k in plain)
            left={k for k in plain if k<j}; right={k for k in plain if k>j}
            if j in sel: assert left or right
            elif j in (1,r-2): assert bool(left)^bool(right)
            else: assert left and right
print("3019: all exact saturation masks have the required marked singleton adjacency and anchoring")
