#!/usr/bin/env python3
from itertools import product
from math import gcd
from fractions import Fraction

# Exact Laurent convolution non-vanishing mod q whenever the common
# gcd of q and factor exponents is 1; include composite q.
count=0
for q in range(2,10):
    for E in product(range(q),repeat=3):
        if gcd(q,*E)!=1:continue
        for C in product(range(q),repeat=3):
            if not any(C):continue
            S=[sum(E[i]*C[s-i] for i in range(3) if 0<=s-i<3)%q for s in range(5)]
            assert any(S)
            count+=1
print(f'composite-modulus Laurent incidence: {count} checks PASS')

# Prime-self isolation test: r divides F(r), not F(r+d), when
# |F(d)|<r and F(d) nonzero. Factor t^e with nonzero constant companions.
def prime(n):return n>=2 and all(n%d for d in range(2,int(n**.5)+1))
count=0
for r in range(101,300):
    if not prime(r):continue
    for d in range(-6,7):
        if d==0:continue
        for e in (1,2,3):
            def F(x):return x**e*(x*x+1)*(x+2)
            if not 0<abs(F(d))<r:continue
            assert F(r)%r==0 and F(r)%r**(e+1)!=0 # r odd >2, companion nonzero mod r
            assert F(r+d)%r==F(d)%r!=0
            count+=1
print(f'prime-self unique factor checks: {count} PASS')

# Uniform character cancellation algebra: counts of exponent c*x mod q
# give exact zero of a nontrivial character by a subgroup geometric sum.
# Check the equal residue-class multiplicity, not floating-point roots.
count=0
for q in range(2,25):
    for c in range(1,q):
        d=gcd(q,c)
        cnt=[0]*q
        for x in range(q):cnt[c*x%q]+=1
        assert all(cnt[r]==(d if r%d==0 else 0) for r in range(q))
        assert q//d>1
        count+=1
print(f'exact finite uniform-character cancellation: {count} checks PASS')
# Independent weighted Bernoulli variance bound for summable influences:
# verify finite conditional variance by exact enumeration, with real test
# products representing multiplicative parity.
count=0
for weights in product(range(1,4),repeat=4):
    rho=[Fraction(1,3),Fraction(1,4),Fraction(1,2),Fraction(1,5)]
    vals=[];mean=Fraction(0);second=Fraction(0)
    for bits in product((0,1),repeat=4):
        v=Fraction(1,4)*sum((-1)**(bits[i]*weights[i]+bits[(i+1)%4]) for i in range(4))
        pr=Fraction(1)
        for b,p in zip(bits,rho):pr*=p if b else 1-p
        mean+=pr*v;second+=pr*v*v
    assert second-mean*mean<=4 # each Bernoulli changes at most two terms, influence≤1
    count+=1
print(f'finite independent-coordinate variance: {count} checks PASS')
# Exact rank criteria for vector polynomial incidence over composite q.
# Matrix rows are distinct factors. Full rank modulo every prime divisor
# is equivalent to injectivity modulo q.
def primefactors(q):
    return [p for p in range(2,q+1) if q%p==0 and all(p%d for d in range(2,int(p**.5)+1))]
count=0
for q in range(2,8):
    for a,b,c,d in product(range(q),repeat=4):
        det=a*d-b*c
        good=all(det%p for p in primefactors(q))
        actual=all((a*x+b*y)%q or (c*x+d*y)%q for x,y in product(range(q),repeat=2) if x or y)
        assert good==actual;count+=1
print(f'joint multiplicity matrix over composite moduli: {count} checks PASS')
# 2x2 Laurent matrix with degree<=1 entries: determinant nonzero iff
# no nonzero degree<=1 kernel column (if singular an adjugate column suffices).
def conv(a,b,p):
    return tuple(sum(a[i]*b[s-i] for i in range(len(a)) if 0<=s-i<len(b))%p for s in range(len(a)+len(b)-1))
count=0
for p in (2,3):
    polys=list(product(range(p),repeat=2))
    vectors=[(x,y) for x,y in product(polys,repeat=2) if any(x) or any(y)]
    for a,b,c,d in product(polys,repeat=4):
        nonzero=conv(a,d,p)!=conv(b,c,p)
        kernel=False
        for x,y in vectors:
            if all((u+v)%p==0 for u,v in zip(conv(a,x,p),conv(b,y,p))) and all((u+v)%p==0 for u,v in zip(conv(c,x,p),conv(d,y,p))):
                kernel=True;break
        assert nonzero!=kernel;count+=1
print(f'joint Laurent determinant/kernel: {count} checks PASS')
# Exact image-uniformity and content translation for finite incidence maps.
# This also tests the deficient-rank coset law.
from collections import Counter
count=0
for q in (2,3,4):
    for a,b,c,d in product(range(q),repeat=4):
        image=Counter(((1+a*x+b*y)%q,(c*x+d*y)%q) for x,y in product(range(q),repeat=2))
        assert len(set(image.values()))==1
        assert sum(image.values())==q*q
        # Character annihilator criterion on image relative to content (1,0).
        for u,v in product(range(q),repeat=2):
            annihilates=(u*a+v*c)%q==(u*b+v*d)%q==0
            vals=Counter((u*(x-1)+v*y)%q for x,y in image)
            assert (len(vals)==1)==annihilates
            assert len(set(vals.values()))==1
        count+=1
print(f'joint uniform content-coset laws: {count} exact finite maps PASS')
