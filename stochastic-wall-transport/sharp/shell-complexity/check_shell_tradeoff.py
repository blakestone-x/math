"""Exact finite checks accompanying the shell-complexity supplement."""
from fractions import Fraction as Q
from itertools import product
import sympy as s


def require(test):
    if not test:
        raise ArithmeticError("identity failed")


def bregman():
    q = [Q(a, 7) for a in range(1, 41)]
    for a, b in product(q, repeat=2):
        require(1 / a - 1 / b + (a - b) / b**2
                == (a - b) ** 2 / (a * b**2))
    return len(q) ** 2


def gram():
    q = [Q(a, 15) for a in range(1, 18)]
    for u, v, k in product(q, repeat=3):
        a = (u + v) / 2
        dot_squared = 16 * (u * v) ** 3 * k**6
        sech_squared = 4 * u * v / (u + v) ** 2
        kernel = 4 * a**3 * k**3
        require(dot_squared == sech_squared**3 * kernel**2)
        require(2 * k * a == k * (u + v))
    return len(q) ** 3


def shifted_integrals():
    count = 0
    for n in range(1, 31):
        for h in range(n):
            for j in range(6):
                t = Q(h * j, 5)
                intervals = [(t + k, t + k + 1) for k in range(n - h)]
                require(intervals[0][0] >= 0 and intervals[-1][1] <= n)
                require(all(ix[1] == iy[0]
                            for ix, iy in zip(intervals, intervals[1:])))
                count += 1
    return count


def moment_elimination():
    def column(i):
        a, b = (i * i + 3) % 17 - 8, (5 * i**3 + 7) % 23 - 11
        z = s.Rational(2 * i - 27, 128)
        return [i**2 + 3] + [z**j * t for j in range(4)
                             for t in (a * a, a * b, b * b)]

    matrix = s.Matrix([column(i) for i in range(28)]).T
    weights = s.ones(matrix.cols, 1)
    target = matrix * weights
    for _ in range(matrix.cols):
        active = [i for i, value in enumerate(weights) if value > 0]
        dependence = matrix[:, active].nullspace()
        if not dependence:
            break
        direction = dependence[0]
        require(min(direction) < 0 < max(direction))
        scale = min(weights[i] / value
                    for i, value in zip(active, direction) if value > 0)
        for i, value in zip(active, direction):
            weights[i] -= scale * value
        require(all(value >= 0 for value in weights))
        require(matrix * weights == target)
    retained = sum(value > 0 for value in map(Q, weights))
    require(retained <= matrix.rows)
    return matrix.cols, retained, matrix.rows


if __name__ == "__main__":
    print("reciprocal identities", bregman())
    print("Gram identities", gram())
    print("shift coverage tests", shifted_integrals())
    print("moment elimination (initial, retained, constraints)",
          moment_elimination())
