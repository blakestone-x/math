"""Exact supplementary checks for the linear cut-arc theorem."""
from fractions import Fraction as F
from itertools import combinations, product


def check_formula():
    # Three consecutive points on a rotation orbit; test both orders,
    # incl. obtuse steps, swapped radii, and arbitrary pin bearings.
    cs = []
    for i in range(1, 7):
        for j in range(1, 7):
            cs.append((F(i*i-j*j, i*i+j*j), F(2*i*j, i*i+j*j)))
    tests = 0
    for (c, t), (p, q), (u, v) in product(cs, cs, ((1, 2), (2, 1), (3, 3))):
        base = u*u+v*v
        d = base-2*u*v*p
        a = base-2*u*v*(c*p+t*q)
        b = base-2*u*v*(c*p-t*q)
        for dm, dp in ((a,b), (b,a)):
            m = (dm+dp-2*c*d)/(2*(1-c))
            e = (m-d)**2+((dm-dp)/(2*t))**2
            assert (m, e) == (base, 4*u*u*v*v)
            tests += 1
    print("radius identities", tests)


def check_passes():
    # Model a pair facing forward to their right. Pins are at 0 and
    # 1 and their rank lists run over sites 1..R, 2..R+1.
    R = 8
    s = 1
    words = list(combinations(range(1, R+s+1), R))
    tests = 0

    def keys(w, start, spoiled):
        idx = dict(zip(w, range(start, start+R)))
        return {r:idx[r] for r in range(2, R)
                if all(z in idx for z in (r-1, r, r+1))
                and idx[r] not in spoiled}

    for b in range(4):
        for steps in combinations(range(R+1), b):
            spoiled = {z for j in steps for z in (j,j+1) if 1 <= z <= R}
            d = len(spoiled)
            assert d <= 2*b
            for w0,w1 in product(words, repeat=2):
                a = keys(w0, 1, spoiled)
                z = keys(w1, 2, spoiled)
                assert min(len(a),len(z)) >= R-2-3*s-d
                both = set(a) & set(z)
                left, right = ({w[r] for r in both} for w in (a,z))
                assert len(both) >= R-2-6*s-2*d
                assert len(left) == len(right) == len(both)
                assert len(left | right) <= R-d
                if not left & right:
                    assert 2*(R-2-6*s-2*d) <= R-d
                tests += 1
    print("two-pass rank lists", tests)


def check_constants():
    for s in range(1001):
        for N in (51*s+10,51*s+11):
            assert N-1 >= 27*s
            assert 4*(N-1) <= 5*(N-1-4*s)
            assert 2*(N-1) <= 3*(N-1-9*s)
            assert 8*(N-1) <= 9*(N-1-3*s)
            assert 2*(N//2) > 8+51*s
    for S in range(2,1001):
        for K in (52*S,52*S+1):
            R = (K-S-1)//2
            M = 2*K-S
            assert K-S-1 >= 51*(S-1)+10
            assert 2*(R-2) >= 51*S-6
            assert R-2 > max(15*(S-1)+12, 15*S+6)
            assert 2*(2*K+1) < 3*M
    print("threshold pairs", 2*1001 + 2*999)


def check_subgroups():
    tests = 0
    for n in range(2,14):
        for mask in range(1, 1 << n):
            x = {i for i in range(n) if mask >> i & 1}
            g = {(i-j)%n for i in x for j in x}
            if 2*len(g) < 3*len(x):
                assert n%len(g) == 0
                assert g == set(range(0,n,n//len(g)))
                tests += 1
    print("strict small-difference sets", tests)


if __name__ == "__main__":
    check_formula()
    check_passes()
    check_constants()
    check_subgroups()
