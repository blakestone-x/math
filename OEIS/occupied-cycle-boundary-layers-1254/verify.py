#!/usr/bin/env python3
"""Exact small model checks; numerical lemma illustrations, not asymptotic proof."""
from fractions import Fraction as F
from math import factorial,log,expm1,fsum,isqrt
from itertools import permutations
from collections import Counter
N=70
# Exact coefficient dictionary (size,total cycles)->normalized weight.
dp={(0,0):F(1)}; rows=[Counter() for _ in range(N+1)]; mdist=[Counter() for _ in range(N+1)]
for m in range(1,isqrt(2*N)+1):
    nd={}
    for (s,k),v in dp.items():
        for c in range(1,(N-s)//m+1):
            key=(s+m*c,k+c)
            nd[key]=nd.get(key,F(0))+v/F(m**c*factorial(c))
    dp=nd
    for (n,k),v in dp.items():
        w=v*factorial(n)
        assert w.denominator==1
        rows[n][k]+=int(w)
        mdist[n][m]+=int(w)
# Independent literal permutation cycles, not coefficient recurrence.
checked=0
for n in range(1,9):
    rr=Counter(); mm=Counter()
    for p in permutations(range(n)):
        seen=set(); lens=[]
        for i in range(n):
            if i in seen: continue
            j=i; q=0
            while j not in seen:
                seen.add(j); q+=1; j=p[j]
            lens.append(q)
        st=set(lens)
        if st==set(range(1,max(st)+1)):
            rr[len(lens)]+=1; mm[max(st)]+=1
        checked+=1
    assert rr==rows[n] and mm==mdist[n]
print('Literal permutations checked:',checked)
print('Exact n=8 total-cycle distribution:',sorted(rows[8].items()))
# Exact all-vector size identity and injective transfer on small boards.
identities=repairs=0
for m in range(1,9):
    vectors=[()]
    for j in range(1,m+1):
        vectors=[v+(e,) for v in vectors for e in range(4) if sum((i+1)*z for i,z in enumerate(v))+j*e<=25]
    for v in vectors:
        R=sum((j+1)*e for j,e in enumerate(v)); K=sum(v); D=sum((m-j-1)*e for j,e in enumerate(v))
        assert R==m*K-D
        n=m*(m+1)//2+R; h=(isqrt(8*n+1)-1)//2; r=n-h*(h+1)//2; delta=h-m
        assert F(m+K-h)==F(delta*delta,2*m)+F(D,m)+F(delta,2*m)+F(r,m)
        identities+=1
        for d in range(12):
            w=list(v); a,b=divmod(d,m); w[-1]+=a
            if b:w[b-1]+=1
            assert sum((j+1)*e for j,e in enumerate(w))==R+d
            ratio=F(1)
            for j,(e,f) in enumerate(zip(v,w),1):ratio*=F(factorial(e+1),j**(f-e)*factorial(f+1))
            target=n+d
            assert ratio>=F(1,(target+1)**(2*(a+1)))
            repairs+=1
print('Exact triangular identities:',identities,'factorial repair checks:',repairs)
kap=log(2); I=-log(kap)
# Simple Simpson quadrature with a continuous value at zero.
def integ(n):
    def f(t):return .5 if not t else log(expm1(t)/t)/t
    step=kap/n
    return step/3*(f(0)+f(kap)+4*fsum(f(i*step) for i in range(1,n,2))+2*fsum(f(i*step) for i in range(2,n,2)))
J=integ(20000); C=J+I*I/2
assert abs(J-integ(10000))<1e-10
print('I,J,C:',I,J,C)
print('Finite exact means (slow convergence expected): n,h,E_M,E_L')
for n in [8,15,28,45,70]:
    z=sum(rows[n].values()); em=F(sum(k*v for k,v in mdist[n].items()),z); el=F(sum(k*v for k,v in rows[n].items()),z)
    print(n,(isqrt(8*n+1)-1)//2,float(em),float(el))
print('Tilted Riemann illustrations: m, scaled logG, scaled EK, scaled ED')
for m in [1000,10000,100000]:
    ell=log(m); a=log(kap*m)/m
    vals=[(j,expm1(0)+__import__('math').exp(j*a)/j) for j in range(1,m+1)]
    lg=fsum(log(expm1(z)/z) for j,z in vals)
    ek=fsum(z/(-expm1(-z))-1 for j,z in vals)
    ed=fsum((m-j)*(z/(-expm1(-z))-1) for j,z in vals)
    print(m,lg*ell/m,ek*ell/m,ed*ell*ell/(m*m))
print('PASS: exact model, identities, repair inequality; numerical lines are illustrations only.')
