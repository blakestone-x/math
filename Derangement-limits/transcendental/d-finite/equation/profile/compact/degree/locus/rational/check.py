"""Projective local tests and a height sieve for quadratic filters."""

from collections import Counter
from fractions import Fraction
from hashlib import sha256
from math import factorial, gcd, prod
from pathlib import Path
import sys

from flint import fmpz, fmpz_poly as Z, nmod_poly as F

if not __debug__:
    raise RuntimeError("Enable assertions.")

BASE = Path(__file__).resolve().parent
PRIMES = (149, 151, 157, 163, 173, 181)
DIGEST = "4bda612cab612605ea57b12d14ae2ed195e26c1561c4ac66312fce56982d4688"
P = 1000000009
T = Z([0, 1])


def inputs(path):
    global Q, A, G, RAD
    raw = Path(path).read_bytes()
    assert sha256(raw).hexdigest() == DIGEST
    Q = [Z(list(map(fmpz, row.split(",")))) for row in raw.decode().splitlines()]
    assert len(Q) == 28 and all(h.degree() == 603 for h in Q)
    A = Z([h[603] for h in Q])
    factors = A.factor()[1]
    RAD = prod(f for f, m in factors)
    assert RAD.degree() == 20
    assert sorted((int(-u[0]), int(u[1]), m) for u, m in factors if u.degree() == 1) == [
        (-1, 1, 4), (1, 1, 2), (1, 4, 2)]
    for u, m in factors:
        for j in range(m):
            assert Z([h[603 - j] for h in Q]) % u**(m - j) == 0
    lam = (2*T - 9)*(T - 2)*prod(T - i for i in range(8))
    G, r = divmod(Q[0], lam)
    assert not r and G.degree() == 593
    S = [h(T - 1) for h in Q]
    mu = 384*(2*T-135)*(2*T-137)**2*(2*T-139)*prod(T-i for i in range(65, 71))
    assert S[-1] == G*mu
    prim = red(Q[0], P)
    for h in Q[1:]:
        prim = prim.gcd(red(h, P))
    assert red(Q[0], P).degree() == 603 and prim == 1
    assert red(G, P).gcd(red(S[0], P)) == 1
    for u, v in zip(Q + [Z()], [Z()] + S):
        assert not (S[0]*u - Q[1]*v) % G
    print("operator", DIGEST)
    print("29 exact adjacent congruences and all leading orders checked")


def red(u, p):
    return F([int(a) % p for a in u], p)


def initial(L, d, y, m, p):
    # Coefficients of u^(m-j) v^j, reversed t-coordinate v at infinity.
    co = []
    for j in range(m + 1):
        a = F([int(h[d - j]) for h in L], p)
        for _ in range(m - j):
            assert not a(y)
            a = a.derivative()
        co.append(int(a(y))*pow(factorial(m - j), -1, p) % p)
    H = F(co, p)
    assert H[0] and H.degree() == m and H.gcd(H.derivative()) == 1


def setup(p):
    global q, s, r, X, g, gs, symbol
    assert fmpz(p).is_prime()
    X = red(T, p)
    q = [red(h, p) for h in Q]
    s = [h(X - 1) for h in q]
    r = [h(X - 1) for h in s]
    g = red(G, p)
    gs = g(X - 1)
    assert g.degree() == 593 and g.gcd(s[0]) == 1
    symbol = red(A, p)
    rad = red(RAD, p)
    assert symbol.degree() == 27 and symbol[0]
    assert rad.degree() == 20 and rad.gcd(rad.derivative()) == 1
    for a, m in symbol.roots():
        initial(q, 603, a, m, p)


def slice_minor(f, h, n, d, var):
    # f and h are coefficient lists of q(t,z), q(t-1,z) in the z variable.
    if not d:  # diagonal
        out = [0*f[0] for _ in range(55)]
        for i in range(28):
            for j in range(28):
                out[i+j] += (j+1-i)*f[i]*h[j]
        return out
    # The fixed root is n/d. Scale each evaluation of the degree-28 forms by d^28.
    u = sum(c*n**i*d**(28-i) for i, c in enumerate(f))
    v = sum(c*n**(i+1)*d**(27-i) for i, c in enumerate(h))
    numer = [u*a-v*b for a, b in zip([0*f[0]]+h, f+[0*f[0]])]
    out = []
    z = 0*f[0]
    for a in reversed(numer[1:]):
        z, rem = divmod(a+n*z, 0*var+d)
        assert not rem
        out.append(z)
    assert numer[0] == -n*z
    return out[::-1]


def jets(k):
    # 2^603 q(k/2+w,z) through w^3, computed by Horner in w.
    out = []
    for h in Q:
        C = [fmpz(0)] * 4
        for j in range(603, -1, -1):
            C = [k*C[0]+(h[j] << (603-j))] + [k*C[i]+2*C[i-1] for i in range(1, 4)]
        out.append(Z(C))
    return out


def edges(V, p, rev):
    # First nonzero u-coefficient in each w^i coefficient, i up to a unit.
    if rev:
        V = V[::-1]
    data = []
    for i in range(4):
        j = next(j for j, a in enumerate(V) if a[i])
        c = int(V[j][i] % p)
        assert c
        data.append((j, c))
        if j == 0:
            break
    assert data[-1][0] == 0 and data[0][0] > 0
    forms = {}
    for i, (j, _) in enumerate(data):
        for k in range(i + 1, len(data)):
            w = Fraction(j-data[k][0], k-i)
            if w <= 0:
                continue
            weights = [a + b*w for b, (a, _) in enumerate(data)]
            if weights[i] == min(weights):
                forms[w] = F([c if weights[b] == weights[i] else 0
                              for b, (_, c) in enumerate(data)], p)
    return forms


def endpoint(L, rev, n, d, p, cache):
    a = L[-1] if rev else L[0]
    poly = a.gcd(a(X - 1))
    roots = sorted((2*int(c)%p, m) for c, m in poly.roots())
    assert poly.degree() == sum(m for k, m in roots)
    shared = []
    for k, _ in roots:
        both = []
        for j in (k, k - 2):
            assert g(j*pow(2, -1, p) % p)
            if j not in cache:
                cache[j] = jets(j)
            if j-2 not in cache:
                cache[j-2] = jets(j-2)
            V = slice_minor(cache[j], cache[j-2], n, d, T)
            both.append(edges(V, p, rev))
        for w in sorted(both[0].keys() & both[1].keys()):
            z = both[0][w].gcd(both[1][w])
            assert z == X**z.degree()
            shared.append((k, str(w)))
    print("  endpoint", "inf" if rev else "0", "twice centers", roots,
          "common slopes", shared)


def pencils():
    cache = {}
    for n, d, m, p in [(1, 1, 2, 163), (1, 4, 2, 173),
                        (-1, 1, 4, 269), (0, 0, 0, 193)]:
        setup(p)
        D = 613 - m
        L = []
        for h in slice_minor(q, s, n, d, X):
            a, rem = divmod(h, g)
            assert not rem and a.degree() <= D
            L.append(a)
        top = F([int(a[D]) for a in L], p)
        expected = symbol if d else symbol**2
        assert top[0] and top.degree() == len(L)-1
        assert top*expected[0] == expected*top[0]
        for y, b in top.roots():
            initial(L, D, y, b, p)
        shifted = [h(X - 1) for h in L]
        for y in range(1, p):
            u, v = L[-1], shifted[-1]
            for a, b in zip(L[-2::-1], shifted[-2::-1]):
                u, v = u*y+a, v*y+b
            assert u.gcd(v) == 1
        print("fixed", str(Fraction(n, d)) if d else "diagonal",
              "p", p, "degree", D, "units", p-1, "infinity tests", len(top.roots()))
        for rev in (False, True):
            endpoint(L, rev, n, d, p, cache)


def minors(b, c, p):
    # z^2 + b z + c. Here q,s,r are the three unmultiplied shifted rows.
    h0, h1, h2 = q[0], s[0], r[0]
    f0, f1, f2 = q[1], s[1], r[1]
    u, v = 0, 1
    for j in range(2, 28):
        u, v = -c*v % p, (u-b*v) % p
        h0 += u*q[j]
        h1 += u*s[j]
        h2 += u*r[j]
        f0 += v*q[j]
        f1 += v*s[j]
        f2 += v*r[j]
    a, rem1 = divmod(h0*(h1-b*f1)+c*f0*f1, g)
    d, rem2 = divmod(h1*(h2-b*f2)+c*f1*f2, gs)
    assert not rem1 and not rem2
    H = a.gcd(d)
    if H.degree():
        h2, f2 = -c*f2, h2-b*f2
        H = H.gcd(h0*(h2-b*f2)+c*f0*f2)
    return a.degree(), H.degree()


def sieve(p):
    setup(p)
    rows = []
    for b in range(p):
        for c in range(1, p):
            deg, k = minors(b, c, p)
            if k or (deg < 613 and (symbol**2).gcd(F([c, b, 1], p)).degree() == 2):
                rows.append((b, c))
    return rows


def table(p):
    path = BASE / ("p%d.txt" % p)
    rows = sieve(p)
    raw = "".join(f"{b} {c}\n" for b, c in rows)
    assert path.read_text() == raw
    print(p, "tested", p*(p-1), "allowed", len(rows), "sha256", sha256(raw.encode()).hexdigest())


def bounds():
    for p in PRIMES:
        setup(p)
        rows = (BASE / ("p%d.txt" % p)).read_text().splitlines()
        interior = Counter()
        for line in rows:
            b, c = map(int, line.split())
            deg, finite = minors(b, c, p)
            supported = (symbol**2).gcd(F([c, b, 1], p)).degree() == 2
            assert 0 <= deg <= 613
            assert supported or finite <= 2
            upper = finite + (613 - deg if supported else 0)
            assert 1 <= upper <= 8
            interior[upper] += 1
        lam = q[0]//g
        mu = s[-1]//g
        boundary = []
        for end in (0, 1):
            for y in range(p+end):
                V = q[-1] if y == p else sum(h*pow(y,j,p) for j,h in enumerate(q))
                B = mu*V if end else lam*V(X-1)
                assert 0 <= B.degree() <= 613
                upper = B.gcd(B(X-1)).degree() + 613 - B.degree()
                assert upper <= 16
                if upper == 16:
                    assert (end == 0 and y == 0) or (p == 163 and end == 1 and y == p)
                boundary.append(upper)
        assert len(boundary) == 2*p+1
        print(p, "interior", sorted(interior.items()),
              "boundary", sorted(Counter(boundary).items()))


def finish(path):
    setup(P)
    assert sha256(Path(path).read_bytes()).hexdigest() == (
        "8abe1f529db2f2d9db21380a068f8e3bb08681330176cd446f7ea2f982bffff3")
    checked = Counter()
    for line in Path(path).read_text().splitlines():
        a, b, c = map(int, line.split())
        assert 0 < a <= 32768 and abs(b) <= 32768 and 0 < abs(c) <= 32768
        assert gcd(a, b, c) == 1
        degree, k = minors(b*pow(a, -1, P)%P, c*pow(a, -1, P)%P, P)
        # The leading symbol degree loss is computed over the integers.
        u = Z([c, b, a])
        loss = 0
        v = A
        while v.degree() > 0:
            w = v.gcd(v.derivative())
            support = v//w
            rem = u
            while (h := rem.gcd(support)).degree() > 0:
                loss += h.degree()
                rem //= h
            v = w
        assert degree == 613-loss and k == 0
        checked[loss] += 1
    print("final prime", P, "checked", sum(checked.values()), "by loss", sorted(checked.items()))


if __name__ == "__main__":
    inputs(sys.argv[1])
    if len(sys.argv) == 2:
        pencils()
    elif sys.argv[2] == "bounds":
        bounds()
    elif sys.argv[2] == "finish":
        finish(sys.argv[3])
    elif sys.argv[2] == "tables":
        for prime in PRIMES:
            table(prime)
    else:
        for prime in sys.argv[2:]:
            table(int(prime))
