"""Finite exact account. Run python3 -IB verify.py without -O."""
from collections import Counter
from itertools import combinations, combinations_with_replacement, product


def edge(x, y):
    return ''.join(sorted((x, y)))


def active(blocks):
    # The two forward chains start immediately after the occupied wrap.
    count = sum(map(len, blocks)) + 6
    A = 'ABCDEFGHIJKLMN'[:count]
    div = sum(w.count(0) for w in blocks) + 3
    i, j = 0, div
    paths = []
    for w in blocks:
        path = [(A[i], A[j])]
        for bit in w:
            i += bit == 0
            j += bit == 1
            path.append((A[i], A[j]))
        paths.append(path)
        i += 1
        j += 1
    assert i == div and j == count

    jumps = []                  # (x,p,y,r): diameters xy, pr; sides xp, yr
    for t, path in enumerate(paths):
        x, y = path[-1]
        p, r = paths[t+1][0] if t < 2 else (A[div], A[0])
        jumps.append((x, p, y, r))
    D = {edge(*pair) for path in paths for pair in path}
    mates = {v: {x for x in A if edge(v, x) in D} for v in A}
    removed = {x for v in A for x in sorted(mates[v])[1:-1]}
    assert len(D) == len(A)-3

    turns = set()
    for path in paths:
        for l, m, r in zip(path, path[1:], path[2:]):
            if set(l).isdisjoint(r):
                turns.add(edge(*((set(l) | set(r)) - set(m))))
    assert len(turns) == len(A) - 9 - len(removed)
    return A, div, D, mates, removed, turns, paths, jumps


def obstruction(diag, occ, marks):
    # Inspect both directions at each vacant jump; both chains keep their
    # indices in a reverse reading.  Any such jump has a selected side.
    A, div, D, _, _, _, paths, jumps = diag
    for t in range(2):
        if t in occ:
            continue
        x, p, y, r = jumps[t]
        if not {edge(x, r), edge(y, p)} <= marks:
            continue
        for path, adj in [(paths[t], paths[t+1][0]),
                          (paths[t+1][::-1], paths[t][-1])]:
            if len(path) < 3:
                continue
            a, b, c = map(set, path[-3:])
            if a & c:            # last two steps alike: no reading
                continue
            Z, = a & b
            V, = a - b
            R, = b & c
            W, = c - b
            if edge(W, V) not in marks:
                continue
            N, S = adj if W in A[:div] else adj[::-1]
            word = W+N+V+R+S+Z
            order = ''.join(letter for letter in A if letter in word)
            assert len(order) == 6
            assert word in order*2 or word[::-1] in order*2
            pairs = {edge(v, w) for v, w in combinations(word, 2)}
            assert pairs & D == {edge(W,R), edge(R,Z), edge(Z,V), edge(N,S)}
            assert pairs & marks == {edge(W,S), edge(N,R), edge(W,V)}
            assert {W+N, R+S} in ({x+p, y+r}, {p+x, r+y})
            return True
    return False


def families():
    stats = Counter()
    # A block contains one step per vertex beyond its first two.
    for lengths in product(range(1, 7), repeat=3):
        size = 6 + sum(lengths)
        if size > 14:
            continue
        u, v, _ = lengths
        for seq in product(range(2), repeat=sum(lengths)):
            blocks = seq[:u], seq[u:u+v], seq[u+v:]
            repeats = sum(x == y for w in blocks for x, y in zip(w, w[1:]))
            if repeats > 1:
                continue
            diag = active(blocks)
            A, div, D, mates, removed, turns, paths, jumps = diag
            assert repeats == len(removed)
            for occ in ((2,), (0, 2), (1, 2)):
                r = len(occ)
                if repeats > 2-r:
                    continue
                slots = turns.copy()
                for t, (x, p, y, z) in enumerate(jumps):
                    if t not in occ:
                        slots |= {edge(x, z), edge(y, p)}
                assert len(slots) == size - 3 - repeats - 2*r
                assert not (slots & D)
                for k in range(3-r-repeats):
                    # With residual budget 2-r-repeats-k we can lose at
                    # most that many of the 2(3-r) possible junctions.
                    jmin = 2*(3-r) - (2-r-repeats-k)
                    if size + 2*r + jmin > 19:
                        continue
                    for absent in combinations(sorted(slots), k):
                        marks = slots - set(absent)
                        stats['coarse'] += 1
                        long = [t for t,w in enumerate(blocks) if len(set(w))==2]
                        if not long:
                            stats['stars'] += 1
                            continue
                        if len(long)==1 and lengths[long[0]]==2:
                            stats['P4'] += 1
                            continue
                        if obstruction(diag, occ, marks):
                            stats['local'] += 1
                            continue
                        assert 2-r-repeats-k == 0
                        assert len(long)==1
                        ell, = long
                        assert all(lengths[t]==1 for t in range(3) if t != ell)
                        n = lengths[ell]+2
                        assert 5 <= n <= 7
                        kind = 'A' if r == 2 else ('C' if repeats else 'B')
                        # Locate the obstruction to a terminal reading at the
                        # long block, directly from the original cells.
                        vacant = {ell, (ell-1)%3} - set(occ)
                        if kind == 'A':
                            assert not vacant
                        else:
                            t, = vacant
                            path = paths[ell] if t == ell else paths[ell][::-1]
                            a, b, c = map(set, path[-3:])
                            if kind == 'B':
                                assert not a & c
                                corner = edge(*((a | c) - b))
                                x, p, y, z = jumps[t]
                                assert absent[0] in (corner, edge(x,z), edge(y,p))
                            else:
                                assert a & c
                        stats[kind] += 1
                        yield kind, n, diag, occ, marks
    print('Coarse diagrams and disjoint dispositions:', sorted(stats.items()))
    assert stats['coarse']*2 == sum(stats.values())


def cut_words(n, occ):
    # Beyond two endpoints per occupied jump at most 7-n places remain.
    for extra in range(8-n):
        for L in (range(extra+1) if len(occ)==2 else (0,)):
            for word in product('xy', repeat=extra):
                words = {2: word[L:]}
                if len(occ)==2:
                    words[occ[0]] = word[:L]
                yield words

def polygon(diag, marks, words):
    A, _, D, mates, removed, _, _, jumps = diag
    cuts, arms, doubles = [], [], []
    ctrl, shores, pairs = {}, {}, {}
    for t, (x, p, y, r) in enumerate(jumps):
        if t not in words:
            assert {edge(x,r), edge(y,p)} & marks
            doubles += [x+p, y+r]
            ctrl[x+p] = {y,r}
            ctrl[y+r] = {x,p}
            pairs[x+p] = (y,r)
            pairs[y+r] = (x,p)
            continue
        word = words[t]
        X = ('ghi' if t==2 else 'abc')[:1 + word.count('x')]
        Y = ('jkl' if t==2 else 'def')[:1 + word.count('y')]
        shores[x], shores[y] = X, Y
        arms += [x+Y[0], p+Y[-1], y+X[0], r+X[-1]]
        i = j = 0
        cuts.append(X[0]+Y[0])
        for bit in word:
            i += bit == 'x'
            j += bit == 'y'
            cuts.append(X[i]+Y[j])
        pairs[x+X[0]] = (y,Y[0])
        pairs[X[-1]+p] = (Y[-1],r)
        pairs[y+Y[0]] = (x,X[0])
        pairs[Y[-1]+r] = (X[-1],p)

    assert all(set(t).isdisjoint(removed) for t in doubles)
    # No marked cross pair between the components at the occupied wrap.
    paths = diag[6]
    a0 = {v for pair in paths[0] for v in pair}
    a2 = {v for pair in paths[2] for v in pair}
    assert all(edge(x,y) not in D | marks for x in a0 for y in a2)

    H = list(''.join(v+shores.get(v,'') for v in A))
    high = {v:set() for v in H}
    for x, y in list(D | marks) + cuts + arms:
        high[x].add(y)
        high[y].add(x)
    prev = {v:H[k-1] for k,v in enumerate(H)}
    nxt = {u:v for v,u in prev.items()}

    # Verify each low side's exterior-comparison witnesses.
    for x in H:
        y = nxt[x]
        assert y not in high[x]
        if x+y not in pairs:
            assert any((edge(x,z) in D) == (edge(y,z) in D)
                       for z in high[x] & high[y])
        else:
            z,w = pairs[x+y]
            assert len({x,y,z,w}) == 4
            assert z in high[x] and w in high[y]
            assert {edge(x,w),edge(y,z),edge(z,w)}.isdisjoint(D)

    flank, ext = {}, {}
    for k,v in enumerate(H):
        row = H[k+1:] + H[:k]
        indices = [j for j,t in enumerate(row) if t in high[v]]
        assert indices == list(range(min(indices), max(indices)+1))
        assert min(indices)>0 and max(indices)+1<len(row)
        l, h = row[min(indices)-1], row[max(indices)+1]
        flank[v] = {l,h}
        if v not in A:
            if l in removed:
                flank[v].add(prev[l])
            if h in removed:
                flank[v].add(nxt[h])
            continue
        x = min(row.index(t) for t in mates[v])
        y = max(row.index(t) for t in mates[v])
        assert set(row[x:y+1]) == mates[v]
        before, after = row[min(indices):x], row[y+1:max(indices)+1]
        assert len(before)<=1 and len(after)<=1
        for side, neighbor in [(before,prev[v]), (after,nxt[v])]:
            for t in side:
                if t in A:
                    assert neighbor in mates[t]
                else:
                    assert neighbor not in A and neighbor in high[t]
        ext[v] = before, after
    return H, prev, nxt, high, flank, ext, doubles, ctrl


def score(diag, poly, singles):
    A, _, D, mates, removed, _, _, _ = diag
    H, prev, nxt, hh, flank, ext, J, ctrl = poly
    high = {v:set(a) for v,a in hh.items()}
    # Each single's first letter names its support; increasing tags
    # for the same support name the singles in angular order.
    single = [v+'s'+str(j) for j,v in enumerate(singles)]
    sites = J + single
    for s in sites:
        high[s] = set(s) if s in J else {s[0]}
        for v in high[s]:
            high[v].add(s)
    assert len(high)==19 and sum(map(len, high.values()))==2*(20+len(D))

    tests = {v:[] for v in high}
    for v in A:
        first, last = ext[v]
        l, h = prev[v]+v, v+nxt[v]
        row = (first + ([l] if l in J else []) +
               [s for s in single if s[0]==v] +
               ([h] if h in J else []) + last)
        assert len(row)==len(high[v]-mates[v]) and set(row)==high[v]-mates[v]
        for k,t in enumerate(row):
            tests[t].append((v, set(row[:k]), set(row[k+1:])))

    def permits(x,y):
        for v,left,right in tests[x]:
            if ((y==nxt[v] or left-high[y]) and
                (y==prev[v] or right-high[y])):
                return False
        return True

    edges = []
    for x,y in combinations(H+sites, 2):
        if y in high[x]:
            continue
        if x in H and y in H:
            if y not in flank[x] or x not in flank[y]:
                continue
        elif x in H:
            l, h = prev[y[0]], nxt[y[-1] if y in J else y[0]]
            options = {l,h}
            if l in removed:
                options.add(prev[l])
            if h in removed:
                options.add(nxt[h])
            if x not in options:
                continue
            if y in J and not (ctrl[y]&high[x] or mates.get(x,set())&high[y]):
                continue
        else:
            if x in J and not ctrl[x]&high[y]:
                continue
            if y in J and not ctrl[y]&high[x]:
                continue
        if permits(x,y) and permits(y,x):
            edges.append((x,y))
    return len(edges)


def run():
    count = Counter()
    for kind,n,diag,occ,marks in families():
        A, _, _, _, removed, _, _, _ = diag
        supports = [v for v in A if v not in removed]
        for words in cut_words(n, occ):
            poly = polygon(diag, marks, words)
            number = 19 - len(poly[0]) - len(poly[6])
            assert 0 <= number <= 7-n
            for singles in combinations_with_replacement(supports, number):
                total = score(diag, poly, singles)
                assert total <= 19
                count[kind,n,total] += 1
    for kind,n in product('ABC', [5,6,7]):
        row = sorted((r,v) for (a,b,r),v in count.items() if a==kind and b==n)
        print(kind, n, sum(v for _,v in row), 'max', row[-1][0], 'histogram', row)
    print('Total placements', sum(count.values()))


if __name__ == '__main__':
    run()
