"""Verify the rational counterexample's finite calculations. Python 3.11+, stdlib."""

import json
from fractions import Fraction as F
from math import factorial
from pathlib import Path

if not __debug__:
    raise RuntimeError("Use Python without -O to keep all checks enabled")

data = json.loads(Path(__file__).with_name("witness.json").read_text())
hot, cold = (F(data["temperatures"][i]) for i in "HC")
bias = F(data["bias"])
e = F(data["epsilon"])
g = 1 / cold - 1 / hot
h = 1 / (hot * g)
v = bias / (hot - cold)
assert (hot, cold, v, h, g, e) == (2, 1, 3, 1, F(1, 2), F(1, 100))
s = {"H": F(0), "A": e, "B": 2 * e, "C": F(1)}
r = {"H": F(0), "A": e**2, "B": -(e**2), "C": F(0)}
assert all(g * (h + a) > 0 for a in s.values())
D = 2 - 3 * e
targets = dict(HC=F(1, 2), HA=F(1, 3), HB=F(2, 3),
               AC=(1-e)/D, BC=(1-2*e)/D, AB=-1/(3*D))
particle = dict.fromkeys(s, F(0))
moment = dict.fromkeys(s, F(0))
zs = {}
total_cap = F(0)
for edge, *row in data["rows"]:
    i, j = edge
    z, x, q, cap = map(F, row)
    d = s[j] - s[i]
    assert d > 0 and q == targets[edge] and q != 0
    assert x == v + (h+s[i])*z + r[i] == v + (h+s[j])*z + r[j]
    assert abs(x-v) <= F(203, 10000)
    assert edge not in zs
    zs[edge] = z
    particle[i] += q
    particle[j] -= q
    moment[i] += q*z
    moment[j] -= q*z
    assert cap > 0 and d * abs(q)**3 < cap**2
    total_cap += cap

assert sorted(zs, key=zs.get) == ["HA", "BC", "HC", "AC", "HB", "AB"]
assert len(set(zs.values())) == 6
assert all(a == 0 for a in moment.values())
assert particle == {"H": F(3, 2), "A": 0, "B": 0, "C": F(-3, 2)}
det = (zs["AC"] - zs["HA"]) * (zs["BC"] - zs["HB"])
assert det != 0  # remaining Jacobian factors have nonzero signs by construction
print("PASS  six distinct crossings and four floating balances")
print(f"PASS  nonzero reduced Jacobian determinant up to sign, {det}")
assert 1 / (1 - F(203, 20000)) < F(1011, 1000)
assert total_cap * F(1011, 1000) < F(6, 5)
assert sum(F(3**k, factorial(k)) for k in range(9)) > 20
lower = particle["H"]**3 * F(5, 6)**2 * F(20, 21)**2
assert lower == F(625, 294) > 2
print(f"PASS  arithmetic for strict coefficient lower bound {lower} times K*")
