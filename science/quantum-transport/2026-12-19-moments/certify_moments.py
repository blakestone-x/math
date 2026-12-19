"""Four-port acceptance gate using two or eight broadband masks. Python 3.10+."""
from fractions import Fraction as F
from pathlib import Path
from math import factorial
from functools import lru_cache
import argparse
import os
import json
import sys

if not __debug__:
    raise RuntimeError("Assertions required")

ROOT = Path(os.environ.get("TRANSPORT_ROOT", Path(__file__).resolve().parent.parent))
sys.path.insert(0, str(ROOT / "2026-12-19-loss"))
from loss_check import load, benchmark, quad, ALL, fermi, S, TOL

BAND = 32
R = F(".99")
K = F(".025")
SCALE = tuple(map(F, ("4.25", "17.5", "1.2", "8", "7", "2", "42", "30")))
SHIFT = {1: F("2.5"), 2: F("5")}
TV = {1: F(".04"), 8: F(".022")}
KIN = (ALL[0], ALL[2], ALL[3])
SYNTHETIC_ERR = F("0.000001")
PROBES = (1, 2)
Q = (0, 1)
I = range(4)


def allowances(index, count, precise=False):
    if precise:
        assert index == count == 8
        return F(".000090"), F(".0005")
    if count == 2:
        return (F(".00014") if index == 1 else F(".0002")), F(0)
    assert count == 8
    return F(".00023"), F(".0016")


def idx(n, m):
    return 2*(n-1)+m


def ceil(x, den=10**14):
    return F((x*den).__ceil__(), den)


def fval(z):
    return F(fermi(z.numerator, z.denominator), S)


def dot(x, y):
    return sum(a*b for a, b in zip(x, y, strict=True))


def yrows(row):
    """Coefficients projected onto port contrasts, indexed by k, order, port."""
    v = row["v"]
    for k, Y in enumerate(row["Y"]):
        hs = [(F(0), F(0))]*4 + [(v, F(0)), (2*v, F(1))]
        C = (hs[k], Y[:2], Y[2:], (F(0), F(0)))
        yield [[p-sum(col)/4 for p in col] for col in zip(*C)]


def nonsingular(A):
    while A:
        a = A[0][0]
        assert a != 0
        A = [[x-u[0]*v/a for x, v in zip(u[1:], A[0][1:])] for u in A[1:]]


def check_prior(index, row):
    """A sufficient condition for the two-mask derivative prior."""
    rho, s, m = [row[key] for key in ("rho", "sigma", "mix")]
    assert row["phase"] == rho and F("1.415")**2 >= 2
    assert (2*F("1.208")-1)**2 >= 2 and F("1.415")*rho < 1
    gate = rho + 3*(F("1.208")*rho + rho*rho/(1-F("1.415")*rho)) + s*s + 4*m*m
    assert gate + F(".01") + 3*F(".002") <= TV[index]


@lru_cache(None)
def predictions(index, beta=F(0)):
    """Nominal center and Jacobian electronic vector moments on the finite band."""
    assert beta in (F(0), F(".001"))
    alpha = R-2*beta
    row = load(index)
    ct = [0]
    results = list(quad([F(-BAND), F(BAND)], row, ct))
    assert ct[0] < 10**6
    assert 2*BAND*TOL + F(1, 10**20) < F(1, 10**7)
    O = [[F(0)]*4 for _ in Q]
    D = {(n, q): [F(0)]*4 for n in PROBES for q in range(3)}
    for _, _, values in results:
        for e, (i, j) in enumerate(ALL):
            def moment(n, q):
                u = alpha*values["t", n, e][q] if e < 4 else 0
                return u + (beta*values["one", n, e][q] if e in (1, 2, 4, 5) else 0)
            for q in Q:
                z = moment(-1, q)
                O[q][i] += z
                O[q][j] -= z
            for n, n2 in ((i, j), (j, i)):
                if n in PROBES:
                    for q in range(3):
                        z = moment(n, q)
                        D[n, q][n] += z
                        D[n, q][n2] -= z
    return O, D


def synth(index, beta=F(0)):
    """Mock readings of a stationary mixture with 1% reflection."""
    O, D = predictions(index, beta)
    readings = O[:]
    factors = [1, 1]
    for n in PROBES:
        p = SHIFT[n]
        readings.extend([D[n, 0], D[n, 2],
                         [D[n, 2][i]+2*p*D[n, 1][i]+p*p*D[n, 0][i] for i in I]])
        factors.extend([1, 1, (1+p)**2])
    assert all(3*F(1, 10**7)*f/s + F(1, 10**10) < SYNTHETIC_ERR
               for f, s in zip(factors, SCALE))
    return [[F(round(z/s*10**10), 10**10) for z in r] for r, s in zip(readings, SCALE)]


@lru_cache(None)
def nonlinear(index, scale):
    row = load(index)
    states = row["states"]
    h = tuple(t*scale for t in row["radius"])
    for n in PROBES:
        a, b = states[n]
        u, v = h[idx(n, 0):idx(n, 0)+2]
        assert abs(a)+u < 2 and F(".5") < b-v < b+v < 1 and 0 < u+BAND*v < 1
    ans = []
    rows = list(yrows(row))
    N = 16
    X = [F(i, N) for i in range(-N*BAND, N*BAND+1)]
    mass_bounds = {}
    for n in PROBES:
        a, b = states[n]
        vals = [fval(a+b*x) for x in X]
        mass_bounds[n] = [(l-r+F(2, 10**30))/b for l, r in zip(vals, vals[1:])]
        assert min(mass_bounds[n]) > 0
    for C in rows:
        rows_at = [[C[0][i]+x*C[1][i] for i in I] for x in X]
        full = path = prior = F(0)
        for n in PROBES:
            gmax = [max(abs(z[n]-max(z)), abs(z[n]-min(z))) for z in rows_at]
            v = [max(z)-min(z) for z in rows_at]
            for j, mass in enumerate(mass_bounds[n]):
                u = h[idx(n, 0)] + h[idx(n, 1)]*max(abs(X[j]), abs(X[j+1]))
                w = max(gmax[j], gmax[j+1])*mass*u**2
                full += ceil(w/(1-u/2))
                path += ceil(w/(2*(1-u/3)))
                prior += ceil(mass*max(v[j], v[j+1])*u)
        ans.append((full, path, prior))
    return ans


def terms(index, Z, forward=False, precise=False):
    row = load(index)
    scale = F(".94") if precise else F("1.4")
    nonsingular(row["Y"][:4])
    states = row["states"]
    h = [t*scale for t in row["radius"]]
    eta0, eta1 = allowances(index, len(Z), precise)
    if forward:
        assert Z == synth(index, F(".001") if precise else F(0))[:len(Z)]
        eta0, eta1 = [2*e+SYNTHETIC_ERR for e in (eta0, eta1)]
    z = [[x*SCALE[j] for x in r] for j, r in enumerate(Z)]
    if len(Z) == 2:
        check_prior(index, row)
        _, D = predictions(index)
        ed = {k: F(3, 10**7) for k in D}
        tv = TV[index]
    else:
        D, ed, tv = {}, {}, F(0)
        for n in PROBES:
            j = 2+3*(n-1)
            p = SHIFT[n]
            D[n, 0], D[n, 2] = z[j:j+2]
            D[n, 1] = [(z[j+2][i]-p*p*z[j][i]-z[j+1][i])/(2*p) for i in I]
            ed[n, 0], ed[n, 2] = [eta1*SCALE[j+m] for m in Q]
            ed[n, 1] = (p*p*ed[n, 0]+ed[n, 2]+eta1*SCALE[j+2])/(2*p)
    t = 2/sum(F(14**k, factorial(k)) for k in range(51))
    tail = (2*t, (2*BAND+4)*t, (2*BAND**2+8*BAND+16)*t)
    temp = [1/b for a, b in states]
    for k, (C, (full, path, prior)) in enumerate(zip(yrows(row), nonlinear(index, scale))):
        norm = [sum(map(abs, col)) for col in C]
        mid = sum(dot(z[q], C[q]) for q in Q)
        center = sum(norm[q]*(eta0*SCALE[q]+tail[q]) for q in Q)
        for i, j in KIN:
            v = (C[1][i]-C[1][j])*(temp[i]-temp[j])*K
            mid += v
            center += abs(v)
        linear = tv*prior
        for n in PROBES:
            T = temp[n]
            w = h[idx(n, 1)]
            hi = 1/(states[n][1]-w)
            coef = [K*(C[1][n]-C[1][i+j-n]) for i, j in KIN if n in (i, j)]
            heat = sum(map(abs, coef))*w
            full += heat*(2*hi*hi-T*T)
            path += heat*(2*hi*T-T*T)
            for m in Q:
                j = idx(n, m)
                J = sum(dot(C[q], D[n, q+m]) for q in Q) - R*(j == k)
                if m:
                    J += sum(coef)*T*T
                ej = sum(norm[q]*ed[n, q+m] for q in Q)
                linear += (abs(J)+ej)*h[j]
                full += sum(norm[q]*tail[q+m] for q in Q)*h[j]
        span = center + linear + path
        lip = linear + full
        yield mid, span, lip, R*h[k] if k in I else None


def assess(index, Z, forward=False, precise=False):
    assert index in TV and len(Z) in (2, 8)
    assert all(len(r) == 4 and all(isinstance(x, F) for x in r) for r in Z)
    rows = list(terms(index, Z, forward, precise))
    ball = max((abs(mid)+span)/th for mid, span, lip, th in rows[:4])
    con = max(lip/th for mid, span, lip, th in rows[:4])
    P = F(".999")*(rows[4][0]-rows[4][1])-F(".0001")
    Qlo = rows[5][0]-rows[5][1]
    Qhi = rows[5][0]+rows[5][1]+F(".0004")
    Pstar, Qstar = direct()
    gain = P/Pstar.hi-1
    ok = max(ball, con) < 1 and gain > 0 and Qlo > 0 and Qhi < Qstar.lo
    return ok, (ball, con, P, Qlo, Qhi, gain)


@lru_cache(None)
def direct():
    return benchmark()


def report(index, Z, forward=False, precise=False):
    ok, values = assess(index, Z, forward, precise)
    def directed(x, upper):
        u = x*10**8
        w = u.__ceil__() if upper else u.__floor__()
        a, b = divmod(abs(w), 10**8)
        return ("-" if w < 0 else "") + f"{a}.{b:08d}"
    print(index, len(Z), "precise" if precise else "standard", "forward" if forward else "reading",
          "accept" if ok else "inconclusive",
          *(directed(x, j in (0, 1, 4)) for j, x in enumerate(values)))
    if forward:
        claims = {(1, 2, False): (".31710", "1.51751", ".0023"),
                  (1, 8, False): (".32049", "1.51798", ".0131"),
                  (8, 2, False): (".31889", "1.51725", ".0080"),
                  (8, 8, False): (".32053", "1.51787", ".0132"),
                  (8, 8, True): (".31664", "1.50697", ".0009")}
        p, q, g = map(F, claims[index, len(Z), precise])
        assert values[2] > p and values[4] < q and values[5] > g and p/q > F(".208")
    return ok


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--row", type=int, choices=(1, 8))
    parser.add_argument("--readings", type=Path, help="JSON of 2 or 8 rows of 4 normalized numbers")
    parser.add_argument("--precise", action="store_true", help="row 8, eight higher-precision masks")
    args = parser.parse_args()
    print("row drives plan test decision map contraction net_lower heat_lower heat_upper gain_fraction")
    if args.readings:
        if not args.row:
            parser.error("--readings requires a row number")
        data = json.loads(args.readings.read_text(), parse_float=F, parse_int=F)
        if not report(args.row, data, precise=args.precise):
            raise SystemExit(1)
    else:
        for index in (1, 8) if not args.row else (args.row,):
            Z = synth(index)
            for j in (2, 8):
                for forward in (False, True):
                    assert report(index, Z[:j], forward)
        if args.row in (None, 8):
            Z = synth(8, F(".001"))
            for forward in (False, True):
                assert report(8, Z, forward, precise=True)
