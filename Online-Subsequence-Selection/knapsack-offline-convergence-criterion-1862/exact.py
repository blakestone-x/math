"""Independent finite tests for local CDF inversion and transport.
No full-sequence convergence claim is inferred from these calculations."""
from fractions import Fraction as F
from itertools import product
from math import comb
from bisect import bisect_left
# Use prices which are squares; the generalized inverses are reciprocal squares.
L=I=U=T=0
for wt in product((0,1,2), repeat=5):
    if not any(wt): continue
    # 1/4,1/9,1/25,1/49,1/121, plus absence.
    a=sorted((F(1,j*j),F(p,sum(wt)+3), F(1,j))
        for j,p in zip((2,3,5,7,11),wt) if p)
    cost=lambda t:sum(p*x for x,p,_ in a if x<=t)
    cdf=lambda t:sum(p for x,p,_ in a if x<=t)
    rank=[cost(x) for x,p,r in a]
    inv=lambda v:a[bisect_left(rank,v)]
    cand=sorted(set([x for x,p,r in a]+[(x+y)/2 for (x,p,r),(y,q,s) in zip(a,a[1:])]+[F(1)]))
    prices=[F(1)]+[1/x for x,p,r in reversed(a)]
    # Test the signed weighted increments across many flats, atoms and gaps.
    for t,u in product(cand,cand):
        if t==u: continue
        delta=cost(u)-cost(t)
        D=cdf(u)-cdf(t)
        assert min(t,u)*abs(D)<=abs(delta)<=max(t,u)*abs(D)
        assert delta*D>=0 and (delta==0)==(D==0)
        I+=1
    # Recenter a *whole unit price-rank cell* by rounding the new horizon.
    for n in (int(1/rank[-1])+1, int(1/rank[0])+1, int(1/rank[0])*2):
        _,_,root=inv(F(1,n))
        intervals={}
        for u,v in zip(prices,prices[1:]):
            rankz=cost(2/(u+v))
            if not F(1,2)<=n*rankz<=2: continue
            j=(n*rankz-1)//root
            intervals.setdefault(j,[]).append(rankz)
        for j,values in intervals.items():
            star=values[0]*n
            k=round(n/star)
            for val in values:
                assert abs(k*val-1)<=2*root+1/n
                U+=1
                if F(1,k)<=rank[-1]:
                    _,_,rootk=inv(F(1,k))
                    # Exact horizon transform transfer of an interval and test weights.
                    for t in cand:
                        if cost(t)!=val:continue
                        x0=(n*val-1)/root
                        zerr=(1/inv(val)[0]-1/t)
                        total=sum(v-u for u,v in zip(prices,prices[1:]) if cost(2/(u+v))==val)
                        assert 0<=zerr<=total
                        assert ((1+root*x0)*k/n-1)/rootk==(k*val-1)/rootk
                        T+=1
    L+=1
print("laws",L,"signed increments",I,"unit-bin reanchors",U,"moving-threshold and reanchoring checks",T)
# Independent coefficient version: for derivatives at frequency zero,
# hat(Psi_b)=(1-exp(-b^2 xi^2/2))/xi^2.
# Verify that the formal inverse multiplier times the kernel is 1.
for c in (F(2,3),F(3,4),F(7,8),F(10,11)):
    A=[c/2]
    for i in range(1,14): A.append(-A[-1]*c/(2*(i+1)))
    B=[1/A[0]]
    for i in range(1,len(A)): B.append(-B[0]*sum(A[j]*B[i-j] for j in range(1,i+1)))
    for i in range(len(A)): assert sum(A[j]*B[i-j] for j in range(i+1))==(i==0)
print("Gaussian kernel reciprocal jets: 4 variances through degree 26")
