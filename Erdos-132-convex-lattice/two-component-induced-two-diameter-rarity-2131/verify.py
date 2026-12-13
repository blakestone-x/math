"""Check necessary incidence tables, not Euclidean realizations."""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations, product


def words(bound):
    for s in range(1, bound+1):
        for r in range(1, bound+1):
            for ii in combinations(range(s+r-2), s-1):
                i = j = 0
                cells = [(0, 0)]
                for t in range(s+r-2):
                    if t in ii:
                        i += 1
                    else:
                        j += 1
                    cells.append((i, j))
                yield s, r, cells


def pair(x, y):
    return ''.join(sorted((x, y)))


def check(t, left, right):
    z, l, _ = left
    y, k, _ = right
    Z, T, Y, X = 'zjrw'[:z], 'tfnh'[:l], 'yimv'[:y], 'xbco'[:k]
    V = 'V' if t == 3 else 'U'
    H = 'PQ'+Y+'A'+Z+('UV' if t == 3 else 'U')+X+'B'+T
    assert len(set(H)) == len(H)
    above = {'AB', 'PU', 'QU'}
    if t == 3:
        above.update(['QV', 'PV'])
    inner = []
    for R, S, L, M, J, K, (_, _, path) in (
            ('A', 'U', 'B', 'P', Z, T, left),
            ('Q', 'A', V, 'B', Y, X, right)):
        inner.append({pair(p, q) for p, q in product(R+J+S, L+K+M)})
        if not path:
            above.update([pair(R, M), pair(S, L)])
            continue
        above.update([pair(R, K[0]), pair(S, K[-1]),
                      pair(L, J[0]), pair(M, J[-1])])
        above.update(pair(J[i], K[j]) for i, j in path)

    flanks = {}
    for p in H:
        mask = [pair(p, v) in above for v in H]
        assert sum(m and not mask[i-1] for i, m in enumerate(mask)) == 1
        flanks[p] = {v for i, v in enumerate(H)
                     if not mask[i] and (mask[i-1] or mask[(i+1) % len(H)])}
    candidates = {pair(p, q) for p, q in combinations(H, 2)
                  if p in flanks[q] and q in flanks[p]}
    for (s, r, cells), zone in zip((left, right), inner):
        limit = (s+r - (s+r >= 3)) if cells else 0
        assert len(candidates & zone) <= limit
    noninternal = candidates - inner[0] - inner[1]
    budget = {'Q'+Z[-1]}
    if Y:
        budget.update(['P'+X[0], pair(Y[-1], T[0]), pair(Z[0], X[-1])])
        if t == 3:
            budget.update(['V'+T[-1], 'U'+Y[0]])
    else:
        budget.update(['BP', 'Q'+T[0], V+Z[0]])
        if t == 3:
            budget.update(['AU', 'V'+T[-1]])
    assert noninternal == budget, (H, noninternal, budget)
    return len(candidates)


def main():
    c = Counter()
    stair = list(words(4))
    for t, left, right in product([2, 3], stair, [(0, 0, [])]+stair):
        n = check(t, left, right)
        c[t, 1+int(bool(right[0]))] += 1
        c['pairs'] += n
    print('templates per occupied jump:', len(stair))
    for t in (2, 3):
        print('path', t, 'one occupied:', c[t, 1], 'both:', c[t, 2])
    print('mutual flank tests retained:', c['pairs'])
    # Radical guards in the selected and vacant proofs.
    assert F(7, 18)**2 < F(23, 144)
    assert 36*546 < (F(750, 4)-41)**2
    assert F(7, 5)*F(3, 5)**2 == F(63, 125) > F(1, 2)
    print('rational guards passed')


if __name__ == '__main__':
    main()
