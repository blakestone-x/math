"""Exact fixed-witness proof of N_3(B) < N_4(B) on a B interval.

This checker consumes the reviewed public ``b1000-sharp`` package by content
hash.  It does not optimize, interpolate numerical samples, or claim that a
certificate support is an optimizer support.  Python 3.10+; assertions must be
enabled.  The optional --quick flag skips only the already reviewed,
B-independent all-shell dual replay.
"""
from argparse import ArgumentParser
from fractions import Fraction as Q
from hashlib import sha256
from pathlib import Path
import importlib.util
import json
import math
import os
import sys

if not __debug__:
    raise RuntimeError("Run with assertions enabled (do not use python -O).")
sys.set_int_max_str_digits(0)

HERE = Path(__file__).resolve().parent
EXPECTED = {
    "independent_nine_shell.py":
        "56a72df9abb1dc22e1fb8a4e923002332d8150626e2d44d495f0aab2b407f0ec",
    "B1000D3.json":
        "746c5b8144213e0084fd25557b59c626cb0e2916b58e7f06badac81ed09ecf28",
    "dim4-1000.json":
        "2292722552351d6d7c864a5ccdfbeb34af8c436b17708f8296bfc14bcfcf46ad",
}
N, P, Z, Y = 10, 10**25, 10**12, 10**20
BMIN = Q(1999993, 2000)
BMAX = Q(2000007, 2000)


def digest(path):
    return sha256(path.read_bytes()).hexdigest()


def find_source(argument):
    if argument:
        candidates = [Path(argument)]
    elif os.environ.get("B1000_SHARP_DIR"):
        candidates = [Path(os.environ["B1000_SHARP_DIR"])]
    else:
        candidates = [HERE.parent / "b1000-sharp"]
    for candidate in candidates:
        if all((candidate/name).is_file() for name in EXPECTED):
            return candidate.resolve()
    raise FileNotFoundError(
        "Pass --source PATH (or B1000_SHARP_DIR) naming the public "
        "stochastic-wall-transport/dimension/b1000-sharp directory.")


def add(a, b):
    out = [Q(0)] * max(len(a), len(b))
    for i, x in enumerate(a):
        out[i] += x
    for i, x in enumerate(b):
        out[i] += x
    return out


def mul(a, b):
    out = [Q(0)] * (len(a)+len(b)-1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            out[i+j] += x*y
    return out


def derivative(a):
    return [Q(i)*a[i] for i in range(1, len(a))]


def integral01(a):
    return sum((x/Q(i+1) for i, x in enumerate(a)), Q(0))


def subcell(a, j):
    """Coefficients of a((j+y)/N), as a polynomial in y."""
    out = [Q(0)]
    for degree, coefficient in enumerate(a):
        term = [Q(0)]*(degree+1)
        for i in range(degree+1):
            term[i] = (coefficient*math.comb(degree, i)
                       * j**(degree-i)/N**degree)
        out = add(out, term)
    return out


def ceiling(x):
    return -(-x.numerator//x.denominator)


def primal_lower(source, B):
    """Exact D4 fixed-shape lower certificate, scaled to budget B."""
    z, vectors, scale, rows = json.loads((source/"dim4-1000.json").read_text())
    radii2 = [sum(a*a for a in vector) for vector in vectors]
    assert z[0] == 0 and z[-1] == Z//2 and len(rows) == len(radii2)
    panels, energy_units = [], 0
    for panel, (left, right) in enumerate(zip(z, z[1:])):
        width = Q(right-left, Z)
        cubics = []
        for radius2, row in zip(radii2, rows):
            a, u, c, v = (Q(q, Y) for q in row[2*panel:2*panel+4])
            hu, hv = width*u, width*v
            cubic = [a, hu, 3*(c-a)-2*hu-hv,
                     2*(a-c)+hu+hv]
            cubics.append(cubic)
            first = derivative(cubic)
            second = derivative(first)
            energy = width*radius2*integral01(mul(cubic, cubic))
            energy += Q(2)/width*integral01(mul(first, first))
            energy += Q(1, radius2)/width**3*integral01(mul(second, second))
            # Reflection is included.  Upward rounding gives E <= Ebar.
            energy_units += ceiling(2*P*energy)
        panels.append((width, cubics))
    ebar = Q(energy_units, P)

    # Scaling velocities by B/sqrt(Ebar) is feasible because E <= Ebar.
    # The covariance factor 1/2 gives coefficient B^2/(2 Ebar).
    covariance_budget = B*B/Q(2)
    resistance = Q(0)
    for width, cubics in panels:
        for j in range(N):
            conductivity = [Q(1)]
            for cubic in cubics:
                w = subcell(cubic, j)
                conductivity = add(
                    conductivity,
                    [covariance_budget*q/ebar for q in mul(w, w)])
            conductivity += [Q(0)]*(7-len(conductivity))
            mean = integral01(conductivity)
            variance = integral01(mul(conductivity, conductivity))-mean*mean
            bernstein = [
                sum((conductivity[i]*math.comb(k, i)/math.comb(6, i)
                     for i in range(k+1)), Q(0))
                for k in range(7)]
            lower = min(bernstein)
            assert lower > 0 and variance >= 0
            reciprocal = 1/mean+variance/(lower*mean*mean)
            resistance += 2*width*reciprocal/N
    assert resistance > 0
    return 1/resistance, energy_units


def dual_data(source, replay_spectrum):
    code = source/"independent_nine_shell.py"
    spec = importlib.util.spec_from_file_location("nine_shell", code)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    raw_bytes = (source/"B1000D3.json").read_bytes()
    raw = json.loads(raw_bytes)
    cells, max_h2, I, J = module.prepare(raw)
    lam = Q(raw["l"], raw["scale"])*(1+Q(1, 80000))
    if replay_spectrum:
        cutoff = int(max_h2/lam)
        calls, blocks, leaves, represented = module.cover_spectrum(
            cells, cutoff, lam)
        assert represented and not (set(represented)-set(leaves))
        print("spectrum", cutoff, calls, blocks, len(leaves),
              sorted(represented.items()))
    return I, J, lam, sha256(raw_bytes).hexdigest()


def dual_upper(B, I, J, lam):
    # Feasibility is B-independent; only this objective depends on B.
    return (J+B*B/Q(2)*lam)/(I*I)


def fingerprint(label, value):
    numerator, denominator = str(value.numerator), str(value.denominator)
    token = sha256((numerator+"/"+denominator).encode()).hexdigest()
    print(label, "numerator_digits", len(numerator),
          "denominator_digits", len(denominator), "sha256", token)


def main():
    parser = ArgumentParser()
    parser.add_argument("--source", help="path to public b1000-sharp package")
    parser.add_argument("--quick", action="store_true",
                        help="skip only the B-independent spectral replay")
    args = parser.parse_args()
    source = find_source(args.source)
    print("source directory", source.name)
    for name, expected in EXPECTED.items():
        got = digest(source/name)
        print("sha256", name, got)
        assert got == expected, (name, got)

    I, J, lam, witness_hash = dual_data(source, not args.quick)
    lower, energy_units = primal_lower(source, BMIN)
    upper = dual_upper(BMAX, I, J, lam)
    gap = lower-upper

    # Compact exact chain; the full large rationals are fingerprinted below.
    lower_threshold = Q(3396569, 12500)       # 271.72552
    upper_threshold = Q(135862713, 500000)    # 271.725426
    assert lower > lower_threshold > upper_threshold > upper
    assert lower_threshold-upper_threshold == Q(47, 500000)
    assert gap > Q(47, 500000)

    print("B interval", BMIN, BMAX)
    print("dual witness sha256", witness_hash)
    print("rounded energy units", energy_units)
    fingerprint("L4(Bminus) exact", lower)
    print("U3(Bplus) exact", upper.numerator, upper.denominator)
    fingerprint("uniform gap exact", gap)
    print("endpoint decimals", float(lower), float(upper), float(gap))
    print("strict rational chain", lower_threshold, upper_threshold)
    print("uniform exact gap lower bound", 47, 500000)
    print("VERIFIED: N3(B) < N4(B) throughout the closed interval")


if __name__ == "__main__":
    main()
