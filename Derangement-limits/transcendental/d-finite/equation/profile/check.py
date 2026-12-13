"""Evaluate the span-70 recurrence against an independent series expansion.
With --at N, print a primitive integer coefficient vector for d_N,...,d_(N-70)
when the chosen square submatrix is nonsingular at N.
"""

from math import gcd, lcm
import sys

from span70 import pencil, exact_data, pivots, evaluate, flint
import compare


def step(cols, ids, N):
    A = evaluate(cols[:-1], N, ids).transpose()
    b = evaluate(cols[-1:], N, ids).transpose()
    x = A.solve(b)
    assert A * x == b
    v = [-x[i, 0] for i in range(816, 886)] + [flint.fmpq(1)]
    den = lcm(*(int(c.denominator) for c in v))
    coeff = [int(c * den) for c in v]
    assert gcd(*coeff) == 1 and coeff[-1] > 0
    return coeff


def main():
    n, cols = pencil(exact_data())
    ids = pivots(n, cols)
    if len(sys.argv) == 3 and sys.argv[1] == "--at":
        N = int(sys.argv[2])
        assert N >= 71
        try:
            v = step(cols, ids, N)
        except ZeroDivisionError:
            raise SystemExit(
                "This pivot matrix is singular here. Use the polynomial minors."
            )
        print(",".join(map(str, v)))
        return
    assert len(sys.argv) == 1
    d = compare.algebraic() + compare.elliptic()
    assert d.prec > 1024
    for N in [74, 100, 512, 1024]:
        v = step(cols, ids, N)
        assert v[0] and sum(c * d[N - i] for i, c in enumerate(v)) == 0
        print(
            "N",
            N,
            "primitive vector bits",
            max(abs(c).bit_length() for c in v),
            "residual 0",
        )


if __name__ == "__main__":
    main()
