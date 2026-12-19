"""Independent enumeration of asymptotic allocations for k=1,...,100."""
from fractions import Fraction as F
from functools import lru_cache

if not __debug__:
    raise RuntimeError('Use Python with assertions enabled')


@lru_cache(maxsize=None)
def comparison(weight_twice, degree, log_power):
    return F(weight_twice, 2 * degree), F(log_power, degree)


def trial(w, n, h, s):
    # Eliminate G by comparing each lower endpoint with each upper endpoint.
    # h,s are ordinary minima. w is twice the distinguished weight.
    lower = [comparison(0, 1, 1), comparison(w, 2+2*n, 1+2*n)]
    for wi, c in ((2, h), (1, s)):
        lower.append(comparison(wi, 1+2*c, 2*c))
        lower.append(comparison(w+wi, 2+2*n+2*c, 2*n+2*c))
    return max(lower)


def assignments(k):
    for w in (1, 2):
        nh, ns = (1, 6) if w == 2 else (2, 5)
        for h in range((k-1)//nh+1):
            budget = k-1-nh*h
            for s in range(budget//ns+1):
                # Moving any surplus in a class above its minimum to the
                # distinguished change weakly relaxes all requirements.
                n = budget - ns*s
                yield trial(w, n, h, s)


def inverse(k):
    m, i = divmod(k-1, 10)
    table = [(1, 0), (F(4,3), 0)] + [(2, 0)]*5
    table += [(F(8,3), F(4,3)), (3, 2), (4, F(8,3))]
    a, b = table[i]
    return 4*m+a, 4*m+b


for k in range(1, 101):
    power, correction = min(assignments(k))
    A, B = 1/power, correction/power
    assert (A, B) == inverse(k)
    if k <= 10 or k % 10 == 0:
        print(k, A, B)
print("Verified exact allocation exponents for all 100 budgets.")
