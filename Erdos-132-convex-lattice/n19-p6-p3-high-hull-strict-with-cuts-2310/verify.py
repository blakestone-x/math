"""2310 strict scalar, count and cycle-order checks. Python 3."""
from fractions import Fraction as F
from itertools import permutations

if not __debug__:
    raise RuntimeError("Assertions required")

U = F(28, 25)
assert 159*327 > 228**2 and F(1325-228, 1568) < F(7, 10)
assert (14*(U-1))**2 < 3
assert (16*(U-1)/U)**2 < 3
assert U/(U-1)*(1-U*(U-1)/4) > 9
print("scalar margins: pass")

initial, final = set(), set()
for r in (1, 2):
    for c in range(2*r, 11):
        for i in range(11-c):
            b = 10-i
            unit = (7-2*r)+4*r+c-r+2*(b-c)
            if unit < 20:
                continue
            assert i <= 3
            for eps in (0, 1):
                for k in range(1, b+1):
                    for q in range(b-c+1):
                        if eps+q+b-k+3*i+(i==3) < 20:
                            continue
                        assert i >= 2 and b <= 8
                        if k == 1:  # no cut can fit in one such path
                            continue
                        assert (unit,r,c,i,b) == (20,1,2,3,7)
                        initial.add((eps,k,q))
                        if eps and q > 4:
                            continue  # F(m) < m at the short pivot
                        final.add((eps,k,q))
print("epsilon k q before", sorted(initial))
print("epsilon k q after", sorted(final))
assert final == {(0,2,5),(1,2,4)}

# Place the four named junctions in cyclic order, with contiguous
# pairs 2,4 and 3,5. There are three further distinct sites.
cases = 0
for tail in permutations([4,3,5,'a','b','c']):
    row = (2,)+tail
    if row[1] != 4 or row.index(5) != row.index(3)+1:
        continue
    edges = set(zip(row,row[1:]+row[:1]))
    edges -= {(2,4),(3,5)}
    assert len(edges) == 5
    x = 4
    for step in range(1,7):
        x = dict(edges)[x]
        if x == 3:
            break
    assert x == 3 and step+2 <= 8
    cases += 1
assert cases == 24
print("directed cycle placements checked", cases)
