"""Exact dyadic signs for factorial-weighted Eulerian square rows."""
from math import factorial
import argparse


def euler_triangle(size):
    rows = [[1]]
    for n in range(1, size + 1):
        last = rows[-1] + [0]
        rows.append([0] + [k * last[k] + (n-k+1) * last[k-1] for k in range(1, n+1)])
    return rows


def multiply(left, right):
    return [[sum(w * right[k][j] for k, w in enumerate(row) if k >= j)
             for j in range(len(row))] for row in left]


def sign_at(coefficients, mantissa, exponent):
    # Evaluate at -mantissa * 2**exponent; all denominator clearings are positive.
    value = coefficients[-1]
    if exponent >= 0:
        for coefficient in reversed(coefficients[:-1]):
            value = coefficient - ((value * mantissa) << exponent)
    else:
        for j, coefficient in enumerate(reversed(coefficients[:-1]), 1):
            value = (coefficient << (-exponent * j)) - value * mantissa
    return (value > 0) - (value < 0)


def certify(row):
    n = len(row) - 1
    assert row[0] == 0 and row[1] > 0 and row[-1] > 0
    q = row[1:]
    for refinement in (1, 2, 4, 8):
        signs = [1]  # sign of q(-z) at z=0
        for octave in range(-2*n-8, 2*n+9):
            target = refinement * (2 + (3*n)//(1+octave*octave))
            bits = (target-1).bit_length()
            for m in range(1 << bits, 2 << bits):
                s = sign_at(q, m, octave-bits)
                if s and s != signs[-1]:
                    signs.append(s)
        end = (-1)**(n-1)
        if signs[-1] != end:
            signs.append(end)   # sign at arbitrarily large z
        if len(signs) == n:
            return n-1
    raise RuntimeError(f'incomplete sign certificate for degree {n}')


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--rows', type=int, default=192)
    args = parser.parse_args()
    assert args.rows >= 1
    a = euler_triangle(args.rows)
    factorials = [factorial(k) for k in range(args.rows+1)]
    count = 0
    for n, row in enumerate(multiply(a,a)[1:], 1):
        count += certify([b*factorials[k] for k,b in enumerate(row)])
    print(f'{args.rows} factorial-weighted square rows certified; {count} distinct negative roots.')

if __name__ == '__main__':
    main()
