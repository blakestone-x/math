"""Rational guards and an independent six-turn word check for batch 3008."""
from fractions import Fraction as Q
from itertools import product
from collections import Counter

if not __debug__:
    raise RuntimeError("Checks require assertions enabled.")


def f(v):
    return Q(v, 1000)


d, e = f(1076), f(1078)
ml, mu = Q(1, 13), f(79)


def q_below(t, a):
    # q(t, sqrt(t*(t-1))) < a iff the squared positive comparison holds.
    p = t*t - 1 - a*a
    assert p > 0 and t*(t-1) < 4
    assert p*p < a*a*(4 - t*(t-1))


def cos_lower(z):
    assert 0 < z < 1
    return 1 - z**2 / 2 + z**4 / 24 - z**6 / 720


q_below(d, ml)
q_below(e, mu)
for t, psi, tau in ((d, f(378), f(266)), (e, f(382), Q(2695, 10000))):
    assert cos_lower(psi) > 1/t
    assert cos_lower(tau) > (t+1)/(2*t)
ceil_pi, slack = Q(22, 7), f(35)
assert 4*f(382) + 6*Q(2695, 10000) > ceil_pi
assert ceil_pi - 4*f(378) - 6*f(266) < slack < ml/e
assert e*slack < f(38)
assert Q(17321, 10000)**2 > 3
assert (2 + Q(17321, 10000))*mu**2 < f(153)**2
print("D in (1.076,1.078); m in (1/13,.079); slack <.035; second rank <.153")

# A1..A7, B2..B4, C1..C2. All bounds are strict apart from the identity A3.
assert f(990)**2 < (3+1/e)/4 < (3+1/d)/4 < f(992)**2
lo, hi = f(854), f(859)
assert lo < 1-2*mu*f(992)/d < 1-2*ml*f(990)/e < hi
xl, xu = f(285), f(291)
assert xl**2 < d*(d-1) < e*(e-1) < xu**2


def enclose(a, u, v, b):
    assert f(a) < u <= v < f(b)
    return f(a), f(b)


A = {1: (d, e), 2: (xl, xu), 3: (Q(1), Q(1))}
A[4] = enclose(548, (1+1/e)*xl, (1+1/d)*xu, 562)
A[5] = enclose(849, 1+1/e-e, 1+1/d-d, 854)
A[6] = enclose(770, (2/e+1/e**2)*xl, (2/d+1/d**2)*xu, 800)
A[7] = enclose(637, 2/e+1/e**2-e-1, 2/d+1/d**2-d-1, 647)
B, C = {}, {}
for k, a, b in ((2, 274, 282), (3, 927, 931), (4, 512, 527)):
    u, v = A[k]
    assert f(a)**2 < ml**2 + lo*u*u < mu**2 + hi*v*v < f(b)**2
    B[k] = f(a), f(b)
C[1] = enclose(918, lo*d, hi*e, 927)
C[2] = enclose(243, lo*xl, hi*xu, 250)
assert f(811) <= A[5][0]-f(38) < A[5][1]+f(38) <= f(892)
assert Q(1)-f(38) == f(962)


# Equality at a shared endpoint is safe: B3 and C1 are open intervals;
# the perturbed three-edge chord is strictly below 1 by the missing mark.
def separate(rows):
    rows.sort()
    assert rows[0][0] > f(153)
    assert all(p[1] <= q[0] for p, q in zip(rows, rows[1:]))


separate(list(A.values()) + list(B.values()) + list(C.values()))
separate([A[j] for j in range(1, 5)] + [B[2], B[3], C[1], C[2],
                                        (f(811), f(892)), (f(962), Q(1))])
print("12 separate uniform bands; 10 separate terminal bands with perturbations")

# X = selector (necessarily T), T = other tau, F = non-tau.
# Only a lower bound on missing switches is needed; extra failures are allowed.
counts = Counter()
for w in product("XTF", repeat=6):
    b = w.count("X")
    if b < 2:
        continue
    forced_high = [v == "F" and ((j > 0 and w[j-1] != "F") or
                                       (j < 5 and w[j+1] != "F"))
                   for j, v in enumerate(w)]
    missing = sum(((w[j] == "F") != (w[j+1] == "F")) or
                  (forced_high[j] and forced_high[j+1])
                  for j in range(5))
    if b < 2+missing:
        continue
    if "F" not in w:
        counts["all T"] += 1
    elif any("F" not in w[j:j+5] and w[j:j+5].count("X") >= 2
             for j in range(2)):
        counts["five T"] += 1
    elif any("F" not in w[j:j+4] and w[j:j+4].count("X") >= 3
             for j in range(3)):
        counts["four T"] += 1
    else:
        assert any("F" not in v[:3] and v[:3].count("X") >= 2
                   and v[3] == "F" for v in (w, w[::-1])), w
        counts["three T"] += 1
print("Eligible role words, reversals included:", sorted(counts.items()))
