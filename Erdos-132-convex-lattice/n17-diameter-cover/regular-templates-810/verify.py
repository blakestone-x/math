"""Finite checks for the six-vertex cap proof; Python 3, standard library only."""
from fractions import Fraction as F
from itertools import combinations, product
from math import comb

def step(i, j, n):
    x = (i - j) % n
    return min(x, n - x)

physical = [9, 1, 8, 0, 7, 14]
assert sorted(physical) == [0, 1, 7, 8, 9, 14]
assert [(physical[0] + j) % 15 for j in range(-1, 7)] == [
    physical[2], physical[0], 10, 11, 12, 13, physical[5], physical[3]]
assert 8*18 + 1 > comb(17, 2)
for n in (7, 9):
    h = (n - 1) // 2
    p = [i*h % n for i in range(6)]
    assert len(set(p)) == 6
    circular = [physical[i] for i in sorted(range(6), key=p.__getitem__)]
    assert circular == [9, 14, 0, 1, 7, 8]
    u, a, b, v = (p[i] for i in (2, 0, 5, 3))
    assert (u, a, b, v) == (n-1, 0, (n-5)//2, (n-3)//2)
    slopes = [F(step(i,j,n)+step(j,k,n),n) for i,j,k in [(u,a,b),(a,b,v)]]
    assert slopes[0] == slopes[1] <= F(1,3) # angles in units of pi
    known = {step(i,j,n) for i,j in combinations(p,2)}
    assert known == set(range(1,h+1))
    ab = step(a,b,n)
    smaller_old = sum(k<ab for k in known)
    # Four sub-AB labels by Altman's longest-side lemma. Add D.
    needed = len(known)+1+4-smaller_old
    assert needed == 8
    print(f"N={n}, star residues={p}, AB step={ab}, cap base angle={slopes[0]} pi")
    print(f"  known circular labels={sorted(known)}, below AB={smaller_old}; palette used={needed}")
    if n == 7:
        # In Z[w]/(w^7-1), evaluate P(z)=z^3+z^2-2z-1 at z=w+w^-1.
        # Its coefficients equal those of 1+w+...+w^6, zero at primitive w.
        coeff = [0]*7
        for e,f in enumerate((-1,-2,1,1)):
            for j in range(e+1): coeff[(2*j-e)%7] += f*comb(e,j)
        assert coeff == [1]*7
        # (1+z)^2 - (2+z) z^2 equals -P(z).
        linear = [1,1]
        expr = [0]*4
        for i,vv in enumerate(linear):
            for j,ww in enumerate(linear): expr[i+j] += vv*ww
        for i,vv in enumerate([2,1]): expr[i+2] -= vv
        assert expr == [-v for v in (-1,-2,1,1)]
        assert F(2,7) < F(1,3)       # z > 1
        print("  z^2 ((1+1/z)^2-(2+z)) = -P(z); P(w+1/w) equals Phi_7(w)")
    else:
        l,r = p[4],p[1]
        assert (l,a,b,r) == (7,0,2,4)
        assert (b-l)%n == r # mirror j -> b-j sends l to r
        assert all((y-x)%n == 2 for x,y in [(l,a),(a,b),(b,r)])
        assert F(4,9) < F(1,2)
        pairs = set(product((3,4), repeat=2))
        assert len(pairs) == 4 and sum(i==j for i,j in pairs) == 2
        print("  two far isolated sites: steps -2 and 4; four ordered radius pairs, two on one axis")
print("Both regular equal-turn templates excluded by the cap argument; unequal turns not tested.")
