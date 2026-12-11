"""Exact finite check of the signed mixed-cell factorial moments."""
from math import comb, prod
from itertools import permutations, product
def weak(n,k):
    if k==1:yield (n,);return
    for x in range(n+1):
        for v in weak(n-x,k-1):yield (x,)+v
def falling(n,r):
    return prod(range(n-r+1,n+1)) if n>=r else 0
def numer(n,k,fl):
    t=n-sum(fl)
    return comb(t+k-1,k-1) if t>=0 else 0
cases=[
    (((0,2,{0,1}),(2,None,{0})),),
    (((1,4,{0}),(0,3,{1})),),
    (((-1,1,{1}),(1,5,{0,1})),),
    (((0,None,{0}),(1,None,{1})),),
    (((-1,0,{0,1}),(0,2,{1}),(1,None,{0})),),
]
checked=0; vectors=0
for k,n in product(range(2,6),range(14)):
    X=list(weak(n,k)); vectors+=len(X)
    assert len(X)==comb(n+k-1,k-1)
    marks=[i%2 for i in range(k)]
    for (cells,) in cases:
        for x,m in product(range(n+1),(0,1)):
            assert sum(a<x and (b is None or x<=b) and m in C for a,b,C in cells)<=1
        count=[[sum(a<x and (b is None or x<=b) and m in C for x,m in zip(v,marks))
                for a,b,C in cells] for v in X]
        for r in product(range(3),repeat=len(cells)):
            if sum(r)>4: continue
            direct=sum(prod(falling(c,j) for c,j in zip(row,r)) for row in count)
            seq=[cell for cell,j in zip(cells,r) for _ in range(j)]
            total=0
            for ids in permutations(range(k),len(seq)):
                if not all(marks[i] in C for i,(_,_,C) in zip(ids,seq)):continue
                terms=[[(a+1,1)]+([] if b is None else [(b+1,-1)]) for a,b,_ in seq]
                total+=sum(numer(n,k,[f for f,_ in term])*prod(s for _,s in term) for term in product(*terms))
            assert total==direct,(k,n,cells,r,total,direct)
            checked+=1
print(f'PASS {checked} exact mixed-cell factorial moments across {vectors} weak compositions.')
