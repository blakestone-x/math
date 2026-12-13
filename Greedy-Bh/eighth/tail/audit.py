"""Separate finite cross-check via signed sums, without relation matrices.

Reads the ordinary polynomial tables, never the digit tables or models.
The test of a skipped point looks for one representation then checks it
by dot product. This script alone cannot certify the entire skipped range.
"""
from pathlib import Path
from collections import Counter
from evaluate import eighth, ROWS

HERE = Path(__file__).resolve().parent


def ensure(test, *message):
    if not test:
        raise ArithmeticError(*message)


def table(path, start, count):
    lines = (HERE / path).read_text().splitlines()[start:start+count]
    return [list(map(int, line.split())) for line in lines]


FIVE = ((5,8,7,6), (5,7,7,9), (4,10,6,4), (7,5,9,3), (6,6,8,8), (6,6,8,6))
SIX = table("../../sixth/verification.txt", 3, 30)
SEVEN = table("../../seventh/formula/polynomials.txt", 1, 300)


def poly(h, row, den):
    x = sum(c*h**j for j,c in enumerate(reversed(row)))
    ensure(x % den == 0)
    return x//den


def weights(h):
    return [1, h+1, h*h+h+1,
            ((h+1)**3 if h%2 else h**3+2*h*h+3*h+2)//2,
            poly(h, (2,)+FIVE[h%6], 6),
            poly(h, SIX[h%30][1:], 90),
            poly(h, SEVEN[h%300][1:], 27000)]


def collision(h, w, x, m):
    def search(i, rem, p, n):
        if i == 0:
            return [rem] if -n <= rem <= p else None
        # Remaining smaller weights can contribute in [-n*w[i-1], p*w[i-1]].
        a = max(-n, -((p*w[i-1]-rem)//w[i]))
        b = min(p, (rem+n*w[i-1])//w[i])
        for k in range(a, b+1):
            tail = search(i-1, rem-k*w[i], p-max(k,0), n-max(-k,0))
            if tail is not None:
                return tail+[k]
        return None

    v = search(len(w)-1, m*x, h, h-m)
    if v is not None:
        ensure(sum(u*z for u,z in zip(v,w,strict=True)) == m*x)
        ensure(sum(max(0,k) for k in v) <= h and sum(max(0,-k) for k in v) <= h-m)
    return v


def witness(h, w):
    r = h%30
    if r in (0,4,10,12,16,22,28):
        t = (487,88,34,89,227,142,232)
    elif r in (3,7,9,17,19,23,27,29):
        t = (501,88,34,89,227,142,232)
    elif r in (2,6,8,14,18,20,24,26):
        t = (388,334,187,89,227,142,232)
    elif r in (13,25):
        t = (201,388,187,89,227,142,232)
    else:
        t = (206,216,298,238,260,138,210)
    return sum((h*v//600)*y for v,y in zip(t,w,strict=True))


if __name__ == "__main__":
    tests = Counter()
    for h in [*range(15000,15600), *range(10**12,10**12+600)]:
        w, x = weights(h), eighth(h)
        ensure(h*w[-1]//x == 2)
        for m in (1,2):
            ensure(collision(h,w,x,m) is None, "target", h, m)
        for d in (1,h, h*h+1):
            y = x-d
            ensure(collision(h,w,y,1) or collision(h,w,y,2), "near miss", h, d)
        y = witness(h,w)
        ensure(w[-1] < y < x and collision(h,w,y,1) is None and collision(h,w,y,2), h)
        ensure(eighth(h+1) != x, "tie", h)
        tests[h//(10**12), eighth(h+1)<x] += 1
    for i in (0,1):
        ensure(tests[i,True] == 122 and tests[i,False] == 478)
    print("Orders 15000..15599 and 10^12..10^12+599")
    print("1200 targets passed, 3600 nearby collisions, 1200 two-copy witnesses.")
    print("122 decreases and 478 increases in each block.")

    # Negative control. The extrapolated row at 95 is forbidden.
    w = weights(95)
    x = poly(95, ROWS[95][1:], 4050000)
    v = collision(95,w,x,1)
    ensure(v and x < 1783862477264)
    print("Extrapolation fails at 95:", x, "one-copy coefficients", *v)
    for h in (15000,15001,15023,15024):
        print(h, eighth(h))
