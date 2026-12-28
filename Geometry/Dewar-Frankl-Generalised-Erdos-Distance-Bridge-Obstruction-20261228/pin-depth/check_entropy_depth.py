"""Finite entropy checks. Numerical tolerance only for analytic inequalities."""
from collections import Counter
from itertools import permutations, product
from math import fsum, log
from random import Random

EPS = 2e-10


def ent(counts):
    n = sum(counts)
    return log(n) - fsum(k*log(k) for k in counts if k)/n


def entropy(seq):
    return ent(list(Counter(seq).values()))


def convolve(f, g):
    p = len(f)
    return [sum(f[(j+i) % p]*g[j] for j in range(p)) for i in range(p)]


def digit_checks():
    total = uniform = atom = 0
    for p in (2, 3, 5):
        base = list(product(range(3), repeat=p))[1:]
        for f in base:
            hf = ent(f)
            d = ent(convolve(f, f))-hf
            for g in base:
                hg = ent(g)
                joint = ent(convolve(f, g)) - (hf+hg)/2
                assert joint+EPS >= abs(hf-hg)/2
                assert 2*joint+EPS >= d
                total += 1
            spike = list(f)
            spike[0] += 500
            assert ent(convolve(spike, spike))+EPS >= 1.3*ent(spike)
            atom += 1
            flat = [100+a for a in f]
            assert log(p)-ent(convolve(flat, flat)) <= 0.04*(log(p)-ent(flat))+EPS
            uniform += 1
    print('Prime-digit comparisons', total, 'near-uniform', uniform, 'near-atom', atom)


def diff(x, y):
    return (x[0]-y[0], x[1]-y[1])


def mul(z, x):
    return z[0]*x[0]-z[1]*x[1], z[0]*x[1]+z[1]*x[0]


def norm(z):
    return z[0]**2+z[1]**2


def profile(X, blocks, fine=False):
    labels = [()] * len(X)
    h = 0
    values = []
    for p, root, k in blocks:
        assert (1+root*root) % p**k == 0
        for j in (range(1, k+1) if fine else [k]):
            labels = [s+((x+y*root) % (p**j),) for s, (x, y) in zip(labels, X)]
            h1 = entropy(labels)
            values.append(h1-h)
            h = h1
    return values


def distance(v, w):
    return fsum(abs(x-y) for x, y in zip(v, w))

def clusters():
    rng = Random(731)
    blocks = [(5, 7, 2), (5, -7, 2), (13, 5, 1)]
    trials = 0
    for seq in permutations(blocks):
        for _ in range(10):
            universe = list(product(range(31), repeat=2))
            all_pts = rng.sample(universe, 48)
            X, Y = all_pts[:31], all_pts[31:]
            px, py = profile(X, seq), profile(Y, seq)
            whole = profile(all_pts, seq)
            weighted = [(31*x+17*y)/48 for x, y in zip(px, py)]
            assert all(v >= w-EPS for v, w in zip(whole, weighted))
            assert sum(whole)-sum(weighted) <= ent([31, 17])+EPS
            for r in ((2, 1), (2, -1), (2, 3), (5, 0), (1, 0), (0, 1)):
                R = [mul(r, x) for x in X]
                pr = profile(R, seq)
                assert distance(pr, px) <= 2*log(norm(r))+EPS
                D = [diff(x, y) for x, y in product(R, Y)]
                bound = 2*entropy(D)-log(len(R))-log(len(Y))
                assert distance(pr, py) <= bound+EPS
                assert distance(profile(R, seq, True), profile(Y, seq, True)) <= bound+EPS
                assert distance(px, py) <= 2*log(norm(r))+bound+EPS
                trials += 1
    print('Cluster and scaling checks', trials)
    # A scalar may shift entropy between successive digits.
    X = [(x, 0) for x in range(5)]
    Y = [(5*x, 0) for x in range(5)]
    assert distance(profile(X, blocks[:1]), profile(Y, blocks[:1])) < EPS
    assert distance(profile(X, blocks[:1], True), profile(Y, blocks[:1], True)) > 3
    print('Complete block preserved, individual digit shift detected')


def exponents():
    # In units of delta for exponents of the polynomial height budget.
    assert -8+2 == -6
    assert -6+1 < -4
    assert -6+2 == -4
    assert -4-(-3) == -1
    assert -6+8/2 == -2
    print('Exponent identities checked', 5)


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Use assertions')
    digit_checks()
    clusters()
    exponents()
    print('PASS')
