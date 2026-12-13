"""Exact arithmetic companion: run without -O. Uses no floating point.

The proof gives the listed equalities algebraically. Here we certify every
strict comparison for the example, and check finite bookkeeping fixtures.
"""
from fractions import Fraction as F
from itertools import product
from math import isqrt

assert __debug__


class R:
    def __init__(self, x, y=None):
        if isinstance(x, R):
            self.a, self.b = x.a, x.b
        else:
            self.a, self.b = F(x), F(x if y is None else y)
        assert self.a <= self.b

    def __neg__(self):
        return R(-self.b, -self.a)

    def __add__(self, y):
        y = R(y)
        return R(self.a+y.a, self.b+y.b)

    __radd__ = __add__

    def __sub__(self, y):
        return self + (-R(y))

    def __rsub__(self, y):
        return y + (-self)

    def __mul__(self, y):
        y = R(y)
        t = (self.a*y.a, self.a*y.b, self.b*y.a, self.b*y.b)
        return R(min(t), max(t))

    __rmul__ = __mul__

    def __truediv__(self, y):
        y = R(y)
        assert y.a > 0
        return self * R(1/y.b, 1/y.a)

    def root(self):
        assert self.a > 0
        g = 10**45

        def lower(q):
            return isqrt((q.numerator*g*g)//q.denominator)

        return R(F(lower(self.a), g), F(lower(self.b)+1, g))


def diff2(p, q):
    u, v = p[0]-q[0], p[1]-q[1]
    return u*u + v*v


def corner(p, q, sign):
    u = diff2(p, q)
    k = ((1-u/4)/u).root()*sign
    return ((p[0]+q[0])/2-k*(p[1]-q[1]),
            (p[1]+q[1])/2+k*(p[0]-q[0]))


x = R(F(1, 4))
a = (1-x*x/4).root()
d = (2*a+(1-x*x).root())/3
D = (d*d+x*x).root()
k = (1-d*d)/(x*x)
assert F(984, 1000) < d.a <= d.b < 1 < D.a
assert F(1, 2) < k.a <= k.b < 1
assert (a-d).a > 0 and (2*d-a).a > 0
S = [(-x/2, -d/2), (x/2, -d/2), (4*D/10, -3*D/10), (4*D/10, 3*D/10)]
S += [(-p, -q) for p, q in S]
assert diff2(S[0], S[1]).b < diff2(S[2], S[3]).a
h = (1-(1+k)*(1+k)*x*x/4).root()-d/2
S += [(R(0), a-d/2), (k*x/2, h), (R(0), a-d/2-d), (-k*x/2, h)]
diam = {(u, u+4) for u in range(4)}
unit = {(0, 8), (1, 8), (0, 9), (1, 11)}
third = {(1, 4), (0, 5), (1, 9), (0, 11), (4, 10), (5, 10), (8, 10)}
for r in range(1, 4):
    j = len(S)
    S.append(corner(S[r], S[r+1], -1))
    u, v = r+4, (r+5) % 8
    S.append(corner(S[j], S[u], +1))
    S.append(corner(S[j], S[v], -1))
    unit.update(((r, j), (r+1, j), (j, j+1), (u, j+1), (j, j+2), (v, j+2)))
catalog = (diam, unit, third)
assert list(map(len, catalog)) == [4, 22, 7]
assert len(set.union(*catalog)) == 33
assert all(0 <= u < v < len(S) for u, v in set.union(*catalog))
short = 0
for j, p in enumerate(S):
    for i in range(j):
        z = diff2(S[i], p)
        assert z.a > 0
        for group, val in zip(catalog, (D*D, R(1), d*d)):
            if (i, j) in group:
                assert z.a <= val.b and z.b >= val.a
                break
        else:
            assert z.b < F(980, 1000)**2
            short += 1
assert len(S) == 21 and short == 177
print("fixture: n=21 top multiplicities 4 22 7; 177 unlisted distances < .980")

# Vacant flags; all debits doubled. For no junction a used end with a
# full mark and two slots used costs at least one degree loss.
no_junction = with_junction = 0
for b, rec in product(range(3), range(2)):
    for flags in product(range(3), repeat=2):  # none / half / full
        for used in product(range(2), repeat=2):
            m = sum(used)
            if rec and (b or m):
                continue
            if b == 2 and any(u and f for u, f in zip(used, flags)):
                continue
            loss = flags.count(2) if m == 2 else 0
            assert 2*(b+rec)+sum(flags) <= 2*(4-m)+loss
            no_junction += 1
for b in range(3):
    for used in product(range(2), repeat=2):
        m = sum(used)
        for marked in range(2):
            for halves in product(range(2), repeat=2):
                if marked and sum(halves):
                    continue
                loss = m + sum(h*u for h, u in zip(halves, used))
                if marked and b == 2:
                    loss += m
                assert 2*(b+1+marked)+sum(halves) <= 2*(4-m)+loss
                with_junction += 1
print("vacant accounting flags, without / with junction:", no_junction, with_junction)

# Count actual mutual flanks of the contact word, now allowing active legs.
paths = masks = leg_cases = 0
for length in range(8):
    for moves in product(((1, 0), (0, 1), (1, 1)), repeat=length):
        paths += 1
        s = l = 1
        cuts = {(s, l)}
        losses = set()
        for ds, dl in moves:
            if ds and dl:
                losses.update(((s+1, l), (s, l+1)))
            s += ds
            l += dl
            cuts.add((s, l))
        cant = {(0, 1), (1, 0), (s+1, l), (s, l+1)}
        for flags in product(range(2), repeat=4):
            if s == l == 1 and sum(flags) == 4:
                continue  # the opposite selected junctions excluded
            masks += 1
            unit_here = {z for z, f in zip(sorted(cant), flags) if f}
            long = cuts | unit_here | {(0, 0), (s+1, l+1)}
            Rw = [[] for _ in range(s+2)]
            Cl = [[] for _ in range(l+2)]
            for u, w in long:
                Rw[u].append(w)
                Cl[w].append(u)
            rows = {(u, w) for u, L in enumerate(Rw)
                    for w in (min(L)-1, max(L)+1)}
            cols = {(u, w) for w, L in enumerate(Cl)
                    for u in (min(L)-1, max(L)+1)}
            possible = rows & cols
            assert (cant-unit_here) | losses <= possible
            assert not (cant & losses)
            legs = possible & {(0, l+1), (s+1, 0)}
            if legs:
                assert len(legs) == 1 and s == l == 1
                leg_cases += 1
            assert len(possible) <= s+l-1+len(cant-unit_here)
print("occupied paths / corner masks / possible active leg:", paths, masks, leg_cases)
