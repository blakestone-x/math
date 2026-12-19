"""High-precision replay, using mpmath. These estimates are not interval bounds."""
from math import comb
from mpmath import mp

if not __debug__:
    raise RuntimeError("Run with assertions enabled")

mp.dps = 70


def sine(n, k):
    """Angular sine coefficient of V_n for positive k."""
    if not (k % 2 and 0 < k < n):
        return mp.mpf(0)
    x = mp.mpf(k) / n
    return (2/mp.mpf(n))*((1-x)*mp.cot(mp.pi*x) + 1/mp.pi)


def samples(n):
    """Interpolate the values and t derivatives at every integer in one period."""
    b = {k: sine(n, k) for k in range(1, n, 2)}
    worst = mp.mpf(0)
    for j in range(n):
        theta = 2*mp.pi*j/n
        value = mp.mpf(1)/2 + sum(b[k]*mp.sin(k*theta) for k in b)
        slope = sum(b[k]*mp.cos(k*theta)*k for k in b)*(2*mp.pi/n)
        goal = mp.mpf(1)/2 if j in (0, n//2) else int(j < n//2)
        dgoal = int(j == 0) - int(j == n//2)
        worst = max(worst, abs(value-goal), abs(slope-dgoal))
    assert worst < mp.mpf("1e-60")
    return worst


def ratio(n):
    """Fourier moments after the notch. No quadrature or root finding."""
    ell = 1
    while ell**3 < n:
        ell += 1
    c = {k: (-1)**((k-1)//2)*sine(n, k) for k in range(1, 2*ell, 2)}
    average = []
    for j in range(2*ell):
        value = mp.mpf(comb(2*j, j))/2
        value -= sum(c[k]*comb(2*j, j-k) for k in c if k <= j)
        average.append(value / 4**j)
    weights = [min(j+1, 2*ell-1-j) for j in range(2*ell-1)]
    i0 = mp.pi*sum(a*(average[j]-average[j+1]) for j, a in enumerate(weights))
    i2 = mp.pi*sum(a*average[j+1] for j, a in enumerate(weights))
    R = i0**mp.mpf("1.5") / (2*mp.sqrt(3*i2))
    assert 0 < R < 1
    d = 2*(n+2*ell)
    return d, R, n**2*(1-R), d**2*(1-R)


if __name__ == "__main__":
    print("n  max integer residual in V_n and its t derivative")
    for n in [2, 4, 6, 10, 16, 24, 40, 64]:
        print(n, mp.nstr(samples(n), 5))
    print("n  d  R  n^2(1-R)  d^2(1-R)")
    for n in [16, 64, 256, 1024, 4096, 16384, 65536, 262144]:
        d, R, a, b = ratio(n)
        print(n, d, mp.nstr(R, 13), mp.nstr(a, 11), mp.nstr(b, 11))
    print("limiting scaled losses", mp.nstr(mp.pi**2, 12), mp.nstr(4*mp.pi**2, 12))
    z = mp.mpf(141)/200
    h = 1/mp.sqrt(mp.mpf(11)/2-6*mp.sin(z))
    assert 0 < h < 1 and h*mp.pi*mp.cos(z)/4 > mp.mpf(11)/24
    lower = (mp.pi+z/h)**2/4
    print("lower bound on one-location delay constant", mp.nstr(lower, 14))
