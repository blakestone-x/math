"""Exact double-cell distribution via coefficient inclusion-exclusion."""
from math import comb, exp, expm1
from fractions import Fraction
from collections import Counter

def weak(n,k):
    if k==0:return int(n==0)
    if n<0:return 0
    return comb(n+k-1,n)

def counts(n,k,m):
    W=Counter()
    for i in range(k+1):
        for j in range(m+1):
            W[i*j]+=(-1)**(k+m-i-j)*comb(k,i)*comb(m,j)
    W={a:b for a,b in W.items() if b}
    # Coefficients in powers of (w-1): chosen cells each contain exactly two.
    marked=[sum(b*comb(a,r)*weak(n-2*r,a-r) for a,b in W.items() if a>=r)
            for r in range(n//2+1)]
    exact=[sum((-1)**(r-j)*comb(r,j)*marked[r] for r in range(j,len(marked)))
           for j in range(len(marked))]
    assert min(exact)>=0 and sum(exact)==marked[0]
    triples=sum(b*a*weak(n-3,a) for a,b in W.items())
    assert 0<=triples
    return exact,triples

def literal(n,k,m):
    D=Counter();triples=0
    def rec(j,rem,r,c,ds,ts):
        nonlocal triples
        if j==k*m:
            if not rem and r==(1<<k)-1 and c==(1<<m)-1:D[ds]+=1;triples+=ts
            return
        x,y=divmod(j,m)
        for a in range(rem+1):
            rec(j+1,rem-a,r|((1<<x) if a else 0),c|((1<<y) if a else 0),
                ds+int(a==2),ts+int(a>=3))
    rec(0,n,0,0,0,0)
    return [D[j] for j in range(n//2+1)],triples

cases=0
for n in range(1,7):
    for k in range(1,min(n,4)+1):
        for m in range(1,min(n,4)+1):
            assert counts(n,k,m)==literal(n,k,m)
            cases+=1
print('PASS literal doubles/triples distributions:',cases,'shape/weight triples')

def rho(n,k):
    if n==k:return 0.
    a,b=0.,n/k
    for _ in range(80):
        c=(a+b)/2
        if c/(-expm1(-c))>n/k:b=c
        else:a=c
    return (a+b)/2

for n in (40,80,160):
    for k,m in ((n//2,n//2),(n//3,n//2),(n-1,n-1)):
        D,H=counts(n,k,m)
        S=sum(D)
        theta=rho(n,k)*rho(n,m)
        p=exp(-theta);s=0.;dist=0.
        for i,v in enumerate(D):
            s+=p
            dist+=abs(float(Fraction(v,S))-p)
            p*=theta/(i+1)
        total_tv=(dist+max(0,1-s))/2
        print(n,k,m,'mean target=%.7f, TV=%.7f, E(triples)=%.7f'%
            (theta,total_tv,float(Fraction(H,S))))
