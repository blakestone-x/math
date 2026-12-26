"""Sanity checks for the proposed subcritical list-rate formula. Python 3 only.

Enumerate the digit blocks that have no simultaneous strictly smaller
competitor. We use lexicographic coordinate order, valid for all B>3.
Compare the analytic blocked/unblocked optimizer with a direct grid.
The numerical checks do not certify the asymptotic theorem.
"""
import itertools
import math
from fractions import Fraction

ln = math.log
digits = [(-1, 0), (-1, 1), (0, -1), (1, -1),
          (0, 0), (1, 0), (0, 1)]
entropy = 11 * ln(2) / 4

def no_witness_cost(length):
    def encode(word):
        a = b = 0
        for i, j in word:
            a, b = 3*a+i, 3*b+j
        return a, b, (1 << word.count((0, 0)))
    rows = sorted(map(encode, itertools.product(digits, repeat=length)))
    count = 0
    min_b = math.inf
    for _, group in itertools.groupby(rows, lambda row: row[0]):
        vals = list(group)
        count += sum(m for _, b, m in vals if b <= min_b)
        min_b = min(min_b, vals[0][1])
    return Fraction(count, 8**length)

def bisect_positive_to_negative(f, a, b):
    assert f(a) > 0 and f(b) < 0
    for _ in range(80):
        m = (a+b)/2
        if f(m) > 0:
            a = m
        else:
            b = m
    return (a+b)/2

def optimize(B, R):
    assert R < entropy - ln(B)
    chi = lambda t: t*ln(8/B)+ln(4)-ln(3+2**t)
    deriv = lambda t: ln(8/B)-2**t*ln(2)/(3+2**t)
    raw = lambda t: (chi(t)-t*R)/(1+t)
    val = lambda t: (min(chi(t),ln(4))-t*R)/(1+t)
    t0 = bisect_positive_to_negative(
        lambda t: (1+t)*deriv(t)-chi(t)-R, 0, 3)
    t = (bisect_positive_to_negative(lambda x: ln(4)-chi(x),0,t0)
         if chi(t0) > ln(4) else t0)
    beta = val(t)
    x = 1 - (R+beta)/deriv(t)
    assert -1e-9 <= x < 1
    assert abs(beta - (x*ln(4) + (1-x)*(chi(t)-t*deriv(t)))) < 1e-10
    grid = max(val(j/20000) for j in range(60001))
    assert -1e-12 < beta-grid < 5e-5
    return t, beta, x, raw(t0)

if __name__ == "__main__":
    for k in range(1, 8):
        actual = no_witness_cost(k)
        assert actual == Fraction(k+2,4**k)
        print("block length",k,"no witness",actual)
    t = bisect_positive_to_negative(lambda t:
        ln(3+2**t)-t*2**t*ln(2)/(3+2**t)-t*ln(4)/(1+t),2,3)
    print("crossing",t,"base",8/(3+2**t)**(1/t))
    print("B R t beta prefix_fraction uncapped_beta")
    for B in (3.01,3.2,3.4,3.42,3.43,3.5,4,5,6,6.5):
        for R in (0, (entropy-ln(B))/4):
            print(*("%.9f" % x for x in (B,R,*optimize(B, R))))
