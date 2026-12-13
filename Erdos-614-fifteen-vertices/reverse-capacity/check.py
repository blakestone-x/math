"""Exact diagnostics for Using the capacity of the reversed prefix.

Python 3.10+, no third-party modules. The analytic proof is independent of the
finite enumeration. The log enclosures certify the printed decimal bounds.
"""
from collections import Counter, defaultdict
from fractions import Fraction as Q
from functools import cache
from itertools import combinations, product
from math import comb, isqrt, gcd


def positive(x):
    return max(0, x)


def constants():
    r = [5, 5, -20, -40, 15, 65, 49, 16, 2]

    def shift(c):
        return [sum(comb(i, j)*r[i]*c**(i-j) for i in range(j, 9))
                for j in range(9)]

    b = shift(Q(2, 5))
    assert min(b[2:]) > 0 and b[2:4] == [Q(163844, 15625), Q(519384, 3125)]
    b = shift(Q(1, 2))
    assert b[:3] == [Q(175, 128), -Q(49, 8), Q(1297, 16)]
    assert min(b[2:]) > 0 and b[1]**2 < 4*b[0]*b[2]
    # Compare the cleared polynomial (degree <=8) at nine points.
    for w in range(1, 10):
        a = w*w+2*w
        u = Q(w**3*(2*w**3+12*w*w+25*w+20), 10*(w+1))
        assert 10*(w+1)*a*(u-(a-Q(1, a))/2) == shift(w)[0]

    def bracket(w):
        a = w*w+2*w
        z = (a-1)/(a+1)
        assert 0 < z < 1
        ell = 24
        # Q(a) in the paper uses half of log(a).
        lower = sum(z**(2*i+1)/(2*i+1) for i in range(ell))
        error = z**(2*ell+1)/((2*ell+1)*(1-z*z))
        top = (w*w + 2*w**3 + 4*w**4/3 + 4*w**5/15
               - (a*a-1)/4 + (a-1) - lower)
        return a, (top-error)/a, top/a

    lo, _, h_upper = bracket(Q("0.8267992857184"))
    hi, h_lower, _ = bracket(Q("0.8267992857185"))
    assert h_upper < 1 < h_lower
    assert Q("2.3371956303") < lo < hi < Q("2.3371956304")
    assert Q("1.7114527975") < 4/hi < 4/lo < Q("1.7114527977")
    assert hi**3 < Q(15, 4)**2
    assert Q(3, 2)*8/(3*lo) == 4/lo
    assert Q(1)-Q(1, 5*3) == Q(14, 15)
    assert Q(1)-Q(2, 5*3) == Q(13, 15)
    print("Convexity polynomial verified by two shifts and interpolation")
    print("24 log terms: 2.3371956303 < rho < 2.3371956304")
    print("1.7114527975 < 4/rho < 1.7114527977")


def penalty(y):
    return positive(y-1)**2/(2*y) if y else 0


@cache
def root_bounds(a):
    d = 10**18
    k = isqrt(a.numerator*d*d//a.denominator)
    lo = Q(k, d)
    return lo, lo if lo*lo == a else Q(k+1, d)


@cache
def value_bounds(x, y):
    if x*x <= y:
        z = (x*x+y)/2-penalty(y)
        return z, z
    return tuple(x*s-penalty(y) for s in root_bounds(y))


def scores():
    # Check Psi against the transitive sum of the concave minorant.
    total = equal = 0
    for m in range(2, 7):
        edges = list(combinations(range(m), 2))
        count = Counter()
        for mask in range(1 << len(edges)):
            indegrees = [0]*m
            for b, endpoints in enumerate(edges):
                indegrees[endpoints[(mask >> b) & 1]] += 1
            count[tuple(sorted(indegrees))] += 1
        total += sum(count.values())
        for t in (1, 2, 3):
            a = Q(m-1, t)
            upper_w = root_bounds(1+a)[1]-1
            costs = []
            bound = 0
            for i in range(m):
                x, y = Q(i, t), a-Q(i, t)
                costs.append(value_bounds(x, y)[0])
                if (1+x/2)**2 <= 1+a:
                    # wx - w^2/2 + y/2 = (x+1)w - x/2.
                    bound += (x+1)*upper_w-x/2-penalty(y)
                else:
                    bound += x*root_bounds(y)[1]-penalty(y)
            for seq, mult in count.items():
                left = sum(costs[i] for i in seq)
                assert left >= bound, (m, t, seq, left-bound)
                equal += mult*(left == bound)
    print("Complete tournaments:", total, "tested at t=1,2,3; exact ties:", equal)


def distributions(k, cap):
    if k == 0:
        yield ()
    else:
        for v in range(cap+1):
            for rest in distributions(k-1, cap-v):
                yield (v,)+rest


@cache
def test_side(degrees, n_right, t):
    # The degrees are incoming. Try every outgoing list within capacity.
    s, rev = Q(len(degrees), t*t), Q(n_right, t*t)
    bound = t*t*(rev+positive(1-rev)**2/2)+Q(sum(degrees), 2*t*t)
    n = 0
    for outs in distributions(len(degrees), t**3):
        Y = [Q(o, t) for o in outs]
        charge = sum(penalty(y) for y in Y)
        assert (sum(value_bounds(Q(i, t), y)[1] for i, y in zip(degrees, Y))
                + charge <= bound)
        assert t*t*positive(1-s)**2/2 <= t*t-sum(Y)+charge
        n += 1
    return n


def incidence():
    all_matrices = valid = cases = 0
    for m, n in product(range(5), repeat=2):
        for bits in range(1 << (m*n)):
            all_matrices += 1
            rows = [(bits >> (i*n)) & ((1 << n)-1) for i in range(m)]
            if any((x & y).bit_count() >= 2 for x, y in combinations(rows, 2)):
                continue
            valid += 1
            d1 = tuple(sorted(x.bit_count() for x in rows))
            d2 = tuple(sorted(sum((x >> j) & 1 for x in rows) for j in range(n)))
            for t in (1, 2):
                cases += test_side(d1, n, t) * test_side(d2, m, t)
    print("Binary incidence matrices:", all_matrices, "quadrilateral-free:", valid)
    print("Two-sided outgoing assignments covered by degree-list reuse:", cases)


def model(q):
    # Vertex labels are integers in four disjoint namespaces.
    m, k, r = 2*q-1, q-1, 2*q*q
    U = range(r)

    def move(u, j, sign=1):
        b, rem = divmod(u, q*q)
        x, y = divmod(rem, q)
        return ((b ^ (j >= q))*q*q + ((x+sign*j) % q)*q
                + (y+sign*j*j) % q)

    plus = [[move(u, j) for u in U] for j in range(m)]
    minus = [[move(u, j, -1) for u in U] for j in range(m)]
    assert all(len({plus[j][u] for j in range(m)}) == m for u in U)
    for j in range(m):
        assert all(minus[j][plus[j][u]] == u for u in U)

    # Each prefix pair is indexed by (reverse flag, position, left start).
    # Build the incidences from edge groups, not prescribed degree lists.
    neighbors = defaultdict(lambda: [set() for _ in U])
    groups = 0
    for i in range(m):
        for step in range(1, k+1):
            j = (i+step) % m
            seen = set()
            for x, y in product(U, repeat=2):
                c, v = plus[j][x], plus[i][y]
                assert (c, v) not in seen
                seen.add((c, v))
                neighbors[False, j, x][y].add(v)
                neighbors[True, i, y][x].add(c)
                groups += 1
            assert len(seen) == r*r
    assert len(neighbors) == 2*m*r
    for rows in neighbors.values():
        col = Counter()
        pairs = set()
        for row in rows:
            assert len(row) == k
            col.update(row)
            for pair in combinations(sorted(row), 2):
                assert pair not in pairs
                pairs.add(pair)
        assert len(col) == r and set(col.values()) == {k}

    # The forward and reverse classes identify each oriented branch.
    for j in range(m):
        assert len({(minus[j][c], minus[j][v]) for c, v in product(U, repeat=2)}) == r*r
        # Negative control: b would be constant at fixed x,j in a graph.
        assert len({plus[j][y] for y in U}) == r > 1
    S, E, d0 = 4*m*r*r, 4*groups, (k+2)*r
    P = 4*m*r*d0
    loss = groups*(3+Q(4, m))
    assert E == k*S and E+2*S == P
    assert groups*(2+Q(8, m-1)) == P//2
    assert 2*loss/P == Q(3, 2)-(2+Q(1, m))/(k+2)
    assert 3*P//4-loss == S*(1+Q(1, 2*m))

    M = (2*d0**5+4*r-1)//(4*r)
    while gcd(M, 6) > 1:
        M += 1
    H = d0**3//m
    n = 4*M*r
    assert H < M and m*H <= d0**3 and n >= 2*d0**5
    for u, v in combinations(range(4), 2):
        assert gcd(v-u, M) == 1
    assert 0 <= n*d0**4-P*M*H < n*m*d0
    print("Abstract q =", q, "class pairs:", len(neighbors),
          "groups:", groups, "2L/P:", 2*loss/P, "overlap test fails as expected")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Enable assertions")
    constants()
    scores()
    incidence()
    for prime in (3, 5, 7):
        model(prime)
