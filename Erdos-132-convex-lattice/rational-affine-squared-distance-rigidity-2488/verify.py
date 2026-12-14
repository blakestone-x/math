"""Exact diagnostics for the rational affine squared-distance theorem."""
from fractions import Fraction as F
from itertools import permutations


# A pair (a,b) stands for a+b*sqrt(5).
def add(x, y):
    return x[0]+y[0], x[1]+y[1]


def mul(x, y):
    a, b = x
    c, d = y
    return a*c+5*b*d, a*d+b*c


def scale(q, x):
    return q*x[0], q*x[1]


def functional(x):
    return F(2, 5)*x[0]


def det(A):
    n = len(A)
    r = F(0)
    for perm in permutations(range(n)):
        p = F(1)
        for i, j in enumerate(perm):
            p *= A[i][j]
            for k in range(i):
                if perm[k] > j:
                    p = -p
        r += p
    return r


def mm(A, B):
    return [[sum(a*b for a, b in zip(row, col)) for col in zip(*B)] for row in A]


lengths = [(F(0), F(0)), (F(5, 2), F(-1, 2)), (F(5, 2), F(1, 2))]
dual = [None, (F(1, 2), F(-1, 2)), (F(1, 2), F(1, 2))]


def index(i, j):
    return min((i-j) % 5, (j-i) % 5)


def gram(i, j):
    return scale(F(1, 2), add(add(lengths[index(i, 0)], lengths[index(j, 0)]),
                              scale(-1, lengths[index(i, j)])))


# With vertex 0 as origin, columns of U are (p_1 . p_j, p_2 . p_j)
# written in two rational coordinates each. H uses the basis e_j-e_0.
U = [list(row) for row in zip(*(gram(1, j)+gram(2, j) for j in range(1, 5)))]
assert det(U)
for j in range(1, 5):
    for k in range(1, 5):
        assert functional(gram(j, k)) == F(1+int(j == k), 2)
for i in (1, 2):
    t = dual[i]
    for j in (1, 2):
        assert functional(mul(t, lengths[j])) == int(i == j)
    A = [[int(index(a, b) == i) for b in range(5)] for a in range(5)]
    C = []
    for j in range(1, 5):
        col = [row[0]-row[j] for row in A]
        avg = F(sum(col), 5)
        C.append([v-avg for v in col[1:]])
    C = [list(row) for row in zip(*C)]
    a, b = t
    B = [[a, 5*b, 0, 0], [b, a, 0, 0], [0, 0, a, 5*b], [0, 0, b, a]]
    assert mm(U, C) == mm(B, U)
    assert sum(C[k][k] for k in range(4)) == 2
print("Regular pentagon: det U =", det(U), "; both simplex and dual multiplication checks passed")

budget = 0
relations = 0
for n in range(5, 2001):
    pairs = n*(n-1)//2
    cap = 1+(pairs-1)//(n+1)
    assert cap == n//2
    if not n % 2:
        assert pairs-(cap-1)*(n+1) == 1
        assert n-1 == 2*(cap-1)+1
    else:
        assert n == 2*cap+1
        for q in range(3, n, 2):
            if n % q:
                continue
            # Sum of squares over the full and the q-subpolygon,
            # represented by coefficients on powers of a primitive nth root.
            coeff = [0]*n
            for m, w in [(n, q), (q, -n)]:
                for j in range(1, m):
                    h = j*(n//m)
                    coeff[0] += 2*w
                    coeff[h] -= w
                    coeff[n-h] -= w
            # Replace cosines by roots, then kill complete root sums.
            for j in range(n):
                coeff[j] += 2*q
            for j in range(0, n, n//q):
                coeff[j] -= 2*n
            assert not any(coeff)
            assert q*(n-1)-n*(q-1) == n-q > 0
            relations += 1
    budget += 1
print("Pair-budget orders:", budget, "; composite polygon relations:", relations)
