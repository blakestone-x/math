"""Exact finite checks for tilt.md. Python 3.10+, standard library only."""
from fractions import Fraction as Q
from math import comb
from itertools import combinations, product


def upper_log(x):
    # 1 <= x <= 2. Sum 2 atanh(y) with an upper geometric tail.
    assert 1 <= x <= 2
    y = (x-1)/(x+1)
    n = 28
    lo = 2*sum(y**(2*i+1)/(2*i+1) for i in range(n))
    return lo + 2*y**(2*n+1)/((2*n+1)*(1-y*y))


def margins():
    h = upper_log(Q(2))
    assert h < Q(".693147180560")
    for r, t, p in [(Q(".8"), Q(".577"), Q("1.52")),
                     (Q(".9"), Q(".65"), Q(".9")+Q(2, 3))]:
        P = 1-t+t*upper_log(2*t)
        # G=3P-2t log 2. Use a certified lower bound for log 2.
        h0 = 2*sum(Q(1, (2*i+1)*3**(2*i+1)) for i in range(19))
        G = 3*P-2*t*h0
        assert p > 3*P and p >= r+Q(2, 3) and p > r+G
        print("r, t, upper bounds on 3P and G:", r, t, float(3*P), float(G))
    assert Q(".2")+Q(".8")*upper_log(Q("1.6")) < Q(".58")
    assert Q("2.5")+10*upper_log(Q("1.6")) < 8
    a = Q(1, 10**16)
    shift = Q(2, 10**9)
    t = Q(".5")+shift
    P = 1-t+t*upper_log(2*t)
    E = Q(".5")-P*(1-a-a/10**5)
    assert E > Q(".4")*a
    G = 3*P-2*t*h0
    g = Q(3, 2)-h-Q(1, 10**9)
    assert g > G+Q("5.59")*a+10*h*a/10**5+4*Q(1, 10**10)*Q(".154")
    # General a<=10^-16. Divide the required margins by sqrt(a).
    assert Q(".5")-Q(".04")>Q(".4")
    assert 2*h0*Q(".2")-(3*Q(".04")+Q("5.59")+10*h/10**5)/10**8 > Q(".1")
    assert 2*h0*Q(".2")-(2*Q(".04")+Q(".09"))/10**8 > Q(".1")
    print("Sharp cutoff and positive tilt margins verified with rational intervals")


def restart():
    t, a = Q(".553"), Q(".0098")
    h = upper_log(Q(2))
    h0 = 2*sum(Q(1, (2*i+1)*3**(2*i+1)) for i in range(19))
    P = 1-t+t*upper_log(2*t)
    I = P-t*h0
    G = 3*P-2*t*h0
    density = (Q(".5")-P*(1-a))/a
    assert density > Q(".225") > Q(".22")
    D = 2*I*(1-a)+Q(".09")*a
    B = ((G+Q(".004")*I)*(1-a)+
         a*(Q("1.13")+Q(".2")*(1-t)+Q(".09")+10*h/10**5))
    assert D < Q(".238") < Q(".24")
    assert B < Q(".748") < Q(".75")
    assert Q("1.2")*a + Q("1e-9") < Q(".025")
    assert 20*a == Q(".196") and 3*a < 1
    assert Q(".22")-Q(".21")-Q(".001")-Q("2.02")*Q(".002")>0
    print("Coarse pass bounds, density exponent below actual, test A and B costs above:",
          *(float(v) for v in (density, D, B)))


def bonf(allowed, hits, j, b):
    # Choose j allowed hits at distinct rational primes then sieve all
    # remaining primes, using the grouped count in each factor.
    total = 0
    for selected in combinations(range(len(hits)), j):
        expected = prod(allowed[i] for i in selected)
        remaining = [a for i, a in enumerate(hits) if i not in selected]
        value = 0
        for k in range(b+1):
            value += (-1)**k * sum(prod(c) for c in combinations(remaining, k))
        total += expected * value
    return total


def prod(values):
    z = 1
    for a in values:
        z *= a
    return z


def check_sieve():
    count = 0
    # Each coordinate gives no hit, one allowed, or one avoided.
    for model in product(range(3), repeat=5):
        allowed = [int(x == 1) for x in model]
        hits = [int(x != 0) for x in model]
        for j in range(6):
            event = int(2 not in model and sum(hits) == j)
            for b in [0, 2, 4]:
                assert bonf(allowed, hits, j, b) >= event
                assert bonf(allowed, hits, j, b+1) <= event
                count += 1
    print("Prescribed hit counts, paired upper/lower polynomial checks:", count)
    count = 0
    # Repeated hits on >=3b prime indices. Check the elementary
    # symmetric argument grouping equal weights by multiplicity.
    for b in [2, 4, 6, 8]:
        for n in range(3*b, 3*b+8):
            for repeated in range(n+1):
                for d in [2, 3, 20]:
                    terms = [sum(comb(repeated, j)*comb(n-repeated, k-j)*d**j
                                 for j in range(k+1)) for k in range(b+1)]
                    assert terms == sorted(terms)
                    assert sum((-1)**k*e for k, e in enumerate(terms)) >= 0
                    count += 1
    print("Nonnegativity checks with repeated hits at large support:", count)


if __name__ == "__main__":
    margins()
    restart()
    check_sieve()
    print("Finite checks only. No certification of asymptotics or external inputs.")
