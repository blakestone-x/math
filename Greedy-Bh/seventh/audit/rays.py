"""Second admissibility proof from the printed polynomial formulas.

Run python3 -B rays.py [path/to/Greedy-Bh/seventh]. Python 3.10+.
This checks admissibility, period and signs. The proof of minimality
on a progression and verification of the initial rows are separate.
"""
from pathlib import Path
from sys import argv


def require(ok, *data):
    if not ok:
        raise ArithmeticError(*data)


def rows(path, skip, count, width):
    lines = path.read_text().splitlines()[skip:skip+count]
    result = []
    for i, line in enumerate(lines):
        r, *coefficients = map(int, line.split())
        require(r == i and len(coefficients) == width, path, i)
        result.append(coefficients)
    require(len(result) == count, path)
    return result


def translated(poly, scale, H):
    # Coefficients in ascending powers of n after h = H + 300*n.
    out = [poly[0]]
    for a in poly[1:]:
        out = [a + H*out[0]] + [H*x + 300*y for x, y in zip(out[1:]+[0], out)]
    require(all(a % scale == 0 for a in out), H, scale)
    return [a//scale for a in out]


def minus(x, y):
    return [a-b for a, b in zip(x, y, strict=True)]


def positive(p):
    return p[0] > 0 and min(p) >= 0


def times(p, a, b):
    # p(n) * (a + b*n), ascending powers
    return [a*x + b*y for x, y in zip(p+[0], [0]+p)]


def basis(H, sixth, seventh):
    fifth = [(5,8,7,6), (5,7,7,9), (4,10,6,4),
             (7,5,9,3), (6,6,8,8), (6,6,8,6)][H % 6]
    return [
        [1], [H+1,300], translated([1,1,1], 1, H),
        translated([1,3,3,1] if H % 2 else [1,2,3,2], 2, H),
        translated([2,*fifth], 6, H),
        translated(sixth[H % 30], 90, H),
        translated(seventh[H % 300], 27000, H),
    ]


def expand(W, i):
    # Guess each quotient from division at n=0 and n=1, then prove it
    # by checking the remainders in ordinary powers on the whole ray.
    residual = W[i]
    digits = []
    for j in reversed(range(i)):
        g = W[j]
        a = residual[0]//g[0]
        b = sum(residual)//sum(g) - a
        require(min(a,b) >= 0, i, j)
        residual = minus(residual, times(g, a, b))
        require(residual.pop() == 0 and min(residual) >= 0 and
                positive(minus(g,residual)), "remainder", i, j)
        digits.append((a,b))
    require(residual == [0], i)
    return digits[::-1]


def restrict(lo, hi, a, b):
    # Intersect the integer interval with a + b*n >= 0.
    if b > 0:
        lo = max(lo, -(a//b))
    elif b < 0:
        hi = a//(-b) if hi is None else min(hi, a//(-b))
    elif a < 0:
        return 1,0
    return lo,hi


def signed(H, m, digits):
    # Coordinate j>0 is adjusted by subtracting the carry e_j.
    # At weight one it is forced. Split n into integer intervals
    # of constant coefficient signs, charging exact positive/negative costs.
    count = 0

    def recurse(j, total, D, lo, hi, P, N):
        nonlocal count
        if j < 0:
            raise ArithmeticError("collision", H+300*lo, m)
        cap = total+1 if j else 0
        a, b = D[j]
        for e in range(-cap, cap+1):
            count += 1
            c = a-e
            for sign in (1,-1):
                # Include zero only on the nonnegative branch.
                u, v = sign*c, sign*b
                L,R = restrict(lo, hi, u-(sign == -1), v)
                if R is not None and L > R:
                    continue
                A,B = P if sign == 1 else N
                budget = A-u, B-v
                L,R = restrict(L, R, *budget)
                if R is not None and L > R:
                    continue
                nextD = [(x+e*r, y+e*s) for (x,y),(r,s)
                         in zip(D[:j],digits[j],strict=True)]
                recurse(j-1, total+abs(e), nextD, L, R,
                        budget if sign == 1 else P, N if sign == 1 else budget)

    recurse(5, m, [(m*x,m*y) for x,y in digits[6]], 0, None, (H,300), (H-m,300))
    return count


def check(base):
    sixth = rows(base.parent/"sixth/verification.txt", 3, 30, 6)
    seventh = rows(base/"formula/polynomials.txt", 1, 300, 7)
    samples = [int(line.split()[-1]) for line in (base/"terms.txt").read_text().splitlines()]
    require(len(samples) == 246)
    high = {1,5,11,15,21}
    branches = [0,0]
    for H in range(247,547):
        W = basis(H,sixth,seventh)
        require(all(positive(p) for p in W), H)
        for i in range(1,7):
            k = 3 if i == 6 else 2
            require(positive(minus([k*x for x in W[i]], times(W[i-1],H,300))), H,i)
        require(positive(minus(times(W[5], H, 300), [2*x for x in W[6]])), H)
        digits = [expand(W, i) if i else [] for i in range(7)]
        for m in (1,2):
            branches[m-1] += signed(H,m,digits)
    print("300 classes checked. Carry trials for m=1,2", *branches)
    require(all(row[0] == (1840 if r%30 in high else 1792)
                for r,row in enumerate(seventh)), "leading coefficient")
    for prime in (2,3,5):
        shift = 300//prime
        require(any(row[1] != seventh[(r+shift)%300][1]
                    for r,row in enumerate(seventh)), "period", prime)

    def formula(h):
        return translated(seventh[h % 300],27000,h)

    def value(h):
        return samples[h-1] if h <= 246 else formula(h)[0]

    require(all((formula(h)[0] == value(h)) == (h>=92) for h in range(91,247)))
    for h in range(1,547):
        down = h >= 245 and h%30 in high and h not in (255,275)
        require((value(h+1)-value(h))*(-1 if down else 1) > 0, h)
    for h in range(547,847):
        a,b = formula(h), formula(h+1)
        require(positive(minus(a,b) if h%30 in high else minus(b,a)), h)
    print("Period 300, threshold 92 and all difference signs confirmed.")


if __name__ == "__main__":
    check(Path(argv[1]) if len(argv)>1 else Path(__file__).resolve().parent.parent)
