"""Exact finite stress checks of the single-probe proof. Standard Python 3."""
from itertools import product

if not __debug__:
    raise RuntimeError("Keep assertions enabled.")

cases = capacity_cases = 0
for a,b,k,l in product(range(-4,5), repeat=4):
    p = k*a+l*b
    if k>=0 and l>=0:
        w = l*b
    elif k<=0 and l<=0:
        w = k*a
    elif k>=0:
        w = 0
    else:
        w = p
    z = p-w
    for magnitude1,magnitude2 in product((1,3,20),repeat=2):
        U,V = a*magnitude1,b*magnitude2
        g = max(0,p*(U+V))
        assert max(0,w*U)+max(0,z*V) <= g
        assert w*U+p*V == p*(U+V)-z*U <= g
        assert p*U+z*V == p*(U+V)-w*V <= g
        cases += 1
for d,u,v,r,s in product(range(7),repeat=5):
    h,c,n = d+u+r+s,d+v+r+s,u+v+r+s
    assert d+r+s+max(u,v) <= min(max(h,c),min(h,c)+n)
    capacity_cases += 1
print("PASS",cases,"signed reward tests,",capacity_cases,"cycle capacity tests")
