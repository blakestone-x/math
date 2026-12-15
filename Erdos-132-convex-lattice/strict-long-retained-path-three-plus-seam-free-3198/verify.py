"""Exact arithmetic checks for the strict long-retained-path contact ledger."""
from fractions import Fraction as F

assert __debug__
# p <= 1 - 2/sqrt(5) < 1/8; hence D < 11/10.
assert F(7, 8)**2 < F(4, 5)
assert 1 + F(1, 8) < F(11, 10)**2
assert F(1, 8)**2 < 3 * F(3, 25)**2   # p/sqrt(3) < .12
assert (F(11, 10) + F(3, 25))**2 < 2
assert (14 * F(3, 25) + F(22, 7) * F(11, 10))**2 < 32
assert F(15, 8)**2 > 3               # 9/(8 sqrt(3)) < sqrt(3) - 1

survivors = set()
for n in range(1, 27):
    for h in range(3, n//2+1):
        for a in range(2*h+6, n+1):
            for beta in range(1, h+1):
                # q below is beta minus the number of multiedge stars.
                for q in range(1, beta+1):
                    for i in range(n-a+1):
                        if i+beta > 2*h-1 or 2*i > n-2-a:
                            continue
                        assert i <= 5 and (h != 3 or i <= 4)
                        ell = 0 if i <= 2 else 1 if i == 3 else 2 if i == 4 else 4
                        for c in range(n-a-i+1):
                            for r in range(min(h, c//2)+1):
                                if i+beta+r > 2*h-1:
                                    continue
                                if 2*i > n-1-a-beta-c+r:
                                    continue
                                if 2*a+q+c-r <= n-3+ell:
                                    survivors.add((n,h,a,beta,q,i,c,r))
assert survivors == {(26,3,12,1,1,4,0,0)}
print("Exact angular, width, and separation bounds: PASS")
print("Only integer row (n,h,a,beta,beta-s*,i,c,r):",*sorted(survivors)[0])
print("All strict h>=3 contact-ledger cases checked.")
