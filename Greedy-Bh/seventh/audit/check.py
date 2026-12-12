"""Independent balanced-coordinate audit. Python 3.10+ and the Z3 shared library."""
from ctypes import CDLL, c_char_p, c_void_p
from ctypes.util import find_library
from pathlib import Path
from sys import argv

TERMS = {
    245: [1, 246, 60271, 7443468, 1215766686, 158536544509, 14981306408989],
    246: [1, 247, 60763, 7504354, 1233215508, 161919506030, 14962890868513]
}


def require(ok, details):
    if not ok:
        raise ValueError(details)


def unsat(formula):
    z = CDLL(find_library("z3") or "libz3.so.4")
    p, s = c_void_p, c_char_p
    for name, inputs, output in [
        ("mk_config", [], p), ("del_config", [p], None), ("mk_context", [p], p),
        ("del_context", [p], None), ("eval_smtlib2_string", [p, s], s)
    ]:
        f = getattr(z, "Z3_" + name)
        f.argtypes, f.restype = inputs, output
    cfg = z.Z3_mk_config()
    ctx = z.Z3_mk_context(cfg)
    z.Z3_del_config(cfg)
    result = z.Z3_eval_smtlib2_string(ctx, formula.encode()).decode().strip()
    z.Z3_del_context(ctx)
    require(result == "unsat", ("solver reply", result))


def num(n):
    return str(n) if n >= 0 else f"(- {-n})"


def add(xs):
    return "(+ " + " ".join(xs) + ")" if len(xs) > 1 else xs[0]


def header(names):
    return ["(set-logic QF_LIA)", "(define-fun pos ((v Int)) Int (ite (> v 0) v 0))",
            *(f"(declare-const {x} Int)" for x in names)]


def budgets(h, m, terms):
    p = add([f"(pos {t})" for t in terms])
    n = add([f"(pos (- {t}))" for t in terms])
    return f"(and (<= {p} {h}) (<= (+ {m} {n}) {h}))"


def collision(h, W, y):
    # A signed expression for m*y with the required two budgets.
    D = "abcdef"[:len(W)]
    lines = header(D + "m")
    lines.append(f"(assert (<= 1 m {min(h, h*W[-1]//y)}))")
    lines.extend(f"(assert (<= {num(-h)} {i} {h}))" for i in D)
    lines.append(f"(assert {budgets(h, 'm', D)})")
    residual = f"(* m {y})"
    for i in reversed(range(len(W))):
        residual = f"(- {residual} (* {D[i]} {W[i]}))"
        cap = h * W[i-1] if i else 0
        lines.append(f"(assert (<= {num(-cap)} {residual} {cap}))")
    return "\n".join(lines + ["(check-sat)", ""])


def nearest(x, w):
    return (2*x + w) // (2*w)


def uncovered(h, W, y, offsets):
    D = "abcdef"[:len(W)]
    lines = header(D)
    lines.append("(push 1)")  # Use incremental solving for this covering problem.
    bounds = [nearest(v//2, w) for w, v in zip(W, W[1:])] + [nearest(y-1, W[-1])]
    for i, b in zip(D, bounds, strict=True):
        lines.append(f"(assert (<= {num(-b)} {i} {b}))")
    lines.append(f"(assert (>= {D[-1]} 1))")
    r, top = y-1, []
    for w in reversed(W):
        a = nearest(r, w)
        top.append(a)
        r -= a*w
    require(r == 0, "last weight")
    lex = "true"
    for i, a in zip(D, reversed(top), strict=True):
        lex = f"(or (< {i} {num(a)}) (and (= {i} {num(a)}) {lex}))"
    lines.append(f"(assert {lex})")
    for m, *u in offsets:
        require(1 <= m <= h and sum(w*a for w, a in zip(W, u, strict=True)) == 0, (m, u))
        terms = [f"(+ (* {m} {i}) {num(a)})" for i, a in zip(D, u, strict=True)]
        lines.append(f"(assert (not {budgets(h, m, terms)}))")
    return "\n".join(lines + ["(check-sat)", ""])


def main():
    require(len(argv) == 1 or (len(argv) == 3 and argv[1] == "--emit"), "usage: check.py [--emit DIR]")
    if len(argv) == 3:
        Path(argv[2]).mkdir(parents=True, exist_ok=True)
    rows = Path(__file__).with_name("offsets.txt").read_text().splitlines()
    data = {}
    for line in rows:
        h, k, *row = map(int, line.split())
        data.setdefault((h, k), []).append(row)
    for h, A in TERMS.items():
        require(A[0] == 1 and len(A) == 7, h)
        for k in range(2, 8):
            W, y = A[:k-1], A[k-1]
            require(y > W[-1], k)
            rules = data.pop((h, k))
            for name, formula in [("collision", collision(h, W, y)),
                                  ("uncovered", uncovered(h, W, y, rules))]:
                if len(argv) == 3:
                    (Path(argv[2]) / f"{h}-{k}-{name}.smt2").write_text(formula)
                else:
                    unsat(formula)
            if len(argv) == 1:
                print(f"h={h} k={k} y={y} offsets={len(rules)} collision=unsat uncovered=unsat", flush=True)
    require(not data, "extra offset rows")
    gap = TERMS[245][-1] - TERMS[246][-1]
    require(gap > 0, "no decrease")
    if len(argv) == 1:
        print(f"Verified decrease of {gap}.")


if __name__ == "__main__":
    main()
