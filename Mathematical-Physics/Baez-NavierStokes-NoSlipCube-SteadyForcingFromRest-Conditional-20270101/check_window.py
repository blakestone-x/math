"""Auxiliary checks for window.tex. Python standard library and SymPy 1.14.
These are algebraic checks and finite regression tests, not a PDE verifier.
"""
from fractions import Fraction as Q
from functools import lru_cache
from itertools import product
from math import isqrt
from pathlib import Path
from random import Random
import re
import sympy as sy

here = Path(__file__).resolve().parent


def exponents():
    d, h, E = Q(19, 20), -Q(3, 10), Q(3, 2)
    wall = [E+1-h/2-3*d, E+2+h/2-4*d, 2*E+h-3*d, 2*E-4*d+(2+h)/4]
    assert wall == [-Q(1, 5), -Q(9, 20), -Q(3, 20), -Q(3, 8)]
    assert max(wall) < -Q(1, 8)
    assert 3-Q(1, 8) < 3-Q(1, 10) < 2+d < 3*(1-Q(1, 200))
    # Velocity unit, time unit and lower lifetime in powers of N and nu.
    # sigma^2 = rho^(-1) nu^(-2) and dt = rho^2 / nu.
    rho = -Q(1, 3)
    sigma = -rho/2
    assert sigma == Q(1, 6)
    assert (2*rho-2*sigma, -1-2*(-1)) == (-1, 1)
    assert Q(3, 2)*rho-2*sigma+Q(1, 2) == -Q(1, 3)
    print("Four wall powers, size of the wall set and scaling margins verified.")


def energy():
    # An arbitrary first jet in time and second jet in space at the origin.
    # Substitute the three equations of motion and remove the divergence term.
    x = sy.symbols("x0:3")
    t = sy.Symbol("t")
    at = dict.fromkeys(x + (t,), sy.Integer(0))

    def fields(stem):
        rows = []
        for j in range(3):
            a = sy.symbols(f"{stem}_{j}_0:8")
            rows.append(a[0]+a[1]*t+sum(a[k+2]*z+a[k+5]*z**2/2
                                         for k, z in enumerate(x)))
        return rows

    v, b, g = map(fields, ["v", "b", "g"])
    u = [V+B for V, B in zip(v, b)]
    p = fields("p")[0]
    q = sum(z**2 for z in v)/2

    def dot(a, b):
        return sum(x*y for x, y in zip(a, b))

    def grad(f):
        return [f.diff(z) for z in x]

    def lap(f):
        return sum(f.diff(z, 2) for z in x)

    def div(a):
        return sum(f.diff(z) for f, z in zip(a, x))

    lhs = (q.diff(t)-lap(q)+sum(dot(grad(z), grad(z)) for z in v)
           +div([q*U+p*V for U, V in zip(u, v)]))
    rhs = dot([G-dot(u, grad(B)) for G, B in zip(g, b)], v)
    eq = [V.diff(t)-lap(V)+dot(u, grad(U))+p.diff(x[i])-g[i]
          for i, (V, U) in enumerate(zip(v, u))]
    discrepancy = lhs-rhs-dot(eq, v)-q*div(u)-p*div(v)
    assert sy.expand(discrepancy.subs(at)) == 0
    print("Corrected local energy identity verified on arbitrary relevant jets.")


def connected_test():
    # All subsets connected in a small 3D lattice. We choose face adjacency
    # here to test many distinct packings in a tiny box. The estimates in the
    # text use their own adjacency and hold for any fixed finite degree.
    grid = list(product(range(2), range(2), range(3)))
    full = (1 << len(grid))-1
    neighbor = [sum(1 << j for j, y in enumerate(grid)
                    if sum(abs(s-t) for s, t in zip(x, y)) <= 1) for x in grid]

    def expand(mask):
        return sum_union(neighbor[j] for j in range(len(grid)) if mask >> j & 1)

    def sum_union(masks):
        result = 0
        for m in masks:
            result |= m
        return result

    sets = []
    for S in range(1, full+1):
        a = S & -S
        while (b := expand(a) & S) != a:
            a = b
        if a == S:
            sets.append((S, expand(S)))
    # All collections, with disjoint one-neighborhoods as in Lemma 6.1.
    pack = []

    def enum(prev, start, occupied):
        pack.append((prev, occupied))
        for i in range(start, len(sets)):
            h = sets[i][1]
            if not (occupied & h):
                enum(prev + (i,), i+1, occupied | h)
    enum((), 0, 0)
    assert max(len(S) for S, _ in pack) >= 2
    scale = 10**24
    rng = Random(78645)

    @lru_cache(None)
    def cost(x):
        # Each local term is (sqrt(m)-sqrt(B+eta*s))_+^2.
        # Bracket it in a rational interval using exact integer square roots.
        lo, hi, true_mass, budgets = [], [], [], []
        for S, H in sets:
            m = sum(a*a for j, a in enumerate(x) if H >> j & 1)
            b = 12+3*S.bit_count()
            true_mass.append(m)
            budgets.append(b)
            if m <= b:
                l = h = 0
            else:
                r = isqrt(m*b*scale**2)
                h = (m+b)*scale-2*r
                l = max(0, h-2)
            lo.append(l)
            hi.append(h)
        zl = max(sum(lo[j] for j in S) for S, _ in pack)
        zh = max(sum(hi[j] for j in S) for S, _ in pack)
        for S, _ in pack:
            assert scale*sum(true_mass[j]-2*budgets[j] for j in S) <= 2*zl
        return isqrt(zl*scale), isqrt(zh*scale)+1

    pairs = 0
    for _ in range(48):
        x = tuple(rng.randrange(-10, 11) for _ in grid)
        for step in (1, 3, 9):
            y = tuple(z+rng.randint(-step, step) for z in x)
            lo, hi = cost(x)
            l, h = cost(y)
            diff = max(hi-l, h-lo)
            assert diff**2 <= scale**2 * sum((s-t)**2 for s, t in zip(x, y))
            pairs += 1
    print(f"Enumerated {len(sets)} connected sets and {len(pack)} disjoint collections.")
    print(f"Allowance and Lipschitz tests passed on {pairs} pairs with rational enclosures.")


def transcript():
    lean = (here / "Cells.lean").read_text(encoding="utf8")
    out = (here / "window-lean-run.txt").read_text(encoding="utf8")
    names = re.findall(r"^theorem (\w+)", lean, re.M)
    assert names == re.findall(r"^#print axioms (\w+)", lean, re.M)
    assert len(names) == 8
    for n in names:
        line = f"'CellSelection.{n}' depends on axioms: [propext, Classical.choice, Quot.sound]"
        assert line in out, n
    assert "sorryAx" not in out and "Exit 0" in out
    print("Eight theorem names matched the stored Lean transcript.")


if __name__ == "__main__":
    exponents()
    energy()
    connected_test()
    transcript()
