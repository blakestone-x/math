"""Exact checks auxiliary to the eight-path proof; no geometric search."""
from collections import Counter
from fractions import Fraction as Q
from math import factorial


def phase(word):
    """Formal sine sum, with frequencies in half-units of x and y."""
    n, m = word.count('x'), word.count('y')
    assert n + m == 6
    terms = Counter()
    for j in range(1, 6):
        a = 2 * word[:j].count('x') - n
        b = 2 * word[:j].count('y') - m
        if a == b == 0:
            continue
        sign = (-1) ** j
        if (a, b) < (0, 0):
            a, b, sign = -a, -b, -sign
        terms[a, b] += sign
    return {k: v for k, v in terms.items() if v}


assert phase('xxyxyx') == {(2, 0): 1, (0, 2): -1}
assert phase('yxxyxy') == {(1, -1): -1}
assert phase('xyxxyx') == {}
print("Three signed phase sums checked.")


# Both sides have degree at most four in each variable.
# Agreement at five distinct nodes on each axis proves identity.
for g in range(5):
    for h in range(5):
        b = 1 - g * h
        marked = 1 - h * (g - h)
        leg = (1 - b) ** 2 + g * g * b
        assert marked - leg == (1 - g * g) * (1 - g * h + h * h)
print("Central-word polynomial identity checked on a degree-determining grid.")


# Decimal bounds are exact rationals. On [0,1] the displayed Taylor
# sums bound the sine or cosine according to the last alternating term.
pi_lo, pi_hi = Q('3.14159'), Q('3.14160')
root3 = Q('1.732')
assert root3**2 < 3


def tay(a, degree):
    assert 0 <= a <= 1
    return sum((-1)**(k // 2) * a**k / factorial(k)
               for k in range(degree % 2, degree + 1, 2))


def sinlo(a):
    return tay(a, 7)


def sinhi(a):
    return tay(a, 9)


def coslo(a):
    return tay(a, 6)


def coshi(a):
    return tay(a, 8)


D = Q('1.174')
assert D**2 - 1 < Q('.38')
assert 3*D/(4*(D-1)) > Q('2.24')**2 and D+1 < Q('2.24')
assert 7 > (1 + 2*Q('.82'))**2
assert Q('.38')/Q('.82') < Q('.464') < 2*sinlo(Q('.24'))
assert coslo((pi_hi/3 + Q('.48')) / 2) > Q('.72')
assert 2*Q('.82')*Q('.72') > 1
assert coshi(Q('.388')) < (1 + 1/D) / 2
assert 2*Q('.388') + pi_hi/6 < pi_lo/2

Z = Q('.446')
assert Z*(1 + 2*coslo(2*pi_hi/7)) > 1
assert 2*Z/root3 < Q('.516')
assert 2*Z*sinhi(2*pi_hi/7)/root3 < Q('.41')
assert 2*Q('.59')*coslo(pi_hi/7) > 1
assert 1 - Z**2/4 > (2*Z)**2

D = Q('1.14')
assert coshi(pi_lo/18) < D*coslo(pi_hi/6)
assert D*(D-1) < Q('.16')
assert Q('1.021')**2*(1 - Q('.16')/4) > 1
assert 1 - 2*Q('1.021')*(1-1/D) > Q('.74')
assert D/(D-1) > Q('2.85')**2
assert Q('2.85')/Q('1.021') - 2/Q('2.85') > 2
assert Q('.74')*(2*coslo(pi_hi/9))**2 > 1
assert 1/root3 < Q('.578')
assert sinhi(pi_hi/9) < Q('.343')
assert 1 - 2*Q('.578')*Q('.343') > Q('.60')
assert sinlo(pi_lo/18) > Q('.17')
assert 2/root3 < Q('1.17')
print("Rational scalar margins checked.")
