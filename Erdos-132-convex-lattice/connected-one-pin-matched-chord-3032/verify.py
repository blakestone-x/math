"""Exact scalar and finite ledger checks for 3032. Standard library only."""
from fractions import Fraction as Q
from math import isqrt

if not __debug__:
    raise RuntimeError("Assertions must be enabled.")

S = 10**11
lo, mid, hi = Q(16, 15), Q("1.1285"), Q("1.143")


def down(x):
    assert x >= 0
    return Q(isqrt(x.numerator*S*S//x.denominator), S)


def up(x):
    return down(x) + Q(1, S)


def cos_lower(t):
    assert 0 < t < 1
    return 1-t*t/2+t**4/24-t**6/720


def radius(e, X):
    return up(e*e-X*X/4)-down(1-X*X/4)


t, p = Q(".3555"), Q(".5055")
assert cos_lower(t) > (hi+1)/(2*hi) and cos_lower(p) > 1/hi
assert 6*t + 2*p > Q(22, 7)
assert radius(hi, Q(1)) < Q(".162") and (hi+3*Q(".162"))**2 < 3
assert hi < Q(4, 3)
t, p, a = Q(".339"), Q(".4818"), Q(".65")
assert cos_lower(t) > (mid+1)/(2*mid) and cos_lower(p) > 1/mid
assert a > t and 4*t + a + t*t/a + 2*p > Q(22, 7)
assert hi*a < Q(".743")
print("D<1.143; at D>=1.1285 selected span <.743")

margins = []
N = 512
for left, right, xmax in ((lo, mid, Q(1)), (mid, hi, Q(".743"))):
    for j in range(N):
        d = left + (right-left)*j/N
        e = left + (right-left)*(j+1)/N
        X = min(2-d, xmax)
        M = radius(e, X)
        assert d > 2*M > 0
        C = 1/M - 1/d
        L, U = (1+X/d)/C, (2+X/d)/C
        J = 2*(d-2*M)*down(1-1/d**2)/M - 2*X/d
        perimeter = 2+2*down(d*d-1) - (14+4*up(Q(2)))*M
        # If A=x(1/m-2/D)<=3, tighten the common x cap three times.
        for _ in range(3):
            assert 1/M - 2/d > 0
            X = min(X, 3/(1/M - 2/d))
            M = radius(e, X)
        A = down(d*(d-1))*(1/M - 2/d)
        B = d*(d-1)*(1/M - 1/d)/X - X/d
        row = perimeter, J-4, d*(d-1)-L*U, A-2, B-1
        assert all(v > 0 for v in row)
        margins.append(row)
print(len(margins), "closed bins; slack floors at 10^-6 for perimeter, J, LU, A, B")
print([int(min(col)*10**6) for col in zip(*margins)])

# r=8 is the largest capacity, six successive turns are enough in every case.
assert 23-1-2*8 == 6
for broken in range(6):
    intact_pairs = broken//2 + (5-broken)//2
    assert 3 + 2*intact_pairs >= 7
for selected in range(6):
    pairs = [(0, 1), (2, 3), (4, 5)]
    assert sum(3 if selected in pair else 2 for pair in pairs) == 7
for lost in range(8):
    i = 2 if lost in (0, 1) else 0
    j = 4 if lost in (6, 7) else 6
    assert lost not in (i, i+1, j, j+1) and j-i >= 4
print("six-turn broken/selected charges >=7; eight-vertex losses preserve a four-turn gap")
