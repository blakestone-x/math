"""99% simultaneous interval plan, robust integer reduction and conditional release."""
from certify_moments import F, allowances, I, load, report, synth
from math import factorial
import argparse
import json
from pathlib import Path

UNIT = F(1, 10**8)


def parameters(index, count, j, precise=False):
    # One prespecified row and one prespecified mask count.
    assert count in (2, 8) and 0 <= j < count
    L = F("7.4") if count == 2 else F("8.8")
    assert sum(L**k/factorial(k) for k in range(32)) > 2*4*count*100
    q = int(j >= 2)
    sigma = load(index)["sigma"]
    V = (sigma*(F(".5") if not q else 1))**2 + (F(".0005") if q else F(".0001"))**2
    eta = allowances(index, count, precise)[q]
    shape, system = [(F(".000010"), F(".0000199")), (F(".000050"), F(".0000999"))][q]
    t = eta-shape-system-10*UNIT
    assert t > 0
    n = (2*L*(1+V/(t*t))).__ceil__()
    lam = t/(V+t*t)
    return n, lam, V, t


def estimate(values, lam):
    """Each input is an integer in units of 1e-8. Find a monotone score crossing."""
    a, b = (lam*UNIT).as_integer_ratio()
    limit = 5*b**3
    square = 6*b*b

    def score(x):
        score = 0
        for v in values:
            u = a*(v-x)
            if u >= b:
                score += limit
            elif u <= -b:
                score -= limit
            else:
                score += u*(square-u*u)
        return score

    lo = min(values)-1
    hi = max(values)
    while hi-lo > 1:
        m = (hi+lo)//2
        if score(m) <= 0:
            hi = m
        else:
            lo = m
    assert score(lo) > 0 and score(hi) <= 0
    return hi*UNIT


def reduce(index, frames, precise=False):
    """Drive x repetition x four centered, dark-subtracted normalized integer readings."""
    count = len(frames)
    assert count in (2, 8)
    out = []
    for j, series in enumerate(frames):
        n, lam, V, t = parameters(index, count, j, precise)
        assert len(series) == n
        assert all(len(r) == 4 and all(type(u) is int for u in r) for r in series)
        out.append([estimate([r[i] for r in series], lam) for i in I])
    return out


def run():
    print("row drives n_center n_derivative signal_exposures plus_equal_dark")
    for i in (1, 8):
        for count in (2, 8):
            n0 = parameters(i, count, 0)[0]
            n1 = parameters(i, count, 2)[0] if count == 8 else 0
            n = 2*n0+(count-2)*n1
            print(i, count, n0, n1, n, 2*n)

    nc = parameters(8, 8, 0, True)[0]
    nd = parameters(8, 8, 2, True)[0]
    n = 2*nc+6*nd
    print(8, 8, nc, nd, n, 2*n, "precise")

    # Test all integer score branches and translation covariance.
    x = [-10**12, 0, 10, 20, 10**12]
    lam = parameters(8, 2, 0)[1]
    for drift in (0, 10**9):
        assert estimate([v+drift for v in x], lam) == (10+drift)*UNIT
    frames = [[[round(t/UNIT) for t in row]]*parameters(8, 8, j)[0]
              for j, row in enumerate(synth(8))]
    assert report(8, reduce(8, frames))


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--row", type=int, choices=(1, 8))
    parser.add_argument("--frames", type=Path, help="integer JSON array, drive by exposure by port")
    parser.add_argument("--precise", action="store_true", help="row 8, eight higher-precision masks")
    args = parser.parse_args()
    if args.frames:
        if not args.row:
            parser.error("--frames requires a row number")
        if not report(args.row, reduce(args.row, json.loads(args.frames.read_text()), args.precise),
                      precise=args.precise):
            raise SystemExit(1)
    else:
        run()
