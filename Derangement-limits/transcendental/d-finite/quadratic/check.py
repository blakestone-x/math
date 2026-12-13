"""Symbolic proof of the fixed-point formula for every k >= 4.

Python 3.10+ and SymPy (tested with 1.14.0). The only local input is the
claimed answer in census.py. No coefficient data are used in the proof.
"""
from itertools import product
import sympy as s
import census as target

R, C, B, T = ALPHABET = range(4)
COL = (1, 0, 0, 0)
ROW = (1, 1, 0, 2)
PAIRS = tuple(product(ALPHABET, repeat=2))


def order(a, b):
    """Is the earlier occurrence a to the left of, or lower than, b?"""
    return COL[a] <= COL[b], ROW[a] < ROW[b] or ROW[a] == ROW[b] != 1


def compatible(a, c, b, d):
    left, lower = order(a, b)
    if COL[c] != COL[d] and left != (COL[c] < COL[d]):
        return False
    if ROW[c] != ROW[d] and lower != (ROW[c] < ROW[d]):
        return False
    return c != d or ((left == lower) == (c in (B, T)))


def build(initial, transition, final):
    states, index = [initial], {initial: 0}
    table, accept = [], []
    for state in states:
        accept.append(int(state is not None and final(state)))
        row = []
        for a in ALPHABET:
            dest = transition(state, a) if state is not None else None
            if dest not in index:
                index[dest] = len(states)
                states.append(dest)
            row.append(index[dest])
        table.append(row)
    color = accept
    while True:
        labels, refined = {}, []
        for i, row in enumerate(table):
            key = color[i], tuple(color[j] for j in row)
            refined.append(labels.setdefault(key, len(labels)))
        if len(set(color)) == len(labels):
            break
        color = refined
    reps = [refined.index(j) for j in range(len(labels))]
    dead, = (i for i in reps if not accept[i] and
             all(refined[j] == refined[i] for j in table[i]))
    keep = [i for i in reps if i != dead]
    ids = {refined[i]: j for j, i in enumerate(keep)}
    assert keep[0] == 0
    return ([tuple(ids.get(refined[k], -1) for k in table[i]) for i in keep],
            [accept[i] for i in keep])


def core():
    allow, score = {}, {}
    for a, c in PAIRS:
        allow[a, c] = sum(1 << j for j, (b, d) in enumerate(PAIRS)
                          if compatible(a, c, b, d))
        score[a, c] = next(((3-j)*(1 if c == h else -1)
                            for j, h in enumerate((R, B, T))
                            if (a == h) != (c == h)), 0)

    def canonical_step(state, a):
        vertical, options = state
        if vertical and a == R:
            return None
        out = set()
        for mask, old in options:
            for c in ALPHABET:
                if mask & (1 << (4*a+c)):
                    change = score[a, c]
                    assert old == 0 or old != -change
                    out.add((mask & allow[a, c], max(old, change, key=abs)))
        return a in (B, T), frozenset(out)

    masks = frozenset({((1 << 16)-1, 0)})
    m, e = build((False, masks), canonical_step,
                 lambda state: all(v <= 0 for _, v in state[1]))

    def update(extrema, a, low):
        if extrema is None:
            return a, a, True
        u, v, same = extrema
        keep_u = order(u, a)[0] == low
        keep_v = order(v, a)[1] == low
        return (u if keep_u else a, v if keep_v else a,
                keep_u == keep_v and (same if keep_u else True))

    def endpoint_step(state, a):
        i, lo, hi = state
        j = m[i][a]
        if j < 0:
            return None
        return j, update(lo, a, True), update(hi, a, False)

    def final(state):
        i, lo, hi = state
        return e[i] and lo is not None and not lo[2] and not hi[2]

    return build((0, None, None), endpoint_step, final)


F, Z, X, U = s.field('z,x,t', s.QQ)
z, x, t = s.symbols("z x t")
M, accept = core()
N = len(M)
end = list(map(F, accept))


def paths(weights, rhs=None):
    """Forward start row or backward suffix column by exact elimination."""
    forward = rhs is None
    if forward:
        rhs = [F(int(i == 0)) for i in range(N)]
    rows = [{N: rhs[i]} for i in range(N)]
    for i, row in enumerate(M):
        for j, w in zip(row, weights):
            if j >= 0:
                u, v = (j, i) if forward else (i, j)
                rows[u][v] = rows[u].get(v, F.zero) + Z*w
    # Rows encode y_i = sum r_ij y_j with y_N = 1.
    for i, row in enumerate(rows):
        d = F.one - row.pop(i, F.zero)
        r = rows[i] = {j: v/d for j, v in row.items() if v}
        for later in rows[i+1:]:
            if i in later:
                a = later.pop(i)
                for j, v in r.items():
                    later[j] = later.get(j, F.zero) + a*v
    y = [F.zero]*N + [F.one]
    for i in reversed(range(N)):
        y[i] = sum((v*y[j] for j, v in rows[i].items()), F.zero)
    return y[:-1]


def mark(letter, column):
    return [Z*column[r[letter]] if r[letter] >= 0 else F.zero for r in M]


def join(row, column):
    terms = [a*b for a, b in zip(row, column) if a and b]
    return sum(sorted(terms, key=lambda a: len(a.numer)), F.zero).as_expr()


def pair_ct_t(raw):
    """Extract t^0 by summing residues at all small roots of d(t)."""
    num, den = s.fraction(raw/t)
    field, _, _ = s.field('z,x', s.QQ)

    def coeffs(p):
        return [field.from_expr(c) for c in s.Poly(p, t).all_coeffs()]

    def evaluate(a, point):
        out = field.zero
        for c in a:
            out = out*point + c
        return out

    top = coeffs(num)
    unit, factors = s.factor_list(den)
    lines = [coeffs(f) for f, _ in factors]
    ans, poles = field.zero, []
    for i, (f, exponent) in enumerate(factors):
        assert exponent == 1 and s.degree(f, t) == 1
        a, b = lines[i]
        assert len(s.Poly(f.subs(z, 0), x, t).terms()) == 1 and f.subs(z, 0) != 0
        if f.subs({z: 0, t: 0}) != 0:
            continue
        poles.append(f)
        point = -b/a
        value = evaluate(top, point)/(unit*a)
        for j, line in enumerate(lines):
            if j != i:
                value /= evaluate(line, point)
        ans += value
    print("pair t denominator factors", len(lines))
    print("pair small t factors", sorted(map(str, poles)))
    return ans.as_expr()


K = z*(z-1)*x**2 + (1-z)**2*x - z


def last_ct(raw, var, name):
    """Return r,b for CT(raw) = r + b/sqrt(Delta)."""
    numerator, denominator = s.fraction(raw/var)
    field = s.QQ.frac_field(z)

    def pol(f):
        return s.Poly(f, var, domain=field)

    a, d = pol(numerator), pol(denominator)
    # Sum of all finite residues = coefficient of 1/var at infinity.
    r = (a % d).nth(d.degree()-1)/d.LC()
    radical = s.S.Zero
    small, large, mixed = [], [], []
    for f, exponent in s.factor_list(denominator)[1]:
        if s.degree(f, var) == 0:
            continue
        h = s.Poly(f.subs(z, 0), var)
        assert not h.is_zero and len(h.terms()) == 1
        if h.degree() == s.degree(f, var):
            small.append(f)
        elif h.degree() == 0:
            assert exponent == 1 and s.degree(f, var) == 1
            large.append(f)
            point = -pol(f).nth(0)/pol(f).nth(1)
            r -= s.cancel(a.eval(point)/d.diff().eval(point))
        else:
            assert exponent == 1 and var == x and pol(f).monic() == pol(K).monic()
            mixed.append(f)
            # Numerator of the proper fraction with denominator K.
            k = pol(K)
            u = ((a % k) * (d.exquo(k) % k).invert(k)) % k
            assert u.degree() <= 1
            h0, h1 = u.nth(0), u.nth(1)
            r -= h1/(2*k.LC())
            radical += h0 - h1*k.nth(1)/(2*k.LC())
    assert len(mixed) == int(var == x)
    print(name, "small/large/mixed factors", len(small), len(large), len(mixed))
    return s.cancel(r), s.cancel(radical)


def poly(values):
    return sum(c*z**i for i, c in enumerate(values))


def main():
    print("state final R C B T")
    assert (N, sum(accept)) == (20, 5)
    for i, row in enumerate(M):
        print(i, accept[i], *row)
    E = paths([1]*4, end)[0].as_expr()
    central = join(paths([1, U, 1, U]), mark(C, paths([1/U, 1/U, 1/U, 1], end)))
    c, zero = last_ct(central, t, "C")
    assert zero == 0
    right = join(paths([1/X, 1/X, 1, 1/X]), mark(R, paths([X, 1, 1, 1/X], end)))
    r, rb = last_ct(right, x, "R")
    tail = paths([X, U, U, U/X], end)
    middle = paths([X/U, 1/U, 1, 1/X], mark(C, tail))
    pair = join(paths([U/X, 1/X, 1, 1/X]), mark(R, middle))
    j, jb = last_ct(pair_ct_t(pair), x, "RC")
    H, H1 = z**2/(1-3*z), z**3/((1-3*z)*(1+z))
    v = (1-z)/z
    P = 1+2*(E+v*(c+r)+v**2*j)-H-(2-z)*H1/z
    Q = H+v*H1
    A = 2*(v*rb+v**2*jb)
    D = s.discriminant(K, x)
    assert s.expand(D-poly(target.DELTA)) == 0
    for name, expr, n, d in [
            ("P", P, target.P_NUM, target.P_DEN),
            ("Q", Q, target.Q_NUM, target.Q_DEN),
            ("B", A, target.B_NUM, target.B_DEN)]:
        f = s.cancel(expr)
        assert s.cancel(f-poly(n)/poly(d)) == 0
        print(name, "numerator", *n)
        print(name, "denominator", *d)
        print(name, "factored", s.factor(f))
    # Check singularity ordering and exact coefficients at the dominant pole.
    P, A = s.cancel(P), s.cancel(A)
    g = 1-4*z+2*z**2
    rho_poly = (1-z)**3 - 4*z**2
    assert s.gcd(s.fraction(A)[0], rho_poly) == 1
    for f in P, Q, A, 1/D:
        for factor, _ in s.factor_list(s.fraction(s.cancel(f))[1])[1]:
            if s.cancel(factor/g).is_number or s.cancel(factor/rho_poly).is_number:
                continue
            h = s.Poly(factor, z)
            assert abs(h.nth(0)) > sum(abs(h.nth(i))*s.Rational(3, 10)**i
                                       for i in range(1, h.degree()+1))
    a = 1-s.sqrt(2)/2
    root = (3-2*s.sqrt(2))/2
    assert s.simplify(root**2-D.subs(z, a)) == 0
    alpha = s.cancel(g*P).subs(z, a) + s.cancel(g*A).subs(z, a)/root
    alpha = s.simplify(alpha/(1-(2-s.sqrt(2))*a))
    assert s.simplify(alpha-(18-8*s.sqrt(2))/7) == 0
    print("dominant pole coefficient", alpha)
    print("All symbolic checks passed.")


if __name__ == "__main__":
    main()
