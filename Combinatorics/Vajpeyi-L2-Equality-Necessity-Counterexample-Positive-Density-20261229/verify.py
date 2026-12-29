"""Exact modular and Fourier-template certificate for p=8161 (Python stdlib)."""
from math import isqrt

p = 8161
assert all(p % d for d in range(2, isqrt(p)+1))
for base, exponent, factors in ((3,1360,(2,5,17)),(5,680,(2,5,17))):
    assert exponent == (2**(4 if base == 3 else 3))*5*17
    assert pow(base, exponent, p) == 1
    assert all(pow(base, exponent//q, p) != 1 for q in factors)
    print(f"ord({base})={exponent}")
H = {pow(3,k,p) for k in range(1360)}
assert len(H)==1360 and 2 not in H and p-1 in H
assert pow(3,494,p)==5
assert pow(5,340,p)==p-1
K = {pow(5,k,p) for k in range(680)}
assert len(K)==680 and K.isdisjoint({3*x%p for x in K})
assert K|{3*x%p for x in K} == H
a = [0]*p
for b in (1,3):
    for k in range(680):
        a[b*pow(5,k,p)%p] = (-1)**k
assert all(a[(-r)%p]==a[r] for r in range(p))
assert a[0] == 0 and sum(x!=0 for x in a)==1360
assert all(a[(5*r)%p] == -a[r] for r in range(p))
# Five projected length-four equations (source Lemma 4.1).
equations = (
    (-4,5,2,-3),
    (4,1,-2,-3),
    (5,1,-3,-3),
    (2,-2,3,-3),
    (1,1,-1,-1),
)
def value(eq):
    tot=0
    for r in range(p):
        v=1
        for c in eq:
            v*=a[(c*r)%p]
        tot+=v
    return tot
vals = [value(eq) for eq in equations]
assert vals == [0,0,-1360,0,1360]
assert sum(vals) == 0
print("E1..E5:", vals, "Phi:",sum(vals))
# Residue tests for the positive-density Chebotarev family.
assert p%192 == 97
assert [pow(a, (p-1)//d, p) for a,d in ((3,6),(3,12),(5,12),(5,24),(2,6))] == [1,p-1,1,p-1,2903]
print("positive-density witness residue tests passed")
print("No H' containing 3 can have 5 nonsquare: 5=3^494=(3^247)^2.")
