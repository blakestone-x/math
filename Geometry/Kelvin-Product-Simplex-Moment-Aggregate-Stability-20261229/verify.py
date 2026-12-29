from itertools import product
from fractions import Fraction as F
from math import factorial,comb
from functools import reduce
from operator import mul
prod=lambda a:reduce(mul,a,1)

def moment(ms,A):
    k=len(ms)
    fibers=[list(product(*(range(ms[j]+1) for j in range(k) if j!=i))) for i in range(k)]
    factors=[i for i,m in enumerate(ms) for _ in range(m)]
    total=F(0)
    for choice in product(*(range(len(fibers[i])) for i in factors)):
        exps=[[0]*(m+1) for m in ms]
        val=1
        for i,c in zip(factors,choice):
            val*=A[i][c]
            if not val: break
            ix=iter(fibers[i][c])
            for j in range(k):
                if i!=j: exps[j][next(ix)]+=1
        if not val: continue
        total+=val*prod(F(factorial(m)*prod(map(factorial,e)),factorial(m+sum(e))) for m,e in zip(ms,exps))
    return total

tests=0
for ms in [(1,1),(2,1),(2,2),(1,1,1),(2,1,1),(1,1,1,1),(2,2,1)]:
    d=sum(ms); sizes=[prod(m+1 for j,m in enumerate(ms) if j!=i) for i in range(len(ms))]
    for seed in range(6):
        A=[[1+(i+3*seed+7*j+j*j)%5 for j in range(size)] for i,size in enumerate(sizes)]
        L=list(map(sum,A)); expected=prod(F(l**m,comb(d,m)) for l,m in zip(L,ms))
        assert moment(ms,A)<=expected
        assert moment(ms,[[l]+[0]*(size-1) for l,size in zip(L,sizes)])==expected
        bal=[[F(l,size)]*size for l,size in zip(L,sizes)]
        assert moment(ms,bal)==prod(F(l,size)**m for l,size,m in zip(L,sizes,ms))
        near=[[3+(1 if j%2==1 else -1) if j<size-(size%2) else 3 for j in range(size)] for size in sizes]
        assert moment(ms,near)<=3**d*((F(4,3))**d-F(d,3))
        tests+=4
print(tests,'exact Dirichlet moment checks passed.')
# Aggregate balance example: x and y deviations cancel identically.
for z in [F(i,10) for i in range(11)]:
    a,b,p,c=F(3),F(4),F(1,2),F(5)
    lx=a+p*(2*z-1);ly=b-p*(2*z-1)
    assert (lx+ly+c)/(a+b+c)==1
print('11 exact aggregate cancellation checks passed.')
