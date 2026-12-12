#!/usr/bin/env python3
"""Independent diagnostics for three factorial-floor fluctuation laws."""
from math import factorial, gcd, lcm
from fractions import Fraction as Q
from decimal import Decimal as D, getcontext

getcontext().prec=65
def dec(x):
    return D(x.numerator)/D(x.denominator)
def W(q):
    return Q(q-1,factorial(q))
def weights(q):
    return W(q), W(q)/q, Q(1,factorial(q-1))
def xyz(n,m):
    return tuple(sum((weights(q)[i]*(n%q) for q in range(2,m+1)),Q()) for i in range(3))

# Exact rational logarithm enclosure: log(1+1/q)=2*atanh(1/(2q+1)).
def logball(q,k):
    z=Q(1,2*q+1)
    lo=2*sum(z**(2*j+1)/(2*j+1) for j in range(k))
    return lo,lo+2*z**(2*k+1)/((2*k+1)*(1-z*z))
cl=Q(); cu=Q()
for q in range(1,21):
    lo,hi=logball(q,20)
    cl+=lo/factorial(q); cu+=hi/factorial(q)
cu+=Q(2,factorial(21)) # log(1+1/q)<1, factorial tail.
assert Q(9548875736339,10**13)<cl<cu<Q(9548875736340,10**13)
kl=sum((Q(1,q*factorial(q+1)) for q in range(1,21)),Q())
assert Q(5996203229953,10**13)<kl<kl+Q(2,factorial(22))<Q(5996203229954,10**13)
print("Leading constants enclosed at 13 decimal places.")

A=[1,2,6,21,125,625,5089,38185,343657,3376081]
B=[1,3,13,61,421,2641,23521,203281,2071441,22407841]
S=[1,2,6,17,80,337,2240,14681,117010,1023941]
for n in range(1,81):
    aa=sum(Q(1,k*factorial(n//k)) for k in range(1,n+1))
    bb=sum(Q(1,factorial(n//k)) for k in range(1,n+1))
    dd=sum(Q(1,factorial(k)*(n//k)) for k in range(1,n+1))
    if n<=10:
        assert [factorial(n)*x for x in (aa,bb,dd)]==[A[n-1],B[n-1],S[n-1]]
    H=[Q()]
    for i in range(1,n+1):H.append(H[-1]+Q(1,i))
    assert aa==H[n]-sum(W(q)*H[n//q] for q in range(2,n+1))
    cutoff=n+7
    Kcut=1-sum(W(q)/q for q in range(2,cutoff+1))
    _,g,j=xyz(n,cutoff)
    assert bb==n*Kcut+g
    ec=sum(Q(1,factorial(k-1)) for k in range(1,n+1))
    jc=sum(Q(n%k,factorial(k-1)) for k in range(1,n+1))
    re=sum(Q((n%k)**2,(n-n%k)*factorial(k-1)) for k in range(1,n+1))
    assert n*(n*dd-ec)-jc==re
print("80 original-definition rational checks; 30 published OEIS terms matched.")

# All pairs of truncated coordinate covariances verified over one full period.
Q0=8; L=lcm(*range(1,Q0+1))
X=[xyz(n,Q0) for n in range(L)]
sr=xyz(L-1,Q0)
assert all(tuple(X[n][i]+X[L-1-n][i] for i in range(3))==sr for n in range(L))
for i in range(3):
    for j in range(i,3):
        cov=sum((z[i]-sr[i]/2)*(z[j]-sr[j]/2) for z in X)/L
        predicted=sum(weights(p)[i]*weights(q)[j]*Q(gcd(p,q)**2-1,12)
                      for p in range(2,Q0+1) for q in range(2,Q0+1))
        assert cov==predicted
print("Full period 840: exact reflection and six covariance identities verified.")

# The sole finite separation needed to recover all residues from G.
xs=sorted((xyz(n,6)[1],n) for n in range(60))
cross=min((b-a,i,j) for (a,i),(b,j) in zip(xs,xs[1:]) if i%4 != j%4)
assert cross == (Q(1,432),9,14) and Q(1,432)>Q(1,720)
print("60 prefix classes: G cross-class gap 1/432 exceeds tail bound 1/720.")

# Independent original-series computations of two asymptotic corrections.
E=D(1).exp(); C=sum((D(1)+D(1)/D(q)).ln()/D(factorial(q)) for q in range(1,45))
mx=[D(0),D(0)]
for n in (100,101,239,511,997,1024,2003,4096):
    aa=sum(D(1)/(D(k)*D(factorial(n//k))) for k in range(1,n+1))
    dd=sum(D(1)/(D(factorial(k))*D(n//k)) for k in range(1,n+1))
    f,_,j=xyz(n,45)
    err0=abs(D(n)*(D(n)*(aa-C)-((1-E)/2+dec(f))))
    err2=abs(D(n)*(D(n)*(D(n)*dd-E)-dec(j)))
    assert err0 < 10 and err2 < 100
    mx[0]=max(mx[0],err0); mx[1]=max(mx[1],err2)
print("8 independent large-index checks; scaled errors below 10 and 100.")

# Exact class counts at Q=4 for the sharp fiber bounds.
for j, scale, width, max_labels in ((0,24,4,3),(2,6,1,2)):
    prefixes=[(scale*xyz(n,4)[j],n%4) for n in range(12)]
    assert all(x.denominator==1 for x,_ in prefixes)
    assert max(len({k for x,k in prefixes if a<=x<=a+width})
               for a,_ in prefixes)==max_labels
print("Twelve residue classes: sharp exterior-coordinate fiber bounds 3 and 2.")
