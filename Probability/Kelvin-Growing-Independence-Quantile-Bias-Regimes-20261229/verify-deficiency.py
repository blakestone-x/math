from fractions import Fraction as F
from math import comb,factorial
def C(n,k):return comb(n,k) if 0<=k<=n else 0
def fall(n,r):return factorial(n)//factorial(n-r)
grids=0;tails=0
for n in range(8,81):
    for h in range(1,n//8+1):
        L=n//(4*h);L-=int(L%2==0)
        assert L>=F(n,12*h) and L%2==1 and h*L<=F(n,4)
        nodes=[n-(h-i)*L for i in range(h+1)]
        assert nodes[0]>=F(3*n,4)
        for a in range(h):
            assert sum((-1)**i*C(h,i)*s**a for i,s in enumerate(nodes))==0
        grids+=1
        for r in range(h):
            v=0
            for j in range(1,n+1):
                s=j-1
                if s>=r:v+=(-1)**s*C(n-r,s-r)
                assert v==(-1)**(j-1)*C(n-r-1,j-r-1)
                assert abs(v)<=C(n-1,j-1)
                tails+=1
print(grids,'exact parity grids; ',tails,'rank tail checks passed.')
