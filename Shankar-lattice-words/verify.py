"""Exact finite checks for Shankar 9.2 and 9.5. Python 3.9+, standard library."""

from fractions import Fraction
from functools import lru_cache
from math import comb


def word_counts(k):
    """Direct prefix recursion, independent of the ballot formulas.

    Output (B_k, Q_k). Counts a,b,c are the numbers of 1,2,3 in the
    prefix. Flag tells whether a 32 subsequence already exists.
    For B no 1 can follow a 3. For Q no 1 can follow a 32.
    """
    @lru_cache(None)
    def extend(a, b, c, flag):
        if c == k:
            return 1, 1
        big_b = big_q = 0
        if a < k and not flag:
            x, y = extend(a + 1, b, c, flag)
            if c == 0:
                big_b += x
            big_q += y
        if b < a:
            x, y = extend(a, b + 1, c, flag or c > 0)
            big_b += x
            big_q += y
        if c < b:
            x, y = extend(a, b, c + 1, flag)
            big_b += x
            big_q += y
        return big_b, big_q

    answer = extend(0, 0, 0, False)
    extend.cache_clear()
    return answer


def beta_moment(k):
    def ratio(m, n):
        prod = Fraction(1)
        for j in range(k):
            prod *= (m + j) / (n + j)
        return prod

    def component(t):
        return ratio(Fraction(1, 3) + t, Fraction(3, 2)) * ratio(
            Fraction(2, 3) + t, Fraction(2))

    return Fraction(27, 4)**k * (8*component(0) + component(1)) / 9


def ballot_sum(k):
    total = comb(2*k, k) // (k+1)
    for b in range(1, k):
        for c in range(b+1):
            h = comb(2*k-b-c, k-b) - comb(2*k-b-c, k-b-1)
            for r in range(b, k):
                e = comb(r+b-1, b-1)
                if b >= 2:
                    e -= comb(r+b-1, b-2)
                total += e * comb(k-1-r+c, c) * h
    return total


def determinant(m):
    """Bareiss elimination. All pivots in these tests are nonzero."""
    a = [row[:] for row in m]
    p = 1
    for i in range(len(a)-1):
        for u in range(i+1, len(a)):
            for v in range(i+1, len(a)):
                value = a[u][v] * a[i][i] - a[u][i] * a[i][v]
                a[u][v], rem = divmod(value, p)
                assert rem == 0
        p = a[i][i]
        assert p != 0
    return a[-1][-1]


def test_form(q, offset, coeff, expected, det):
    n = len(coeff)
    h = [[q[i+j+offset] for j in range(n)] for i in range(n)]
    value = sum(x*y*h[i][j] for i, x in enumerate(coeff)
                for j, y in enumerate(coeff))
    assert value == expected < 0
    assert determinant(h) == det < 0
    for d in range(1, n):
        assert determinant([row[:d] for row in h[:d]]) > 0
    print(f"shift {offset}, order {n}, quadratic form {value}, determinant {det}")
    print(f"All smaller leading determinants at shift {offset} are positive.")


def main():
    assert __debug__, "Run with assertions on."
    q = []
    for k in range(25):
        b, count = word_counts(k)
        assert b == beta_moment(k)
        assert 2*(k+1)*(2*k+1)*b == (k*k+k+2)*comb(3*k, k)
        assert count == ballot_sum(k)
        q.append(count)
    print("Direct recursion agrees with both ballot formulas and the beta mixture at k = 0..24.")
    print("Q =", q)
    test_form(q, 0,
              [-837, 54789, -366942, 809095, -761126, 282309, 33648,
               -69173, 27292, -5541, 635, -39, 1],
              -10402228, -169232977731413820207351628133858712800869482)
    test_form(q, 1,
              [-6543, 100190, -422574, 798454, -819476, 503056,
               -194345, 48299, -7694, 758, -42, 1],
              -897320, -16871599970737005465806167716982557747256)


if __name__ == "__main__":
    main()
