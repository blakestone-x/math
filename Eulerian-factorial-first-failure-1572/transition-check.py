"""Finite checks for the log-3 transition. Standard library only."""
from math import factorial, comb
from fractions import Fraction as Q

# Check the maximizer for rational lambda, including adjacent ratios.
for i in range(1, 101):
    for j in range(1, 101):
        lam = 1 + Q(i, j)
        y2 = 4*lam/(2*lam-1)
        a = y2/2
        assert y2 < 4 < lam*y2
        assert 1 < a < 2 and a*a == lam*y2*(a-1)
        assert 1/(a-1) == 2*lam-1
print("PASS boundary maximizer: 10000 rational parameter tests")


def b(j, k):  # [y^k] L_j^(1)(y)
    if k < 0 or k > j:
        return Q(0)
    return Q((-1)**k * comb(j+1, k+1), factorial(k))


for n in range(1, 21):
    assert -b(n, 1)/b(n, 0) == Q(n, 2)
    for k in range(n+2):
        assert b(n, k-1) == (n+1)*(2*b(n, k)-b(n+1, k)-b(n-1, k))
        assert k*b(n, k) == n*b(n, k)-(n+1)*b(n-1, k)
        for l in range(n+1):
            # Christoffel-Darboux including exact leading sign
            left = sum((b(j, k-1)*b(j, l)-b(j, k)*b(j, l-1))/(j+1)
                       for j in range(n))
            right = b(n-1, k)*b(n, l)-b(n, k)*b(n-1, l)
            assert left == right
    for r in range(2, 19):
        w = [comb(n,j+1)*r**j*(1-r)**(n-1-j) for j in range(n)]
        assert r*sum(map(abs, w)) == (2*r-1)**n-(r-1)**n
        for k in range(n):
            assert sum(w[j]*b(j,k) for j in range(n)) == r**k*b(n-1,k)
print("PASS Laguerre recurrence, derivative, reciprocal sum, CD, dilation: n=1..20")

# n >= N: each consecutive ratio is at most its value at N.
N = 1024
for c, a, z, cap in [(1, 1, Q(3,4), Q(1,2)),
                     (2, 4, Q(9,16), Q(1,16)),
                     (2, 3, Q(11,12), Q(1,16))]:
    assert c*N**a*z**N < cap
    assert Q(N+1,N)**a*z < 1
assert N*3**N >= 72 and 8*(N+1) <= 9*N and N == 32**2
assert Q(27,32) + 2*Q(1,16) < 1
assert Q(9,4)**2 > 5
assert sum(Q(1,factorial(k)) for k in range(5)) + Q(1,120)*Q(6,5) < Q(11,4)
print("PASS uniform sign bounds for n>=1024 and t>=3^n")
