"""Exact diagnostics: no floating point and no geometric sampling."""
from fractions import Fraction as F
from itertools import product


def corner():
    # a^2=A/B, b_*^2=C/E. The cleared mixed identity is a polynomial
    # of degree at most 8; nine distinct rational arguments suffice.
    for j in range(1,10):
        D = 1+F(j,40)
        s = D-1
        A, B, C, E = s*s,12*D-s*s,2-D,2+D
        assert 0 < A/B < C/E and s+D*C/E < 1
        assert 4*A*B*C*E-(s*(A*E+B*C)+2*D*A*C)**2 == 16*s**4*(5-6*s*s)
        # The cleared lower-bound identity has degree <= 4.
        assert 3*D**2*(D+1)**2-16*D**2+4 == s*(3*D**3+9*D**2-4*D-4)


def words(h):
    rows, injections = 0,0
    for v in product((-2,-1,0,1,2),repeat=h):
        r = v.count(2)
        L = sum(max(0,1-x) for x in v)
        assert sum(v) == h+r-L
        if all(v[(i+1)%h] == 0 for i,x in enumerate(v) if x == 2):
            assert L >= r
            injections += 1
        rows += 1
    return rows,injections


def ledger():
    count = 0
    for h in range(7,16,2):
        for j in range(1,h+1):
            for k in range(j):
                for kd in range(k+1):
                    for u0 in range(j-k):
                        for u1 in range(j-k-u0):
                            for u2 in range(j-k-u0-u1):
                                t = u0+u1+u2
                                q = j-k-t
                                assert q >= 1
                                # Cancel the common r-L and all singles.
                                lhs = kd+h+u1+2*u2-(h+j+t)
                                rhs = -(k-kd)-2*u0-u1-q
                                assert lhs == rhs
                                count += 1
    return count


if __name__ == "__main__":
    corner()
    print("PASS: rational polynomial identities at nine points")
    print("PASS: h=7 slot words, including injective losses:", words(7))
    print("PASS: reduced deficit rows:", ledger())
