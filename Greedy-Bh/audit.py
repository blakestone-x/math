"""Independent linear integer arithmetic audit for O'Bryant 4.1. Requires libz3."""
from ctypes import CDLL, c_void_p, c_char_p
from ctypes.util import find_library
from itertools import product

z3 = CDLL(find_library("z3"))
for name, params, out in [
        ("Z3_mk_config", (), c_void_p),
        ("Z3_del_config", (c_void_p,), None),
        ("Z3_mk_context", (c_void_p,), c_void_p),
        ("Z3_del_context", (c_void_p,), None),
        ("Z3_eval_smtlib2_string", (c_void_p, c_char_p), c_char_p)]:
    f = getattr(z3, name)
    f.argtypes, f.restype = params, out


def check(formula):
    cfg = z3.Z3_mk_config()
    ctx = z3.Z3_mk_context(cfg)
    z3.Z3_del_config(cfg)
    out = z3.Z3_eval_smtlib2_string(ctx, formula.encode()).decode().strip()
    z3.Z3_del_context(ctx)
    if out != 'unsat':
        raise ValueError(out)


def digits(h):
    b = h + 1
    u = h*h + h + 1
    v = h*h*((h+3)//2) + (3*h+2)//2
    a0, a1, a2, a3 = [(5, 8, 7, 6), (5, 7, 7, 9), (4, 10, 6, 4),
                      (7, 5, 9, 3), (6, 6, 8, 8), (6, 6, 8, 6)][h % 6]
    X = (((2*h+a0)*h+a1)*h+a2)*h+a3
    if X % 6:
        raise ArithmeticError(h)
    ell, rem = divmod(X // 6, v)
    k, rem = divmod(rem, u)
    j, i = divmod(rem, b)
    return ell, k, j, i


def affine_digits(r):
    one = digits(6+r)
    two = digits(12+r)
    for n in (3,4,5):
        if any(2*a-b+(b-a)*n != c for a,b,c in zip(one,two,digits(6*n+r))):
            raise ArithmeticError(r)
    return [f"(+ {2*a-b} (* {b-a} n))" for a,b in zip(one,two)]


def clause(a, d, c):
    # Direct sums of positive and negative parts, no subset inequalities.
    return f"""(let ((A (+ i (* {a} b) {d} (* {c} z)))
                    (B (+ j {-a} (* {d} h) (* {c} t)))
                    (C (+ k {-d} (* {c} t)))
                    (D (- l {c})))
               (and
                 (<= (+ (pos A) (pos B) (pos C) (pos D)) h)
                 (< (+ (pos (- A)) (pos (- B)) (pos (- C)) (pos (- D))) h)))"""


def audit(r):
    dl, dk, dj, di = affine_digits(r)
    preamble = f"""
    (set-logic QF_LIA)
    (declare-const n Int)
    (assert (>= n 1))
    (define-fun h () Int (+ (* 6 n) {r}))
    (define-fun b () Int (+ h 1))
    (define-fun t () Int (+ (* 3 n) {(r+1)//2}))
    (define-fun z () Int {'(- t)' if r%2 else '(+ t 1)'})
    (define-fun pos ((a Int)) Int (ite (>= a 0) a 0))
    (define-fun XL () Int {dl})
    (define-fun XK () Int {dk})
    (define-fun XJ () Int {dj})
    (define-fun XI () Int {di})
    """
    below = preamble + """
    (declare-const l Int)
    (declare-const k Int)
    (declare-const j Int)
    (declare-const i Int)
    (assert (and (<= 0 l XL) (<= 0 k t) (<= 0 j h) (<= 0 i h)))
    (assert (or (< l XL) (< k XK) (and (= k XK) (< j XJ))
                (and (= k XK) (= j XJ) (< i XI))))
    """
    # Include every possible leading digit, without monotonicity.
    e = r % 2
    carries = [(a,d,0) for a,d in product((-1,0), repeat=2)]
    carries += [(-e,0,-1), (-e-1,0,-1), (-e,-1,-1)]
    carries += [(a-2*e,d,-2) for a,d in product((0,1), repeat=2)]
    for args in carries:
        below += f"(assert (not {clause(*args)}))\n"
    check(below + "(check-sat)")
    print(f"residue {r}: no uncovered smaller digits", flush=True)
    at = preamble + """
    (define-fun l () Int XL)
    (define-fun k () Int XK)
    (define-fun j () Int XJ)
    (define-fun i () Int XI)
    """
    at += "(assert (or " + " ".join(
        clause(*args) for args in product(range(-3,4),range(-3,4),range(-2,3))
    ) + "))\n(check-sat)"
    check(at)
    print(f"residue {r}: no affordable carry at the proposed term", flush=True)


if __name__ == "__main__":
    for r in range(6):
        audit(r)
