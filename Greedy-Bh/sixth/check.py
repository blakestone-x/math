"""Check the sixth greedy B_h term. Requires Python 3.10+ and system libz3."""
from ctypes import CDLL, c_void_p, c_char_p
from ctypes.util import find_library
from itertools import product
from pathlib import Path


def verify(condition, details):
    if not condition:
        raise ValueError(details)


def read_rows(name):
    data = Path(__file__).with_name(name).read_text().splitlines()
    return [tuple(map(int, line.split())) for line in data[1:]]


DIGITS = {H: row for H, *row in read_rows("digits.txt")}
verify(sorted(DIGITS) == list(range(22, 52)), "incomplete table")
CARRIES = [[], []]
for parity, e, c, *pairs in read_rows("carries.txt"):
    for a, d in zip(pairs[::2], pairs[1::2], strict=True):
        CARRIES[parity].append((a, d, c, e))
verify(list(map(len, CARRIES)) == [21, 36], "carry lists")


def parameters(H, n):
    # Preceding terms from the fifth-term theorem, h = H + 30n.
    h = H + 30*n
    b = h + 1
    t = b // 2
    z = -t if h % 2 else t + 1
    m, r = divmod(h, 6)
    L = 4*m + [0, 0, 1, 2, 3, 3][r]
    K = m + [0, 1, 1, 0, 0, 1][r]
    J = m + int(r >= 3)
    I = [m+1, 5*m+2, m+1, 5*m+3, m+2, 5*m+5][r]
    row = DIGITS[H]
    verify(len(row) == 10, H)
    Q, R, S, T, U = (x + n*y for x, y in zip(row[:5], row[5:]))
    return h, b, t, z, L, K, J, I, Q, R, S, T, U


def proposed(h):
    H = 22 + (h - 22) % 30
    h, b, t, z, L, K, J, I, Q, R, S, T, U = parameters(H, (h - H) // 30)
    u = h*b + 1
    v = t*u + t*b + z
    X = L*v + K*u + J*b + I
    return Q*X + R*v + S*u + T*b + U


def check_digits(H):
    def margins(n):
        h, b, t, z, L, K, J, I, Q, R, S, T, U = parameters(H, n)
        return (U, b-1-U, T, h-1-T, S, t-1-S, R-1, L-1-R, 2*Q-h)
    # These margins are affine in n. Check value at 0 and slope.
    for x, y in zip(margins(0), margins(1)):
        verify(0 <= x <= y, ("digits", H))


def at_target(H):
    """Exclude all carries by one subset inequality per carry, for every n >= 0."""
    def coefficients(n, a, d, c, e):
        h, b, t, z, L, K, J, I, Q, R, S, T, U = parameters(H, n)
        return (U+a*b+d+c*z+e*I, T-a+d*h+c*t+e*J,
                S-d+c*t+e*K, R-c+e*L, Q-e)

    def violates(x, slope):
        return (x > H and slope >= 30) or (x < 1-H and slope <= -30)

    count = 0
    for args in product(range(-7, 8), range(-7, 8), range(-4, 5), range(-2, 3)):
        values = coefficients(0, *args)
        slopes = tuple(y-x for x, y in zip(values, coefficients(1, *args)))
        count += 1
        if any(violates(x, slope) for x, slope in zip(values, slopes)):
            continue
        for mask in product((0, 1), repeat=5):
            x = sum(v for v, flag in zip(values, mask) if flag)
            slope = sum(v for v, flag in zip(slopes, mask) if flag)
            if violates(x, slope):
                break
        else:
            raise ValueError(("target not excluded", H, args))
    return count


def unsat(formula):
    path = find_library("z3")
    verify(path, "install a system libz3")
    z3 = CDLL(path)
    for name, inputs, output in [
            ("Z3_mk_config", (), c_void_p),
            ("Z3_del_config", (c_void_p,), None),
            ("Z3_mk_context", (c_void_p,), c_void_p),
            ("Z3_del_context", (c_void_p,), None),
            ("Z3_eval_smtlib2_string", (c_void_p, c_char_p), c_char_p)]:
        f = getattr(z3, name)
        f.argtypes, f.restype = inputs, output
    cfg = z3.Z3_mk_config()
    ctx = z3.Z3_mk_context(cfg)
    z3.Z3_del_config(cfg)
    out = z3.Z3_eval_smtlib2_string(ctx, formula.encode()).decode().strip()
    z3.Z3_del_context(ctx)
    verify(out == "unsat", ("solver reply", out))


def below(H):
    """An uncovered integer point would satisfy this entire QF_LIA formula."""
    names = "h b t z L K J I Q R S T U".split()
    parts = ["(set-logic QF_LIA)", "(declare-const n Int)", "(assert (>= n 0))"]
    for var, x, y in zip(names, parameters(H, 0), parameters(H, 1), strict=True):
        parts.append(f"(define-fun {var} () Int (+ {x} (* {y-x} n)))")
    parts.append("""
    (define-fun pos ((x Int)) Int (ite (>= x 0) x 0))
    (declare-const i Int) (declare-const j Int) (declare-const k Int)
    (declare-const l Int) (declare-const q Int)
    (assert (and (<= 0 i h) (<= 0 j h) (<= 0 k t) (<= 0 l L) (<= 0 q Q)))
    (assert (or (< q Q) (< l R) (and (= l R) (< k S))
                (and (= l R) (= k S) (< j T))
                (and (= l R) (= k S) (= j T) (< i U))))
    """)
    for a, d, c, e in sorted(CARRIES[H % 2]):
        parts.append(f"""
        (assert (not
          (let ((A (+ i (* {a} b) {d} (* {c} z) (* {e} I)))
                (B (+ j {-a} (* {d} h) (* {c} t) (* {e} J)))
                (C (+ k {-d} (* {c} t) (* {e} K)))
                (D (+ l {-c} (* {e} L))))
             (and (<= (+ (pos A) (pos B) (pos C) (pos D) q {-e}) h)
                  (< (+ (pos (- A)) (pos (- B)) (pos (- C)) (pos (- D))) h)))))
        """)
        verify(e <= 0, "q-e must be nonnegative")
    parts.append("(check-sat)")
    unsat("\n".join(parts))


def small(h):
    # Enumerate signed coefficients of b, u, v, X.  The coefficient
    # of 1 runs over an interval and is eliminated by integer division.
    b = h + 1
    u = h*b + 1
    v = h*h*((h+3)//2) + (3*h+2)//2
    X = [0, 5, 20, 71, 153, 366][h] if h <= 5 else fifth(h)
    blocked = bytearray(h*X + 2)

    def visit(weights, total, P, N):
        # P = remaining positive budget, N = remaining negative budget
        # including the still to be chosen multiplicity m of the new term.
        if weights:
            w = weights[0]
            for d in range(1-N, P+1):
                visit(weights[1:], total+w*d, P-max(d, 0), N+min(d, 0))
            return
        hi = total + P
        for m in range(1, min(N, hi // (X+1)) + 1):
            left = max(X+1, (total-N+m+m-1)//m)
            right = hi // m
            if left <= right:
                blocked[left:right+1] = b"\1" * (right-left+1)

    visit((X, v, u, b), 0, h, h)
    return blocked.index(0, X+1)


def fifth(h):
    _, b, t, z, L, K, J, I, *_ = parameters(22+(h-22) % 30, (h-22)//30)
    u = h*b + 1
    v = t*u + t*b + z
    return L*v + K*u + J*b + I


def polynomial_table():
    rows = {}
    for r in range(30):
        # Recover 90 * polynomial on this residue, in descending degree.
        # Leading coefficient by the leading term of Q*X. Interpolate
        # the remainder by finite differences and verify on six arguments.
        points = [r + 30*t for t in range(1, 7)]
        values = [90*proposed(h) for h in points]
        ans = []
        for degree in range(5, -1, -1):
            v = values[:]
            denominator = 1
            for j in range(1, degree+1):
                v = [b-a for a, b in zip(v, v[1:])]
                denominator *= 30*j
            c, rem = divmod(v[0], denominator)
            verify(not rem, ("coefficient denominator", r, degree))
            ans.append(c)
            values = [y-c*x**degree for y, x in zip(values, points)]
        verify(not any(values) and ans[0] == 16, ("polynomial", r))
        rows[r] = tuple(ans)
    for shift in range(1, 30):
        verify(any(rows[r] != rows[(r+shift) % 30] for r in rows), ("period", shift))
    return rows


def differences():
    # On a residue class, the first difference is a polynomial of degree <= 4.
    # Its five Newton coefficients at the first h >= 11 are positive.
    for h in range(11, 41):
        vals = [proposed(x+1)-proposed(x) for x in range(h, h+150, 30)]
        while vals:
            verify(vals[0] > 0, ("monotonicity", h))
            vals = [b-a for a, b in zip(vals, vals[1:])]


if __name__ == "__main__":
    prefix = [small(h) for h in range(1, 22)]
    verify(all(x < y for x, y in zip(prefix, prefix[1:])), "prefix increase")
    bad = [h for h, x in enumerate(prefix, 1) if x != proposed(h)]
    verify(bad == [1, 3, 4, 5, 7, 9, 10], bad)
    print("First 21 values", prefix, flush=True)
    print("Exceptions to the polynomial table", bad)
    print("r  coefficients of 90 times the constituent, descending degree")
    for r, row in polynomial_table().items():
        print(f"{r:2}", *(f"{x:4}" for x in row))
    differences()
    print("Least eventual period 30. Strict increase for every h.", flush=True)
    for H in range(22, 52):
        check_digits(H)
        count = at_target(H)
        below(H)
        print(f"H={H}   target exclusions {count}   uncovered digits unsat", flush=True)
    print("All checks passed.")

