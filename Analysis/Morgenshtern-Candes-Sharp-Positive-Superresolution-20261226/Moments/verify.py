"""Finite exact checks for sparse moments, not a statistical simulation.
Requires Python 3.10+ and SymPy. No prompts or downloads.
"""
from itertools import product
from math import prod, comb
import sympy as sp

F = sp.Rational


def require(condition):
    if not condition:
        raise ArithmeticError("failed exact comparison")


def indices(k, deg):
    return [a for a in product(range(deg + 1), repeat=k) if sum(a) <= deg]


def add(a, b):
    return tuple(x + y for x, y in zip(a, b))


def raw(law, a):
    return sum(w * prod(y**j for y, j in zip(x, a)) for w, x in law)


def recover(b, r, k):
    """Exact branch on rational positive moments and polynomial certificate."""
    idx = indices(k, r - 1)
    z = (0,)*k

    def hankel(shift):
        return sp.Matrix([[b[add(add(a, u), shift)] for a in idx] for u in idx])

    H = hankel(z)
    B = [hankel(tuple(int(i == j) for i in range(k))) for j in range(k)]
    if any(M.is_positive_semidefinite is not True
           for M in [H] + [H + sign*C for C in B for sign in (-1, 1)]):
        return "semidefinite"
    pivots = H.rref()[1]
    d = len(pivots)
    if d > r:
        return "rank"
    if not d:
        return "zero"
    G = H.extract(pivots, pivots)
    pi = G.inv()*H.extract(pivots, range(H.cols))
    shifts = [G.inv()*C.extract(pivots, pivots) for C in B]
    require(H == pi.T*G*pi)
    for C, T in zip(B, shifts):
        require(C == pi.T*G*T*pi)
    if any(A*C != C*A for A in shifts for C in shifts):
        return "noncommutation"
    v = pi[:, idx.index(z)]
    x = sp.Symbol("x")
    for t in range((k-1)*comb(d, 2) + 1):
        L = sum((t**i*T for i, T in enumerate(shifts)), sp.zeros(d))
        P = sp.Poly(L.charpoly(x).as_expr(), x, domain=sp.QQ)
        if P.is_sqf:
            break
    else:
        raise ArithmeticError("no separator")
    require(P.count_roots(-sp.oo, sp.oo) == d)
    # Work in the quotient without computing the roots.
    def polynomial(a):
        return sp.Poly(a, x, domain=sp.QQ)
    V = sp.Matrix.hstack(*[(L**j).reshape(d*d, 1) for j in range(d)])

    def express(T):
        u = V.gauss_jordan_solve(T.reshape(d*d, 1))[0]
        return polynomial(sum(c*x**j for j, c in enumerate(u)))

    coords = [express(T) for T in shifts]
    W = polynomial((v.T*G*(x*sp.eye(d)-L).adjugate()*v)[0])
    W = (W*sp.invert(P.diff(), P)).rem(P)
    # Rational trace across all roots equals the sum of evaluations.
    def all_roots(q):
        u = q.rem(P)
        return sum(u.nth(j)*(L**j).trace() for j in range(d))

    def moment(a):
        val = W
        for u, j in zip(coords, a):
            val = (val*u**j).rem(P)
        return all_roots(val)
    for a in b:
        require(moment(a) == b[a])
    return moment, d, P.as_expr(), [c.as_expr() for c in coords], W.as_expr()


def exact_cases():
    a = sp.sqrt(2)/2
    h = F(1, 10**10)
    laws = [
        (2, [(F(1, 2), (a, -a)), (F(1, 2), (-a, a))]),
        (3, [(F(1, 3), (a, 0)), (F(1, 3), (-a, 0)), (F(1, 3), (0, 1))]),
        (4, [(F(1, 4), (x, y)) for x, y in product([0, h], repeat=2)]),
        (4, [(F(2, 3), (0, 0, 0)), (F(1, 3), (1, 0, 1))]),
    ]
    total = 0
    for r, law in laws:
        k = len(law[0][1])
        b = {u: raw(law, u) for u in indices(k, 2*r - 1)}
        require(all(sp.sympify(t).is_rational for t in b.values()))
        m, d, P, coords, W = recover(b, r, k)
        require(d == len(law))
        checked = indices(k, 2*r + 2)
        for u in checked:
            require(sp.simplify(m(u) - raw(law, u)) == 0)
        total += len(checked)
        print(f"PASS k={k} r={r} rank={d} checked={len(checked)}")
        print(f"  P={P}, coordinates={coords}, weights={W}")
    print("Raw moment comparisons:", total)
    for r, law, reason in [
        (2, [(F(1), (2, 0))], "semidefinite"),
        (2, [(F(1, 3), x) for x in [(0, 0), (1, 0), (0, 1)]], "rank"),
        (3, [(F(1, 4), (x, y)) for x, y in product([-1, 1], repeat=2)], "rank"),
        (4, [], "zero"),
    ]:
        b = {u: raw(law, u) for u in indices(2, 2*r - 1)}
        require(recover(b, r, 2) == reason)
        print("PASS", reason)
    # r=2 on a line: exact moments through degree 3 do not force
    # unrestricted positive fits to recover a two-site measure.
    mu = [(F(1, 2), (x,)) for x in [F(-1, 2), F(1, 2)]]
    other = [(F(1, 8), (-1,)), (F(3, 4), (0,)), (F(1, 8), (1,))]

    def feature(law):
        return sum(w * prod(t**2 for t in u) / max(u) for w, x in law
                   for u in [[abs(x[0]-y[0]) for _, y in mu]])
    require(all(raw(mu, u) == raw(other, u) for u in indices(1, 3)))
    require(feature(mu) == 0 < feature(other))
    print("PASS identical cubic data. Extra test integrals", feature(mu), feature(other))


def lower_cases():
    # For degrees 3,5,7 choose rational extrema in squared or original
    # coordinates. Test the two types of lower examples on exact moments.
    x = sp.Symbol("x")

    def lagrange(nodes, a):
        return [prod((a-y)/(z-y) for y in nodes if y != z) for z in nodes]

    def balance(tau):
        return [(w, (t,)) for w, t in tau if w > 0], [
            (-w, (t,)) for w, t in tau if w < 0]

    def check(pair, d):
        mu, nu = pair
        require(len(mu) == len(nu) == (d+1)//2)
        require(raw(mu, (0,)) == raw(nu, (0,)) == 1)
        require(all(sp.simplify(raw(mu, (j,)) - raw(nu, (j,))) == 0
                    for j in range(d)))
        require(sp.simplify(raw(mu, (d,)) - raw(nu, (d,))) != 0)

    for d in [3, 5, 7, 9]:
        l = (d-1)//2
        for p in [1, 2, d]:
            h = F(p, 4*d)
            t = [h*h] if l == 1 else [
                (h*h+F(1, 4))/2 + (F(1, 4)-h*h)*sp.cos(j*sp.pi/(l-1))/2
                for j in range(l)]
            lamb = lagrange(t, F(0))
            require(sum(abs(w) for w in lamb) ==
                    sp.chebyshevt(l-1, (1+4*h*h)/(1-4*h*h)))
            # Exact rational cancellations after conjugate pairing.
            tau = [(F(1), F(0))]
            for u, w in zip(t, lamb):
                for y in [sp.sqrt(u), -sp.sqrt(u)]:
                    tau.append((sp.expand(sp.radsimp(-w/(2*(1-y)))), y))
            tau.append((-sp.simplify(sum(w for w, _ in tau)), F(1)))
            mass = sp.simplify(sum(abs(w) for w, _ in tau)/2)
            check(balance([(w/mass, y) for w, y in tau]), d)
            require(min(abs(y) for _, y in tau if y != 0) == h)
        print("PASS isolated center d =", d)
    for d in [3, 5, 7]:
        for t in [F(1, 2), F(1, 17)]:
            nodes = [t*sp.cos(j*sp.pi/(d-1)) for j in range(d)]
            B = 2/(1+sp.chebyshevt(d-1, 1/t))
            tau = [(B, F(1))] + [
                (-B*sp.simplify(w), u)
                for w, u in zip(lagrange(nodes, F(1)), nodes)]
            mu, nu = balance(tau)
            check((mu, nu), d)
            center = sp.simplify(raw(nu, (1,)))
            for j in range(d, d+4):
                z = sp.simplify(sum(w*(y-center)**j for w, y in tau))
                require(abs(z) <= B*(1+t)**d*comb(j, d)*2**(j-d))
        print("PASS isolated endpoint d =", d)


if __name__ == "__main__":
    print("SymPy", sp.__version__)
    exact_cases()
    lower_cases()
