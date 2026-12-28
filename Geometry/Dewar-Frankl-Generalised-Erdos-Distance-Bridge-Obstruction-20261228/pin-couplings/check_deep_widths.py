"""Exact diagnostics for deep-widths.md. Standard library, assertions required."""

from fractions import Fraction as F
from itertools import product


def local_integrals():
    # Uniform Cartesian supports at depth k=2. A depth of 2 gives
    # one residue on that side, 0 gives all 25.
    p, k = 5, 2
    d = p**k
    rings = [range(0, d, p**i) for i in range(k+1)]
    shapes = list(product(range(k+1), repeat=2))
    changes = singularities = projected = 0
    for small, large in product(shapes, repeat=2):
        t = sum(small)-sum(large)
        if t <= 0:
            continue
        alpha = min(t, max(0, max(a-b for a, b in zip(small, large))))
        for z in ((0, 0), (1, 5), (10, 13)):
            for r, side in product(range(1, 5), (0, 1)):
                step = p**r
                # x is the pin with small support, y the wider output.
                # Enumerate expanding lifts satisfying integrality.
                i, j = side, 1-side
                unit = 2
                lifted = range(z[i] % step, d*step, step)
                n1 = sum(x % d in rings[small[i]] and
                         (x+unit*((z[i]-x)//step)) % d in rings[large[i]]
                         for x in lifted)
                n2 = sum((x+step*pow(unit, -1, d)*(z[j]-x)) % d in rings[large[j]]
                         for x in rings[small[j]])
                weight = F(n1*n2, step*len(rings[small[i]])*len(rings[small[j]]))
                assert weight <= F(p**min(r, alpha), step)
                changes += 1
            # Reverse the width order. A unit with v_p(1-u)=j
            # has an inverse with the same valuation.
            for j in range(1, 4):
                u = 1+p**j
                units = (u, pow(u, -1, d))
                weight = F(1)
                for i in range(2):
                    count = sum((x+units[i]*(z[i]-x)) % d in rings[small[i]]
                                for x in rings[large[i]])
                    weight *= F(count, len(rings[large[i]]))
                loss = max(0, t-2*j, alpha-j)
                assert weight <= F(1, p**loss)
                projected += int(loss > max(0, t-2*j))
                singularities += 1
    assert projected
    print("changes", changes, "singularities", singularities,
          "strictly sharper projected bounds", projected)


def factor_tests():
    # A perfect eighth power allows rational tests of the factors
    # at quarter-integer width exponents. The inequalities (3)
    # are for large real p and need no primality in this step.
    p = 2**4096

    def power(u):
        n = F(4096)*u
        assert n.denominator == 1
        return F(2)**int(n)

    def check(t, alpha, beta):
        bound = int(t)+2
        inc = [power(min(i, alpha)) for i in range(bound)]
        dec = [power(-max(0, t-2*i, beta-i)) for i in range(bound)]
        assert inc[-1] == power(alpha) and dec[-1] == 1
        assert inc == sorted(inc) and dec == sorted(dec)

        def weighted(seq, s):
            return sum((seq[i]-seq[i-1])*power(-s*i) for i in range(1, bound))

        half, one = F(1, 2), F(1)
        fhalf = 1+3*weighted(inc, half)
        fzero = 1+3*weighted(inc, one)
        ghalf = dec[0]+weighted(dec, half)
        gone = dec[0]+weighted(dec, one)
        assert fhalf*gone <= power(-t/8)
        assert fzero <= power(t/256)
        assert ghalf <= power(-t/8)

    cases = 0
    for t in [F(i, 4) for i in (1, 2, 3, 4, 5, 6, 7, 8, 9, 12, 18, 24, 32)]:
        if t <= 2:
            check(t, min(t, 1), 0)
            cases += 1
        if t <= F(7, 4):
            check(t, t, 0)
            cases += 1
        for step in range(int(4*t)+1):
            alpha = F(step, 4)
            check(t, alpha, alpha)
            cases += 1
    print("local factor triples", cases)
    # t=2, no projection information. The r=2 and j=1
    # terms alone give a lower bound tending to one.
    for p in (5, 13, 17, 29):
        term = F(p*p-p, p)*(1-F(1, p*p))/p
        assert F(3, 4) < term < 1
    print("unprojected order-two obstruction", 4)


if __name__ == "__main__":
    local_integrals()
    factor_tests()
