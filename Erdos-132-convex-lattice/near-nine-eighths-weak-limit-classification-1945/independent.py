"""Independent rational stress tests for the width-one allocation."""
from fractions import Fraction as F
from itertools import product
from math import isqrt

# Three sector signs +,-,+, under successive rotations by pi/3.
# In coordinates (x,y*sqrt(3)), verify exact first-moment cancellation
# as an operator on arbitrary first-sector vector integrals.
def rot(v):
    x,y=v
    return ((x-3*y)/2,(x+y)/2)
for v in [(F(1),F(0)),(F(0),F(1))]:
    a=rot(v)
    b=rot(a)
    assert tuple(x-y+z for x,y,z in zip(v,a,b))==(0,0)

# Every first-sector cell function repeated with alternating sign has
# zero half-turn moment, including the redistributed function. Check
# exact margin and allocation across saturated, empty and singular cells.
cells=allocs=0
for m,z in product([10,20,100,10**6],[0,1,2,3,4]):
    e=F(1,m)
    h=100*m**3
    s=F(1,h)         # angular lengths here in units pi/3
    # atom-free branch: 3 cells types in a sector, repeated cyclically
    # apart from the final incomplete repeat. Work with one cell.
    for a,b in product(range(-12,13),range(13)):
        w=F(a,24)
        load=F(b,24)
        if load+abs(w)>F(1,2):continue
        f=2*(1-e)*load
        w0=(1-e)*w/(1-f)
        assert abs(w0)+e/4<=F(1,2)
        assert (1-f)*w0==(1-e)*w
        if load:assert 2*(1-2*e)*load<f
        cells+=1
    # zero-scale branch permits probability 1/2 in one half-cell
    f=e/4
    assert (1-e)/(2*(1-f))+e/4<=F(1,2)
    assert 2*(e*s/8)*F(1,2)<f*s
    # distinct sharply graded weights, including residues with tiny mass
    n=10**(10+z)+z
    a=2*(3*n//16)
    mu=[F(2**i,2*(2**(8+z)-1)) for i in range(8+z)]
    actual=[int(a*p) for p in mu]
    for i in range(a//2-sum(actual)):actual[i]+=1
    assert sum(actual)==a//2 and min(actual)>=2
    assert max(abs(k-a*p) for k,p in zip(actual,mu))<1
    allocs+=1
print("exact angular capacity systems / graded integer allocations:",cells,allocs)

# Family of hexagonal components of exact deficiency sqrt(12u-3).
D=[(1,0),(0,1),(-1,1)]
def disk(r):
    return {(a,b) for a,b in product(range(-r,r+1),repeat=2) if abs(a+b)<=r}
prev=set()
checks=0
for r in range(16):
    d=disk(r)
    shell=list(sorted(d-prev))
    for n in range(len(shell)+1):
        T=prev|set(shell[:n])
        u=len(T)
        if not u: continue
        e=sum((a+x,b+y) in T for a,b in T for x,y in D)
        h=3*u-e
        assert h*h>=u and h*h>=12*u-3
        if T==d:
            assert h==6*r+3 and h*h==12*u-3
        checks+=1
    prev=d
print("filled and truncated hexagonal components:",checks)
