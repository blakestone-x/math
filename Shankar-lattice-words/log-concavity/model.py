"""Independent word, binomial, limit and obstruction checks. Python 3.10+, SymPy."""
from collections import Counter
from functools import cache
from math import comb, factorial
from fractions import Fraction as F

from sympy import Poly, symbols, oo
from edges import rows
from unc import lead


def direct(k):
    """Append one allowed letter at a time, recording the cut at the final one."""
    @cache
    def visit(a, b, c, prev, blocked):
        if c == k:
            return Counter({(-1, 0): 1})
        result = Counter()
        for letter, ok in enumerate((a < k and not blocked, b < a, c < b), 1):
            if not ok:
                continue
            new = visit(a + (letter == 1), b + (letter == 2), c + (letter == 3),
                        letter, blocked or (letter == 2 and c > 0))
            for (cut, j), count in new.items():
                if letter == 1 and cut == -1:
                    cut = b
                result[cut, j + (prev > letter)] += count
        return result
    answer = visit(0, 0, 0, 0, False)
    visit.cache_clear()
    return answer


def counts(k):
    """The six binomials grouped in two triples plus the separated term."""
    q = Counter()
    for j in range(k+1):
        q[j] = (comb(2*k, j)*comb(k, j)
                - (2*comb(2*k-1, j-1)*comb(k+1, j+1) if j else 0)
                + (comb(2*k-2, j-2)*comb(k+2, j+2) if j >= 2 else 0))
    for x in range(1, k):
        y = k-x
        for b in range(1, min(x, y)+1):
            def side(n):
                out = Counter()
                for i in range(n):
                    for u in range(1, n-i+1):
                        for eps in (0, 1):
                            c = u*comb(n, i)*comb(n, i+u)*comb(k-n, b+u-eps)
                            out[i+u-eps] += c
                return out
            A, B = side(x), side(y)
            for a, v in A.items():
                for c, w in B.items():
                    t, rem = divmod(v*w, x*y)
                    assert not rem
                    q[a+b+c] += t
    return +q


def differences(data):
    while len(data) > 1:
        data = [b-a for a,b in zip(data, data[1:])]
    return data[0]


def verify():
    if not __debug__:
        raise RuntimeError("Enable assertions")
    packed = [None] + list(rows(50))
    for k in range(1, 23):
        cuts = direct(k)
        q = Counter()
        for (cut, j), count in cuts.items():
            q[j] += count
        assert counts(k) == q == Counter(dict(enumerate(packed[k])))
        D = 3*k//2-1
        for j in range(1, D):
            for s in range(2*k-1):
                assert sum(cuts[a, j]*cuts[s-a, j]-cuts[a, j-1]*cuts[s-a, j+1]
                           for a in range(k)) >= 0
    print("Word recursion, six binomials and packed rows agree through k=22.")
    print("Grouped cut inequalities hold for all cut sums through k=22.")
    # Independent leading coefficients via interpolation.
    a = lead(14)
    for n in range(1,15):
        d = 2**n*comb(2*n, n)*(2*(n+1)*(n+2)+3*n)//(2*(n+1)*(n+2))
        vals = [row[n] if n < len(row) else 0 for row in packed[1:2*n+3]]
        assert differences(vals) == a[n]-d
    b = [F(1, factorial(t//2)*factorial((t+1)//2)) for t in range(15)]
    for r in range(15):
        vals = [packed[r+4+2*i][-1-r//2] for i in range(r+1)]
        beta = sum(b[i]*b[j]*F(2**(r-i-j), factorial(r-i-j))
                   for i in range(r+1) for j in range(r-i+1))
        assert differences(vals) == factorial(r)*beta
    print("Leading differences agree at both edges through index 14.")
    cuts = direct(11)
    t = [1000*cuts[1, j]+cuts[5, j] for j in (9, 10, 11)]
    assert t == [47176055, 9027371, 1794505] and t[0]*t[2] > t[1]**2
    print("1000 T_1 + T_5 at k=11, positions 9,10,11:", *t)
    X = symbols("X")
    p = Poly(packed[11][::-1], X)
    assert p.degree() == 15 and p.gcd(p.diff()).degree() == 0
    assert p.count_roots(-oo, 0) == 13
    print("Q_11 is squarefree of degree 15 with exactly 13 real zeros.")


if __name__ == "__main__":
    verify()
