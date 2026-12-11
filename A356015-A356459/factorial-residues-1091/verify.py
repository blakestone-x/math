"""Exact prefix and arithmetic identities; analytic error estimates are in theorem.md."""
from fractions import Fraction as F
from math import factorial, gcd, lcm
from decimal import Decimal as D, localcontext
P=(1,2,6,21,125,625,5089,38185,343657,3376081,40765681,427649761,6038448481,84486386881,1252766088001,19388604009601,350529058051201,5938944734419201,119242323659692801,2303746722596390401,48358406991122726401,1063884813011759692801)
Q=(1,7,40,281,2006,17677,159020,1678721,18555850,230978981,2979853592,43323807265,644160764846,10543905398405,178896116995276,3284281839169217,61879477543508690,1264313089711322821,26333205612282941600,588074615109602665601)
N=240
fac=[factorial(n) for n in range(N+1)]
H=[F(0)]
for n in range(1,N+1):H.append(H[-1]+F(1,n))
increments=[F(0)]*(N+1)
for d in range(1,N+1):
    for j in range(1,N//d+1):increments[d*j]+=F(d,fac[j])
S=F(0)
for n in range(1,N+1):
    aa=sum((F(1,k*fac[n//k]) for k in range(1,n+1)),F(0))
    ab=H[n]+sum((F(1-j,fac[j])*H[n//j] for j in range(2,n+1)),F(0))
    assert aa==ab
    bb=sum((F((m:=n//j)*(m+1),2*fac[j]) for j in range(1,n+1)),F(0))
    S+=increments[n]; assert S==bb
    qq=[F(n%j,j) for j in range(1,n+1)]
    poly=sum((F(1,2*fac[j])*(F(n,j)**2+F(n,j)*(1-2*qq[j-1])+qq[j-1]**2-qq[j-1]) for j in range(1,n+1)),F(0))
    assert poly==bb
    if n<=len(P): assert aa*fac[n]==P[n-1]
    if n<=len(Q): assert bb*fac[n]==Q[n-1]
for j in range(1,20):
    for k in range(1,20):
        L=lcm(j,k)
        r,s=F(j-1,2*j),F(k-1,2*k)
        cov=sum((F(t%j,j)-r)*(F(t%k,k)-s) for t in range(L))/L
        assert cov==F(gcd(j,k)**2-1,12*j*k)
with localcontext() as c:
    c.prec=55
    C=sum((D(1)+D(1)/j).ln()/fac[j] for j in range(1,81))
    K=sum(D(1)/(2*j*j*fac[j]) for j in range(1,81))
    A=sum(D(1)/(2*j*fac[j]) for j in range(1,81))
    print("A356015 C =",str(C)[:48])
    print("A356459 K =",str(K)[:48])
    print("A356459 fluctuation minimum and maximum =",str(2*K-A)[:33],str(A)[:33])
print("PASS 42 canonical terms, 240 identities for each sequence, 361 exact covariance comparisons")
