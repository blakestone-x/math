"""Exact integer enclosures for the dyadic Poisson duplicate mean. No floats."""
from fractions import Fraction as F
from math import factorial

S = 10**425
def ceildiv(a,b): return -(-a//b)
def expneg(v):
    # e^(-v) = (e^(-v/1024))^1024, alternating sum at 0 <= y < 1.
    y = v/1024
    assert 0 < y < 1
    t = a = F(1)
    for k in range(1,231):
        t = -t*y/k
        a += t
    assert t>0
    b = a-t
    l = int(b*S)
    u = ceildiv(a.numerator*S,a.denominator)
    for _ in range(10):
        l,u=l*l//S,ceildiv(u*u,S)
    assert 0<=l<=u<=S
    return l,u

def enclose(x):
    lam = [x*F(2)**(-i) for i in range(-9,50)]
    probs = [expneg(v) for v in lam]
    lo = hi = 0
    for r in range(1,1601):
        add_lo = add_hi = 0
        prod_lo = prod_hi = S
        for j,v in enumerate(lam):
            l,u = probs[j]
            a,b = v.numerator, v.denominator*r
            l,u = probs[j] = (l*a//b,ceildiv(u*a,b))
            assert 0<=l<=u<=S
            add_lo += l
            add_hi += u
            prod_lo = prod_lo*(S-u)//S
            prod_hi = ceildiv(prod_hi*(S-l),S)
        lo += r*max(0,add_lo-S+prod_lo)
        hi += r*(add_hi-S+prod_hi)
    # See the three explicit truncation bounds in the proof.
    assert sum(lam)<1536 and max(lam)<=768
    assert (1600-768)**2 > 200*2*1600
    assert F(1,12)*1024 > 85
    assert F(3*1024,2**85)*2 < F(1,10**20)
    assert F(1536,2**200) < F(1,10**20)
    assert 2*x*F(2)**(-50)<F(3,10**15)
    return F(lo,S),F(hi,S)+F(1,10**14)

def show(a): return f"{a//10**10}.{a%10**10:010d}"
A = []
for x in (F(1),F(3,2)):
    lo,hi = enclose(x)
    a,b = int(lo*10**10),int(hi*10**10)+1
    assert b-a==1
    print(f'{show(a)} <= M({x}) <= {show(b)}')
    A.append((lo,hi))
assert A[1][0]-A[0][1]>F(29,10**6)
print('PASS: strict gap > 29/1000000')
