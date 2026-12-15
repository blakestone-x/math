"""Exact small-width certificate and rational constant checks. Python >=3.9."""
from fractions import Fraction as Q
from functools import lru_cache
from math import comb, factorial, isqrt

if not __debug__:
    raise SystemExit("Do not use -O: this verifier uses assertions.")


def constants():
    """All exponential lower bounds here are finite Taylor sums at x>0."""
    def E(x):
        return sum(Q(x)**j / factorial(j) for j in range(25))
    lo, hi = Q(314, 100), Q(22, 7)  # classical lower and upper bounds for pi
    assert lo**2 / 8 > Q("1.23") and Q("2.5")**2 < 2*lo < 2*hi < Q("2.51")**2
    assert E(1) > Q(8, 3) and E(2) > 5 and E(3) > 20 and E(6) > 400 and E(8) > 2800
    assert 2 * (1 + 1/(E(3)-1)) < E(1)   # central dominance
    assert 2/(E(2)-1) < Q(1, 2)
    assert 4*(Q(1, 2)-1/(E(6)-1)) > 1 and 4*(1+1/(E(6)-1)) < Q("4.02")
    assert 4*(1-1/E(3)-1/(E(6)-1)) > Q("3.78")
    assert hi/3 + Q(1, 3) < Q("1.4") and 1-Q(".7")**2/2 > Q(".75")
    assert 1/(8*Q(".75")**3) < Q(".30")
    # n >= 599, m/n <= 1/2 initially and < 1/125 after the cut.
    for ratio, goal in [(Q(1, 2), Q(".38")), (Q(1, 125), Q(".899"))]:
        penalty = Q(".3")*(7*hi/(3*24) + 2*ratio)
        loss = 2*ratio*599/2800
        assert 1-penalty-loss > goal
    assert Q(".76")**2 * (lo/2)*Q(599, 600) * 2*200*E(1) > 25
    assert 400/hi > 127 and 127*Q(599, 600) > 125
    assert hi/6+Q(1, 600) < Q(".526")
    assert 1/(1-Q(".526")**2) < 2
    assert Q(".899")**2 * Q(599, 600) > Q(".89")**2
    assert Q(64, 27) < Q("1.54")**2
    assert Q("1.001")*Q("1.54")/(1-Q(1, 250)-Q(1, 127)) < Q("1.57")
    assert E(Q(7, 6)) > Q(16, 5)  # (3/2)log(16/5)<7/4
    assert Q("1.57")*Q("2.51") < 4 < E(Q("1.4"))
    assert Q(".89")*Q("2.5")*E(Q(".6")) > Q("4.02")
    assert Q("1.57")*Q("2.51") < Q("3.78")*E(Q(".05"))
    assert (Q("1.8")+6)**2 < 200 and Q("1.8")+6 < 200
    for t, bound in [(Q(1, 2), Q(".525")), (Q(1, 60), Q(".501"))]:
        assert Q(1, 2) + t*t/12 + t**4/(30*(1-t*t)) < bound
    # A lower bound c*W - log(W)/2 for F, increasing for W >= W0.
    for x, coeff, W0, cost, target in [
        ("1.5", ".525", 127, 5, "3.15"), ("1.53", ".501", 127, 5, "1.8"),
        ("1.55", ".501", 386, 6, "1.8")
    ]:
        c = Q("1.23")-Q(coeff)*Q(x)**2
        assert c*W0 > Q(1, 2) and E(cost) > W0
        assert c*W0-Q(cost, 2) > Q(target)
    assert 51*Q(1, 99) < Q(".516") and 151*Q(1, 99) < Q("1.53")
    assert 3*Q(".516") < Q("1.55") and 200/Q(".516") > 386
    assert hi / (2*100) < Q(1, 60)
    print("Rational checks on all numerical margins: PASS")


def prime(l):
    return l >= 2 and all(l % j for j in range(2, isqrt(l)+1))


@lru_cache(None)
def digit_row(d, l):
    return [comb(d, j) % l for j in range(d+1)]


@lru_cache(None)
def powers(m, l):
    return [pow(j, m, l) for j in range(1, l)]


def survivors(P, signs, ms, l):
    """Lucas support gives exactly the indices nonzero modulo the test prime l."""
    n = len(signs)*P-1
    support = [(0, 1)]
    step = 1
    while n:
        n, d = divmod(n, l)
        line = digit_row(d, l)
        support = [(u+j*step, v*c % l) for u, v in support for j, c in enumerate(line)]
        step *= l
    h = [0]*l
    for k, c in support:
        i, r = divmod(k, P)
        h[c] += (-1 if r % 2 else 1)*signs[i]
    ok = {m for m in range(1, l-1, 2)
          if sum(x*y for x, y in zip(h[1:], powers(m, l))) % l == 0}
    return [m for m in ms if m % (l-1) in ok]


def direct_checks():
    # Independent direct binomial sums, no Lucas or exponent-period reduction.
    total = 0
    for P, signs in [(5, [1, 1, 1]), (11, [1, -1, 1, 1, 1, 1, 1, -1, 1]),
                     (19, [1, -1, 1]), (25, [1, -1, 1, -1, 1])]:
        # Last row also exercises a composite width; these are test sign vectors.
        n = len(signs)*P-1
        for l in [7, 13, 31, 61]:
            ms = list(range(1, 2*l+4, 2))
            direct = [m for m in ms if sum(
                (-1)**(k % P)*signs[k//P]*pow(comb(n, k), m, l)
                for k in range(n+1)) % l == 0]
            assert direct == survivors(P, signs, ms, l)
            total += len(ms)
    print("Direct checks of the Lucas/period filter:", total)


def finite_width():
    primes = (31, 37, 41, 43, 47, 53, 59, 61)
    assert all(prime(l) for l in primes)
    count = [0]*(4+len(primes))
    for p in range(5, 200, 2):
        if not prime(p):
            continue
        v = p-1
        while v % 2 == 0:
            v //= 2
        P = p
        while P < 200:
            for a in range(3, p, 2):
                count[0] += 1
                s = [pow(comb(a-1, j), v, p) for j in range(a)]
                if any(y not in (1, p-1) for y in s):
                    continue
                s = [1 if y == 1 else -1 for y in s]
                count[1] += 1
                j = max((r for r in range(1, a//2+1) if s[r] == s[r-1]), default=0)
                if j == 0:
                    continue
                ell = a-2*j
                if ((ell+1)//2-(P-1)//2) % 2:
                    continue
                count[2] += 1
                ms = range(3, (a*P+1)//2, 2)
                count[3] += len(ms)
                for idx, l in enumerate(primes):
                    if not ms:
                        break
                    ms = survivors(P, s, ms, l)
                    count[4+idx] += len(ms)
                assert not ms, (p, P, a, ms)
            P *= p
    print("Configurations (all, real signs, mismatch+parity):", *count[:3])
    print("Odd exponents before modular tests:", count[3])
    print("Survivors by modulus:", dict(zip(primes, count[4:])))
    assert count == [2058, 1078, 697, 1859332, 263062, 39005, 11038, 581, 43, 22, 1, 0]


if __name__ == "__main__":
    constants()
    direct_checks()
    finite_width()
