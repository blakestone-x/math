"""Exact consequences of the weighted antipodal inequality. Standard library only."""
from fractions import Fraction as Q
from math import ceil

def gap(n, h, m):
    """Return upper minus lower. A negative answer excludes this and smaller sizes."""
    if n % 2 or h % 2 or not 2 <= h < n or not 1 <= m <= 2**n:
        raise ValueError("Use even 2 <= h < n and a nonempty subset size.")
    N = 2**n
    E = (n+1)*m-h*N
    T = Q((h+1)*E-m, h)
    if T < 0:
        return T
    D = n+1-h
    lam = Q(1,h+1)
    sig = 1 if n%4 == 2 else -1
    slope = Q(6*m+2*sig*(E+(n+1)*m)-2*(n+1)*E, N)
    cost = 6+(2*h if sig==1 else -2*h*(1-lam))
    C = max(0, cost-slope-lam*h*(n+1)/n)
    lower = 3*m-(2*E if sig==-1 else 0)+Q(E**2-2*sig*m*E-3*m*m, N)
    def bonus(t):
        return (t-1)*(t-lam*(t-C)*(t+h)/n)
    # Even-valued charges for odd excess. Replace positive even excess by next odd.
    q, rem = divmod(2*(T//2), D-1)
    upper = E+q*bonus(D)+bonus(1+rem)
    return upper-lower

def bounds(n, h=2):
    N = 2**n
    base = ceil(Q(h*(h+1)*N, (n+1)*(h+1)-1))
    lo, hi = base-1, N
    # Search for an excluded size. Correctness needs only the final exact negative gap.
    while hi-lo > 1:
        mid = (lo+hi)//2
        if gap(n,h,mid) < 0:
            lo = mid
        else:
            hi = mid
    if gap(n,h,lo) >= 0 or gap(n,h,hi) < 0:
        raise ArithmeticError("Failed endpoint checks")
    return base, hi, -gap(n,h,lo)

if __name__ == "__main__":
    print("n h parity lower gain exclusion_margin")
    for h in (2,4,6):
        for n in range(8, 43, 2):
            base, lower, margin = bounds(n,h)
            print(n, h, base, lower, lower-base, margin)
