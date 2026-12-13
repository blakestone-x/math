"""Necessary profiles and slot tables, not tests of planar realizability."""
from itertools import combinations, product


def profiles():
    out = []
    for t, u in product(range(1, 4), range(4, 7)):
        for leaf in range(1+u//2):  # zero means none; reflect the large path
            graph = [set((j, j+1)) for j in range(u)]
            if leaf:
                graph.append(set((leaf, u+1)))
            if any(len(V := set.union(*triple)) == 6
                   and sum(e <= V for e in graph) == 3
                   for triple in combinations(graph, 3)):
                continue
            for (st, a), (su, b) in product(masks(t, 0), masks(u, leaf)):
                if a+b >= 1:
                    out.append((str(t), str(u)+(f'+{leaf}' if leaf else ''),
                                st, su, str(a+b-1)))
    return out


def masks(t, leaf):
    for bits in product([0, 1], repeat=t-1):
        J = {j+1 for j, bit in enumerate(bits) if bit}
        if leaf in J or any(x+1 in J for x in J):
            continue
        blocked = sum((j != leaf and j-1 in J) or
                      (j+1 != leaf and j+2 in J) for j in range(1, t-1))
        z = ((t == 1) - bool(leaf) + len(J) - (1 in J)
             - (t-1 in J) - blocked)
        yield (''.join(map(str, sorted(J))) or '-', z)


def words(bound=4):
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
    q = int(z > 0) + int(y > 0)
    Z, T, Y, X = 'zjrw'[:z], 'tfnh'[:l], 'yimv'[:y], 'xbco'[:k]
    path = '0123456'[:t+1]
    even, odd = path[::2], path[1::2]
    g, h = even[-1], odd[-1]
    H = even+Y+'A'+Z+odd+X+'B'+T
    assert len(set(H)) == len(H)
    D = {'AB'} | {pair(x, y) for x, y in zip(path, path[1:])}
    units = {pair(x, y) for x, y in zip(path, path[3:])}
    inner = []
    vacant = []
    for R, S, L, M, J, K, (_, _, cells) in (
            ('A', '1', 'B', '0', Z, T, left),
            (g, 'A', h, 'B', Y, X, right)):
        inner.append({pair(p, q) for p, q in product(R+J+S, L+K+M)})
        if not cells:
            units.update([pair(R, M), pair(S, L)])
            vacant.append((R+S, L+M))
            continue
        units.update([pair(R, K[0]), pair(S, K[-1]),
                      pair(L, J[0]), pair(M, J[-1])])
        units.update(pair(J[i], K[j]) for i, j in cells)
    above = D | units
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
    if q == 2:
        assert t == 4
        tab = ['2'+Z[-1], '2'+X[0], Y[0]+'1', Y[-1]+T[0],
               Z[0]+X[-1], '3'+T[-1]]
    elif q == 1:
        tab = ['2'+Z[-1], even[-2]+'B', g+T[0], 'A'+odd[-2],
               Z[0]+h, '3'+T[-1]]
        if t >= 5:
            tab.append('05')
        if t >= 6:
            tab.append('61')
    else:
        tab = ['0'+g, '2A', even[-2]+'B', 'A'+odd[-2], '1'+h, '3B']
        if t >= 5:
            tab.append('05')
        if t >= 6:
            tab.append('61')
    assert noninternal == {pair(*x) for x in tab}
    for rows in product(*vacant):
        pays = []
        for row in rows:
            for x in row:
                idx = H.index(x)
                flank, = [H[(idx+k) % len(H)] for k in [-1, 1]
                          if H[(idx+k) % len(H)] not in row]
                pay, = [p for p in noninternal if flank in p and
                        pair(x, p.replace(flank, '')) in units]
                pays.append(pay)
        assert len(pays)-len(set(pays)) <= (q == 0)
    return len(candidates)


def main():
    print('small large small-selected large-selected max-i')
    for row in profiles():
        print(*row)
    stairs = list(words())
    no = (0, 0, [])
    for q, t in [(2, 4)] + list(product([1, 0], range(4, 7))):
        n = cnt = 0
        for left, right in product(stairs if q >= 1 else [no],
                                   stairs if q == 2 else [no]):
            n += 1
            cnt += check(t, left, right)
        print('occupied', q, 'path', t, 'masks', n, 'candidate pairs', cnt)


if __name__ == '__main__':
    main()
