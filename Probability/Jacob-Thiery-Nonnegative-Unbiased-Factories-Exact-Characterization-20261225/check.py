# Python 3 regression aid; no third-party dependencies.
from fractions import Fraction
from itertools import product
from math import comb, exp, factorial, fsum
from random import Random
rng=Random(20261225)
checked=0
# The upper/lower nested threshold one-trial law and its Poisson no-success formula.
for _ in range(80):
    m=rng.randint(1,5)
    support=[Fraction(rng.randrange(0,41),rng.randint(1,5)) for i in range(m)]
    nums=[rng.randint(1,10) for i in range(m)]
    probs=[Fraction(n,sum(nums)) for n in nums]
    mu=sum(x*q for x,q in zip(support,probs))
    cap=max(1,max((x.numerator+x.denominator-1)//x.denominator for x in support))
    terms=[]
    last=Fraction(0)
    for j in range(1,cap+1):
        cur=sum(q*min(x,j) for x,q in zip(support,probs))
        assert 0<=last<=cur<=j
        plus=cur/j
        minus=last/j
        # Per-trial categories: both, upper only, neither. These sum exactly to 1.
        cat=(minus,plus-minus,1-plus)
        assert min(cat)>=0 and sum(cat)==1
        # Independent check via truncated Poisson mixing of finite-trial probabilities.
        # j may be as high as 40; truncate at j+max(150,10j) with negligible tail.
        lam=float(j)
        poisson=exp(-lam)
        mixed=0.
        for n in range(0,j+max(150,10*j)):
            mixed += poisson*(float(1-minus)**n-float(1-plus)**n)
            poisson *= lam/(n+1)
        target=exp(-float(last))-exp(-float(cur))
        assert abs(mixed-target)<1e-12
        terms.append(target)
        checked+=1
        last=cur
    assert last==mu
    assert abs(fsum(terms)-(1-exp(-float(mu))))<1e-12
print(f'{checked} nested Poisson increment tests, 80 telescoping identities passed.')
# Tensor Bernstein expectations and common constant subtraction in exact arithmetic.
for _ in range(120):
    d=rng.randint(1,3); n=rng.randint(1,4)
    ts=[Fraction(rng.randint(0,8),8) for i in range(d)]
    c={k:Fraction(rng.randint(2,15),8) for k in product(range(n+1),repeat=d)}
    e=Fraction(1,8)
    total=Fraction(0); total_sub=Fraction(0); mass=Fraction(0)
    for k,val in c.items():
        weight=Fraction(1)
        for t,ki in zip(ts,k):
            weight *= comb(n,ki)*t**ki*(1-t)**(n-ki)
        total += val*weight
        total_sub += (val-e)*weight
        mass += weight
        assert val-e>0
    assert mass==1 and total_sub==total-e and total_sub>0
print('120 exact rational tensor Bernstein positivity/normalization tests passed.')
# The geometric stage law has expected input draw count 2; verify finite partial formula.
for L in range(1,80):
    assert sum(Fraction(j,2**j) for j in range(1,L+1)) == 2-Fraction(L+2,2**L)
print('Geometric input cost partial-sum identity exact.')
