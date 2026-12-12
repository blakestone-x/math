"""Test the necessary geometric-point condition of Xie v2, Lemma 8.1(2).

All bounds are exact. Run python3 seam.py with assertions enabled.
"""
from fractions import Fraction as F

if not __debug__:
    raise SystemExit("Enable assertions.")


def exp_interval(x, degree=300):
    """Taylor polynomial and the first omitted term times a geometric sum."""
    term = total = F(1)
    assert 0 < x < degree + 2
    for j in range(1, degree + 1):
        term *= x / j
        total += term
    tail = term * x / (degree + 1) / (1 - x / (degree + 2))
    return total, total + tail


n = 331
rows = [[1]]
for m in range(1, n + 1):
    old = rows[-1] + [0]
    rows.append([0] + [k * old[k] + (m + 1 - k) * old[k-1] for k in range(1, m+1)])

c = [sum(rows[n][k] * rows[k][j] for k in range(j, n+1)) for j in range(n+1)]
assert c[0] == 0 and min(c[1:]) > 0 and c[n] == 1

lo, hi = F("40.2"), F("42.75")
assert exp_interval(F("5.80"))[1] < n < exp_interval(F("5.81"))[0]
assert lo**2 < F(".85") * n * F("5.80")
assert hi**2 > F(".95") * n * F("5.81")
low = exp_interval(2*lo)[0]
high = exp_interval(2*hi)[1]
for j in range(2, n):
    if j <= 317:
        assert c[j-1] < c[j+1] * low
    else:
        assert c[j-1] > c[j+1] * high
print("n = 331. The proposed interval is contained in (40.2, 42.75).")
print("2 <= j <= 317: log(tau_j) < 40.2")
print("318 <= j <= 330: log(tau_j) > 42.75")
print("Number of geometric points in the proposed interval: 0.")
