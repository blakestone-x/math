"""Regression checks for one-probe.md. Python 3.11+, no dependencies.

This finite grid is not a proof. The symbolic inequalities and limiting
argument do not rely on a numerical sweep.
"""
from fractions import Fraction as Q
from itertools import product
from collections import Counter


def price(a, s, t):
    endpoint = a + s
    d = a + s*t
    if 0 <= endpoint <= 1:
        return ("inside lower", Q(0)) if a >= 0 else ("inside upper", 1-t)
    if a == 0:
        return "extremal", None
    if (endpoint > 1 and a > 0) or (endpoint < 0 and a < 0):
        return "both blocked", -(endpoint-1)*d/a
    if endpoint < 0:
        alpha, r = -s, -a/s
        shift = False
    else:
        alpha, r = s-1, -a/(s-1)
        shift = True
    tau = alpha*r/(1+alpha)
    assert 0 < tau < r < 1
    w = (1-r)*(t-tau)/(r-tau)
    return ("colder",1-t-w) if shift else ("hotter",w)


def check(a,s,t):
    kind,w = price(a,s,t)
    d = a + s*t
    if w is None:
        if t != 0:
            assert d > max(0,t) or d < min(0,t)
        return kind
    # After swapping the two external populations within the window, check
    # that prices and assigned occupations have compatible weak orders.
    assigned = [t,d,Q(0)] if 0<t<1 else [Q(0),d,t]
    p = [Q(0),w,1-t]
    for i in (0,1,2):
        for j in range(i):
            assert (p[i]-p[j])*(assigned[i]-assigned[j]) <= 0, (a,s,t,kind)
    return kind


def main():
    if not __debug__:
        raise RuntimeError("Run with assertions enabled")
    args = [Q(j,4) for j in range(-12,13)]
    times = [Q(j,8) for j in range(-8,17)] + [Q(-100),Q(100)]
    checks = Counter(check(a,s,t) for a,s,t in product(args,args,times))
    assert len(checks)==6
    print("PASS",sum(checks.values()),"rational price tests",dict(sorted(checks.items())))

    # Unequal-mode limiting construction. Integrands are divided by c q g(v).
    direct = lambda z: Q(z)
    scarce = lambda z: Q(z+3,2)
    spare = lambda z: Q(z-3,2)
    widths = {1:Q(5,32),9:Q(1,32)}
    for degree in (0,1):
        assert sum(z**degree*scarce(z)*w for z,w in widths.items()) == 4**degree*spare(4)
    assert scarce(1)*scarce(9)*(9-1)==96
    change = [sum(z**degree*(scarce(z)-direct(z))*w for z,w in widths.items())
              for degree in (0,1)]
    assert change == [Q(1,16),Q(-11,16)]
    print("PASS unequal-mode balances, Jacobian and signed changes",*change)


if __name__ == "__main__":
    main()
