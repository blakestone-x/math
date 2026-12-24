from fractions import Fraction as F
from math import gcd, ceil
from random import Random
rng = Random(1234)
tests = 0
for _ in range(350):
    a = F(rng.randint(-300, 300), rng.randint(1, 110))
    for b in range(2, 31):
        d = F(rng.randint(1, b-1), b)
        M = ceil(1/d)
        direct = F(0)
        grouped = {}
        for m in range(1, M):
            p = ceil(m*a)
            if a < F(p,m) <= a+d:
                direct += F(1,m)
                r = F(p,m)
                grouped[r] = grouped.get(r,F(0))+F(1,m)
        strip = {}
        for q in range(1,M+1):
            for p in range(ceil(a*q), int((a+d)*q)+2):
                if gcd(p,q)==1 and a < F(p,q) <= a+d:
                    h = max(0, ceil(1/(q*d))-1)
                    strip[F(p,q)] = sum((F(1,l*q) for l in range(1,h+1)),F(0))
        assert sum(strip.values(), F(0)) == direct
        assert {r:v for r,v in strip.items() if v} == grouped
        qstar = min(r.denominator for r in strip)
        selected = next(r for r in strip if r.denominator == qstar)
        for r in strip:
            if r != selected:
                assert r.denominator*qstar*d >= 1
        tests += 1
print("exact rational-proxy cases", tests, "all grouping identities, cutoff equalities, and other-fraction separation passed")
