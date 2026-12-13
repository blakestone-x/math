"""Rational finite checks for the critical profile theorem.

Finite tents test integration by parts and shifts exactly; finite
interpolants test inverse and variation identities. None verifies a
Gaussian limit or singularity of a continuum measure.
"""
from fractions import Fraction as F
from itertools import product


def ramp(x):
    return max(x, F(0))


def tent(x, b):
    # E[(bZ-|x|)_+] for Z uniform on {-1,1}.
    return ramp(b-abs(x))/2


def convolution():
    tests = discrepancy = 0
    gamma = F(1, 2)
    sites = [F(-5, 3), F(-1, 2), F(0), F(7, 5)]
    for jumps in product((F(0), F(1, 3), F(1)), repeat=len(sites)):
        # dmu=gamma dx+dB; B is bounded, right continuous, a step function.
        def B(x):
            return sum((j for y, j in zip(sites, jumps) if y <= x), F(0))
        D = sum(jumps)
        for b in (F(1, 2), F(1), F(5, 2)):
            for i in range(-12, 13):
                r = i*F(1, 5)
                cuts = sorted({F(0), b} |
                              {abs(y-r) for y in sites if abs(y-r) <= b})
                val = sum((h-l)*(B(r+(l+h)/2)-B(r-(l+h)/2))/2
                          for l, h in zip(cuts, cuts[1:]))
                direct = sum(tent(r-y, b)*j for y, j in zip(sites, jumps))
                assert val == direct
                tests += 1
                lo, hi = r-F(2, 3), r+F(3, 2)
                edges = sorted({lo, hi} |
                               {y+a for y in sites for a in (-b, F(0), b)
                                if lo <= y+a <= hi})
                area = sum(j*(v-u)*(tent(u-y, b)+tent(v-y, b))/2
                           for u, v in zip(edges, edges[1:])
                           for y, j in zip(sites, jumps))
                assert 0 <= area <= D*b*b/2
                discrepancy += 1
    print("whole-line tent integrations:", tests,
          "interval discrepancy tests:", discrepancy)


def algebra():
    changes = taper = 0
    for d in (1, 2, 3, 5, 9):
        gamma = F(1, d+1)
        a = gamma/2
        for r in (F(2), F(12), F(77)):
            for A in (F(1, 7), F(2, 5)):
                for i in range(-4, 5):
                    # Force 1+/-Aw to be a perfect 1/a power.
                    q = (1+F(i, 1000))**(2*(d+1))
                    assert F(1, 2) <= q <= F(3, 2)
                    shifted = r/(1+F(i, 1000))
                    derivative = A*a*shifted/q
                    assert A*a*shifted/derivative == q
                    assert abs(shifted-r) == abs(r*F(i, 1000)/(1+F(i, 1000)))
                    changes += 1
        M = F(2, gamma)
        for H in (F(-2), F(-1), F(0), F(1), F(2)):
            for k in range(2, 40):
                t = M*k
                for excess in (F(0), F(1, 13), F(2)):
                    slope = -gamma-H/t+excess
                    transformed = (1-M/t)*slope+M*H/t**2
                    assert transformed+gamma == (
                        (M*gamma-H)/t+2*M*H/t**2+(1-M/t)*excess)
                    assert transformed+gamma >= 0
                    assert a*t*(gamma+slope+H/t) == a*t*excess
                    taper += 1
    print("Jacobian identities:", changes, "signed taper jets:", taper)


def inverse():
    # Piecewise constant prices on a rational mesh realize atomic laws.
    recovered = flat = bounds = 0
    for d in (1, 2, 4):
        a = F(1, 2*(d+1))
        a0 = F(d, d+1)
        for start in (100, 160):
            for den in (2, 5, 11):
                grid = [F(start)+F(i, den) for i in range(2*den+1)]
                ranks = [a0/(a*r)**(2*(d+1)) for r in grid]
                G = [(a*r)**2+a*r*F(3, 4) for r in grid]
                # Truncate the test at the last cell, keeping its remaining
                # rank as an atom. Total weighted mass then equals ranks[0].
                atoms = [(1/g, (v-w)*g)
                         for v, w, g in zip(ranks, ranks[1:]+[F(0)], G)]
                assert sum(p for t, p in atoms) < 1
                def m(t):
                    return sum((x*p for x, p in atoms if x <= t), F(0))
                for i, (t, p) in enumerate(atoms):
                    assert m(t) == ranks[i]
                    for q in (F(1), F(1, 2), F(1, 9)):
                        v = ranks[i]-(1-q)*t*p
                        inv = min(x for x, _ in atoms if m(x) >= v)
                        assert inv == t
                        recovered += 1
                    if i:
                        assert m((t+atoms[i-1][0])/2) == ranks[i]
                        flat += 1
                # Compare the step and three strictly increasing interpolants.
                # These are finite analogues, not singularity tests.
                for increments in ((1, 1, 1, 1), (9, 1, 1, 9), (1, 2, 6, 1)):
                    J = [F(sum(increments[:i]), sum(increments))
                         for i in range(5)]
                    integ = F(0)
                    for i in range(len(G)-1):
                        vals = [G[i]+q*(G[i+1]-G[i]) for q in J]
                        assert all(u < v for u, v in zip(vals, vals[1:]))
                        integ += sum(((u+v)/2-G[i])*F(1, 4*den)
                                     for u, v in zip(vals, vals[1:]))
                    assert 0 <= integ <= (G[-1]-G[0])/den
                    bounds += 1
    print("weighted quantile inversions:", recovered, "plateaux:", flat,
          "mesh variation bounds:", bounds)


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Enable assertions")
    algebra()
    convolution()
    inverse()
    print("PASS: finite identities only")
