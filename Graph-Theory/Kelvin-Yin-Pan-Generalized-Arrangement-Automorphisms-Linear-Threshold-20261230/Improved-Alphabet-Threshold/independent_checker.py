from itertools import permutations
from math import comb, perm, factorial
from fractions import Fraction
def p(M,t):
    return sum((Fraction((-1)**i*comb(t,i),perm(M,i)) for i in range(t+1)), Fraction())
distance_bounds=positive_bounds=0
for N in range(4,37):
    for r in range(2,N+1):
        D=p(N,r-1)-2*p(N-1,r-1)/N
        assert D >= Fraction(N-2,N)*Fraction(N-1,N)*p(N,r-2)>0
        distance_bounds+=1
        for a in range(1,r+1):
            s=max(0,r-2*a)
            assert p(N-a,s)/factorial(a) <= p(N,r-2)
            positive_bounds+=1
def test(n,k,r):
    x=tuple(range(k)); h=k-r
    Z=[z for z in permutations(range(n),k) if sum(a==b for a,b in zip(x,z))==h]
    L=len(Z); allbits=(1<<L)-1
    masks=[[0]*n for _ in range(k)]
    for j,z in enumerate(Z):
        for i,v in enumerate(z): masks[i][v]|=1<<j
    best=[-1]*(k+1); count=0
    for y in permutations(range(n),k):
        d=sum(a!=b for a,b in zip(x,y))
        if d==0:continue
        dp=[allbits]+[0]*h
        for i,v in enumerate(y):
            m=masks[i][v]
            for u in range(h,0,-1):dp[u]=(dp[u]&~m)|(dp[u-1]&m)
            dp[0]&=~m
        c=dp[h].bit_count()
        best[d]=max(best[d],c);count+=1
    if n>=k-r+min(k,2*r)+3: assert best[1]>max(best[2:])
    return(n,k,r,L,count,best)
print('probability checks',distance_bounds,positive_bounds)
for fixture in [(4,3,2),(5,4,3),(7,3,2),(8,4,3),(9,5,4),(10,5,3),(9,4,2)]:
    print(test(*fixture))
