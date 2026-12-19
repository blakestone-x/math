"""Exact finite checks for the determinant inequalities in rigidity.md.

No analytic approximation is inferred from this regression. Variable u=t/L.
Run with Python 3.9+ from any directory.
"""
from fractions import Fraction as Q
from itertools import permutations

vertices = tuple(range(4))
perms = tuple(permutations(vertices))
zero, seam, end = Q(0), Q(1,4), Q(1,2)


def matrix(u, touches):
    a, b = (1-2*u)/4, (1-u)/4
    if touches:
        return ((2*a,b,b,2*b), (b,a,2*b,2*b),
                (b,2*b,a,2*b), (2*b,2*b,2*b,zero))
    # Only the two active rows are used in the single endpoint argument.
    return ((a,)*4, (a,)*4, (zero,)*4, (zero,)*4)


def value(arr, p):
    return sum(arr[i][j] for i,j in enumerate(p))


def single(u):
    return (1-2*u)/2


def swap(u):
    return Q(3,4) - u


def diagonal(u):
    return 1-2*u


def integral(f, l, r):
    # Exact for affine functions on each stated interval.
    return (r-l)*(f(l)+f(r))/2


def proof(touches, left, right, branch, witness):
    # Each monomial has an affine cost. Checking both ends certifies
    # its bound throughout. One fixed witness attains it on the interval.
    for u in (left, right):
        arr = matrix(u, touches)
        for p in perms:
            assert value(arr, p) >= branch(u), (u,p)
        assert value(arr, witness) == branch(u)


def check():
    proof(False, zero, end, single, vertices)
    proof(True, zero, seam, swap, (1,0,2,3))
    proof(True, seam, end, diagonal, vertices)
    print(f"Validated {len(perms)} determinant terms on each of 3 affine pieces.")
    one = integral(single, zero, end)
    both = integral(swap, zero, seam)+integral(diagonal, seam, end)
    loss = 2*one-both
    assert (one, both, loss) == (Q(1,8), Q(7,32), Q(1,32))
    print(f"Single endpoint {one}, merged pair {both}, maximum loss {loss}.")
    for pairs in range(3):
        area = 6*one-pairs*loss
        cost = 2*area
        print(f"{pairs} merged pairs, area >= {area}, d*pi^2/L^2 >= {cost} asymptotically.")
    assert cost == Q(11,8)
    assert Q(3,2)/cost == Q(12,11)
    # Two strict inequalities from the separated-offset estimate.
    # Square the first inequality and raise to power 17.
    assert Q(24,17)**17 > 16**2
    assert Q(3,4)*Q(27,32) > Q(1,2)
    print('Both separated-offset constants exceed 1/sqrt(2).')


if __name__ == '__main__':
    check()
