"""Generate and bound normalized piecewise cubic nonnegative illumination spectra."""
from certify_moments import BAND, Q, I, SHIFT, SCALE, PROBES, F, load, fval
import argparse
from math import isqrt
import csv
from functools import lru_cache

H = F(1, 4)
GRID = 10**13
PARTS = 2*BAND*4


def sqrt_hi(x):
    return F(isqrt((x*GRID**2).__floor__())+1, GRID)


def shape_bound(index):
    states = load(index)["states"]
    # Full-line envelope using pi^2 < 10, exp(1/4) <= 4/3.
    def moments(a, b, p):
        m0 = 1/b
        m2 = ((p-a/b)**2+F(10, 3)/(b*b))/b
        m1 = sqrt_hi(m0*m2)
        return m0, m1+H*m0, m2+2*H*m1+H**2*m0

    bound = [sum(2*b**3 for a, b in states),
             sum(2*b**4*moments(a, b, 0)[1]+4*b**2 for a, b in states)]
    for n in PROBES:
        a, b = states[n]
        bound.append(b**3)
        for p in (0, SHIFT[n]):
            m0, m1, m2 = moments(a, b, p)
            bound.append(b**4*m2+16*b**3*m1+12*b**2*m0)
    return [v*H**4/720/(1-H)/s + 8*BAND/GRID for v, s in zip(bound, SCALE)]


@lru_cache(None)
def knots(index, x):
    vals = []
    for a, b in load(index)["states"]:
        f = fval(a+b*x)
        g = f*(1-f)
        vals.append((f, -b*g, g, b*g*(2*f-1)))
    return vals


def jet(index, j, x):
    tab = knots(index, x)
    if j == 0:
        return [(f, fp) for f, fp, g, gp in tab]
    if j == 1:
        return [(x*f, x*fp+f) for f, fp, g, gp in tab]
    n = 1+(j-2)//3
    m = (j-2) % 3
    _, _, g, gp = tab[n]
    p, d = [(1, 0), (x, 1), (x+SHIFT[n], 1)][m]
    out = [(F(0), F(0))]*4
    out[n] = (p*p*g, p*p*gp+2*d*p*g)
    return out


def panels(index, j):
    for k in range(PARTS):
        x = F(-BAND)+H*k
        left = jet(index, j, x)
        right = jet(index, j, x+H)
        for t, (z, a) in enumerate(((left, 0), (left, 1), (right, -1), (right, 0))):
            coeff = [(f+a*H*fp/3)/SCALE[j] for f, fp in z]
            base = min(coeff)
            if j >= 2:
                assert base == 0
            yield x, t, [F(round((p-base)*GRID), GRID) for p in coeff]


@lru_cache(None)
def statistics(index, j):
    total = spread = F(0)
    for x, k, z in panels(index, j):
        assert min(z) == 0
        total += H/4*sum(z)
        # At receiver i the effective phase multiplier is a difference of two
        # attenuated port contrasts, each attenuation within .01 of .99.
        bounds = []
        for i in I:
            a, b = [(2, 3), (2, 3), (0, 1), (0, 1)][i]
            bounds.append(F(".99")*abs(z[a]-z[b])+F(".01")*(abs(z[i]-z[a])+abs(z[i]-z[b])))
        spread += H/4*max(bounds)
    return total, spread


def dec(x):
    assert (x*GRID).denominator == 1 and x >= 0
    a, b = divmod(int(x*GRID), GRID)
    return f"{a}.{b:013d}"


def verify(index, writer=None):
    print("row  mask  incident_mass  phase_sensitivity  shape_error_bound")
    for j, shape in enumerate(shape_bound(index)):
        mass, sensitivity = statistics(index, j)
        print(index, j, *(f"{float(x):.10f}" for x in (mass, sensitivity, shape)))
        assert 0 < mass < 1
        assert shape < (F("0.00001") if j < 2 else F(".00005"))
        assert sensitivity <= (F(".5") if j < 2 else F("1"))
        if writer:
            for x, k, z in panels(index, j):
                writer.writerow([index, j, f"{float(x):.2f}", k] + [dec(t) for t in z])


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--csv", help="optional path to save the normalized controls")
    args = parser.parse_args()
    if args.csv:
        with open(args.csv, "w", newline="") as dest:
            w = csv.writer(dest)
            w.writerow(["row", "drive", "panel_start", "control", "H", "A", "B", "C"])
            for i in (1, 8):
                verify(i, w)
    else:
        for i in (1, 8):
            verify(i)
