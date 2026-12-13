"""Independent valuation audit via literal one/two-target substitutions."""
from itertools import permutations, combinations
from fractions import Fraction as F
from math import factorial


def check(k):
    n = k+2
    s1 = s2 = mixed = nt = 0
    one = two = 0
    masks = list(combinations(range(n), 2))
    for pi in permutations(range(n)):
        for y, z in masks:
            nt += 1
            X = tuple(i for i in range(n) if i not in (y, z))
            Y = tuple(sorted(X, key=pi.__getitem__))

            def occurs(i, u, j=None, v=None):
                def a(r):
                    return u if r == i else v if r == j else r
                return all(a(r) < a(s) for r, s in zip(X, X[1:])) and all(
                    pi[a(r)] < pi[a(s)] for r, s in zip(Y, Y[1:]))

            ty = {i for i in X if occurs(i, y)}
            tz = {i for i in X if occurs(i, z)}
            s1 += len(ty)
            s2 += len(ty)**2
            mixed += len(ty) * len(tz)
            one += len(ty & tz)
            # Cost 2, two selected sources: exactly one selected adjacency.
            for i, j in combinations(X, 2):
                if (X.index(j)-X.index(i) == 1) == (abs(Y.index(i)-Y.index(j)) == 1):
                    continue
                # Count nonidentity allowed choices at a fixed assignment of slots.
                # Activity follows with two such choices. Distinct assignments
                # cannot work together due to the nonadjacent axis.
                ca = (i in ty)+(j in tz)+occurs(i, y, j, z)
                cb = (i in tz)+(j in ty)+occurs(i, z, j, y)
                assert min(ca,cb) < 2
                two += (max(ca,cb)==2)
    d = ((k+1)*(k+2))**2
    assert nt == factorial(n)*len(masks)
    assert F(s1,nt)==F(4*k,(k+1)**2)
    assert F(s2,nt)==F(4*k,(k+1)**2)+F(4*(k-1),k*(k+1)**2)
    assert F(mixed,nt)==(36*k+k*(k-1)*(4+F(2,k))**2)/d
    assert F(one,nt)==F(36*k,d)
    assert F(two,nt)==F(48*(k-1)*(k-2),k*d)
    print(k, nt, s1, s2, mixed, one, two)
    return nt

print("k / states / T_y / T_y^2 / T_y T_z / cost-2 three-way (one / two sources)")
print("total",sum(check(k) for k in range(1,6)))
