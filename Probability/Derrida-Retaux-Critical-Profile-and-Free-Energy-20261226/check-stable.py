"""Exact finite checks of the largest-child and coefficient identities.

Runs in the standard Python library. These are algebra checks with finitely
supported critical laws. They do not test or prove a limiting assertion.
"""
from fractions import Fraction as Q
from itertools import product
from math import prod


def convolution(x, y):
    out = [Q(0)] * (len(x) + len(y) - 1)
    for i, v in enumerate(x):
        for j, w in enumerate(y):
            out[i+j] += v*w
    return out


def check(m, depth):
    a = m - 1
    p1 = Q(1, 4*m*m)
    p2 = (1 - (1 + (a-1)*m)*p1)/(1 + (2*a-1)*m*m)
    ordinary = [1-p1-p2, p1, p2]
    layers, scales = [], [Q(1)]
    R = [Q(1)]
    for _ in range(depth):
        f = [m**k*p for k, p in enumerate(ordinary)]
        layers.append(f)
        assert sum(ordinary) == 1
        assert a*sum(k*w for k, w in enumerate(f)) == sum(f)
        scales.append(scales[-1]*sum(f)**a)
        for _ in range(a):
            R = convolution(R, f)
        summed = [Q(1)]
        for _ in range(m):
            summed = convolution(summed, ordinary)
        ordinary = [summed[0]+summed[1]] + summed[2:]

    # Direct enumeration of the full array of independent tilted siblings.
    # Each path gives one possible shift, then one weight per terminal k.
    hdist = [Q(0)] * len(R)
    terms = [Q(0)] * len(ordinary)
    sibling_vectors = [list(product(range(len(f)), repeat=a)) for f in layers]
    for vectors in product(*sibling_vectors):
        weight = prod(prod(f[x] for x in v) for v, f in zip(vectors, layers))
        shift = sum(map(sum, vectors))
        hdist[shift] += weight
        for initial, val in enumerate(layers[0]):
            k = initial + shift - depth
            if initial == 0 or k <= 0:
                continue
            z, w = initial, weight*val
            for v in vectors:
                if z < max(v):
                    w = Q(0)
                    break
                w /= (1 + v.count(z))
                z += sum(v)-1
                if z <= 0:
                    w = Q(0)
                    break
            if w:
                assert z == k and 0 < k < len(terms)
                terms[k] += w
    assert hdist == R and sum(R) == scales[-1]
    assert terms[1:] == [m**k*ordinary[k] for k in range(1, len(ordinary))]

    # Directly test the finite-product derivative inequalities.
    c, error = [Q(0)]*len(R), [Q(0)]*len(R)
    for f in layers:
        positive = [Q(0)] + [x/f[0] for x in f[1:]]
        for k, v in enumerate(positive):
            c[k] += a*k*v
        for k, v in enumerate(convolution(positive, positive)[:len(R)]):
            error[k] += a*k*v
    upper = convolution(c, R)
    excess = convolution(error, R)
    for h, mass in enumerate(R):
        assert 0 <= upper[h] - h*mass <= excess[h]
    print(f'm={m}, n={depth}, {prod(map(len, sibling_vectors))} arrays, '
          f'{len(R)} coefficients checked')


if __name__ == '__main__':
    for m, depth in [(2, 5), (3, 3), (4, 2)]:
        check(m, depth)
