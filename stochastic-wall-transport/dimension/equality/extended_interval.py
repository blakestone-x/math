"""Exact scalar transfer enlarging the certified equality interval around B=12.

Run reunion.py first.  The I,J values below are its second, independently
constructed step function (N=320).  This script uses rational arithmetic only.
"""
from fractions import Fraction as Q
from math import comb
from pathlib import Path
import json
import sys

if not __debug__:
    raise RuntimeError("Run with assertions enabled")

I = Q(388923826872660301862651943,
      32000000000000000000000000)
J = Q(27952852037939551517196693296569358314419,
      160000000000000000000000000000000000000)
assert I > 0

def reconstruct(path):
    """Recompute I,J directly from 1200.json, independently of reunion.py."""
    mesh, radii, _, rows = json.loads(path.read_text())
    Z, N, G, B = 10**12, 320, 10**12, 1200
    scale = 3 * Z * 10**20
    amplitude = 2029850022 * 1000000006790 // 10**8
    assert radii == [5] and len(rows) == 1
    total_i = total_j = total_width = 0
    for left, right, i in zip(mesh, mesh[1:], range(len(mesh)-1)):
        width = right-left
        a, u, c, v = rows[0][2*i:2*i+4]
        bernstein = [3*Z*a, 3*(3*Z*a+width*u),
                     3*(3*Z*c-width*v), 3*Z*c]
        for cell in range(N):
            odd = 2*cell+1
            value = sum(x*odd**r*(2*N-odd)**(3-r)
                        for r, x in enumerate(bernstein))
            den = 20000*(scale*(2*N)**3)**2
            g = amplitude*den//(den+B*B*value*value)
            assert g > 0
            total_i += width*g
            total_j += width*g*g
            total_width += width
    assert 2*total_width == Z*N
    return (Q(2*total_i, Z*N*G), Q(2*total_j, Z*N*G*G))

if len(sys.argv) > 1:
    recovered = reconstruct(Path(sys.argv[1]))
    assert recovered == (I, J)
    print("Reconstructed I,J from", sys.argv[1])
L = Q(1670126548991, 10**12)
U = (J + 72) / I**2

# Directed square-root surrogates.
eps = Q(279, 20_000_000)     # sqrt(U-L) < 0.00001395
osc = Q(171, 400)            # ||h-1|| < osc-eps < osc
delta = Q(1, 160)            # new half-width in b=B^2/2
drift = eps + osc * delta / 72

assert 0 < U - L < eps**2
assert 0 < J / I**2 - 1 < (osc - eps)**2

# reunion.py proves M_t(g) <= 0.9996 for every positive integer t != 25.
# 0.9998 is a directed upper bound for its square root.
assert Q(9998, 10000)**2 > Q(9996, 10000)
other = (J / I**2 + 2 * osc * drift + drift**2
         + 72 * (Q(9998, 10000) / I + drift / 4)**2)
assert other < L

print("base dual gap below eps^2:", U - L, "<", eps**2)
print("drift bound:", drift)
print("omitted-shell objective:", other, "<", L)
print("Certified equality for |b-72| <= 1/160.")
print("Equivalently sqrt(144-1/80) <= B <= sqrt(144+1/80).")
