"""Exact binomial lower certificates for the iid coverage shortfall."""
from fractions import Fraction as F
from math import isqrt, comb
from check_bisection import construction, probes, accepted


def bound(h):
    N = 10*h
    delta = F(1,10*(1+isqrt(N-1)))
    p = F(1,10) + delta
    a, b = p.numerator, p.denominator
    # Sum integer weights up to h-1, using consecutive binomial ratios.
    w = (b-a)**(N-1)
    total = w
    for j in range(1,h):
        w, remainder = divmod(w*(N-j)*a,j*(b-a))
        assert remainder == 0
        total += w
    probability = F(total,b**(N-1))
    assert probability >= F(115,1000)
    excess = delta*(10*probability-1)/9
    assert excess > 0 and 1200**2*N*excess**2 >= 1
    print(f"N={N} P(first count below h)={float(probability):.9f} "
          f"coverage at most {float(F(9,10)-excess):.9f} (rounded)")


if __name__=="__main__":
    if not __debug__:
        raise RuntimeError("Use assertions")
    rows, z = construction(10)
    assert all(accepted(row,F(999,1000)) for row in rows)
    assert all(not accepted(row,z[0]) for row in rows[5:])
    assert all(accepted(row,F(1499,2000)) for row in rows)
    for j in range(1,11):
        assert [i+1 for i,row in enumerate(rows) if not accepted(row,probes(j))] == [j]
    assert F(comb(40,4)*9**36,10**40) < F(21,100)
    x = F(1,9)
    assert x+x*x/(2*(1-x)) < 4*F(175,1000)**2
    for h in (1,2,3,4,10,100,1000):
        bound(h)
