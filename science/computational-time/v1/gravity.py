"""Run python gravity.py > gravity.csv using Python 3.10+ and NumPy.
Checks a designed static metric on a uniformly random two-order.
The two windows use latent coordinates only to select probe locations.
"""
import csv
import math
import statistics
import sys
from itertools import permutations
import numpy as np

SEED = 127364
DESIGN = [(4096, 200), (16384, 120), (65536, 60)]


def cost(p, f):
    s = max(0., .25*(1+p-f)**2 - p)
    return 1+math.sin(2*math.pi*math.sqrt(s))**2


def marks(perm):
    # perm lists distinct ranks 0 to n-1. A Fenwick tree counts prior smaller ranks.
    n = len(perm)
    tree = [0]*(n+1)
    result = []
    for i, r in enumerate(perm):
        j, past = r, 0
        while j:
            past += tree[j]
            j -= j & -j
        future = n-1-i-r+past
        result.append(cost(past/(n-1), future/(n-1)))
        j = r+1
        while j <= n:
            tree[j] += 1
            j += j & -j
    return result


def depth(ranks, weights):
    # Maximum total weight of a strictly increasing subsequence.
    by_rank = {r: k+1 for k, r in enumerate(sorted(ranks))}
    tree = [0.]*(1+len(ranks))
    best = 0.
    for r, w in zip(ranks, weights):
        j, prev = by_rank[r]-1, 0.
        while j:
            prev = max(prev, tree[j])
            j -= j & -j
        s = prev+w
        best = max(best, s)
        j = by_rank[r]
        while j < len(tree):
            tree[j] = max(tree[j], s)
            j += j & -j
    return best


def check():
    for n in range(2, 8):
        for p in permutations(range(n)):
            oracle = [cost(sum(k < r for k in p[:i])/(n-1),
                           sum(k > r for k in p[i+1:])/(n-1))
                      for i, r in enumerate(p)]
            assert marks(p) == oracle
            scores = []
            for i, r in enumerate(p):
                scores.append(oracle[i]+max([0.]+[scores[j] for j in range(i) if p[j]<r]))
            assert abs(max(scores)-depth(p, oracle)) < 1e-12
    assert depth([], []) == 0.


def trial(rng, n):
    u, v = np.sort(rng.random(n)), rng.random(n)
    ranks = np.argsort(np.argsort(v)).tolist()
    w = marks(ranks)
    errors = np.abs(w-(1+np.sin(math.pi*(v-u))**2))
    row = [float(errors.max())]
    # Side 1/8. Compare the weight per ordinary depth unit in each window.
    # For exact continuum h, all local weights lie within sin^2(pi/8) of h(x).
    for x in (0., .25):
        idx = np.flatnonzero((np.abs(u-(.5-x)) < 1/16) & (np.abs(v-(.5+x)) < 1/16))
        r = [ranks[i] for i in idx]
        assert len(r)
        row.append(depth(r, [w[i] for i in idx])/depth(r, [1.]*len(r)))
    return row+[row[1]/row[2]]


if __name__ == '__main__':
    check()
    rng = np.random.default_rng(SEED)
    out = csv.writer(sys.stdout, lineterminator='\n')
    out.writerow(['n','trials','mean_max_cost_error','mean_gain_A','mean_gain_B',
                  'mean_gain_ratio','ratio_mc_se'])
    for n, trials in DESIGN:
        cols = list(zip(*(trial(rng, n) for _ in range(trials))))
        out.writerow([n, trials]+[round(statistics.mean(c), 7) for c in cols]
                     +[round(statistics.stdev(cols[-1])/math.sqrt(trials), 7)])
