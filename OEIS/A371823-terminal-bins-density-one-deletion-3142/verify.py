"""Finite diagnostics for 3142. Python 3.9+, standard library, assertions on."""
from collections import defaultdict
from itertools import permutations
from bisect import bisect_left, bisect_right


def pattern(p, a):
    ranks = {x: i + 1 for i, x in enumerate(sorted(p[j] for j in a))}
    return tuple(ranks[p[j]] for j in sorted(a))


def powerset(n):
    return tuple(frozenset(j for j in range(n) if i >> j & 1)
                 for i in range(1 << n))


def prefix_ties():
    parent = (1, 2)
    kids = set()
    for g in range(len(parent)):
        q = parent[:g] + (3,) + parent[g:]
        for cut in range(3):
            kids.add(q[cut:] + q[:cut])
    score = {q: len({pattern(q, a) for a in powerset(3)}) for q in kids}
    tied = sorted(q for q in kids if score[q] == max(score.values()))
    assert tied[0] == (1, 3, 2) and (3, 1, 2) in tied
    print('row 3 maximizing words incl displayed 312:', tied)


def order_map(p, phi):
    """All strict comparisons agree, in both orders."""
    return (len(set(phi.values())) == len(phi)
            and all((a < b) == (phi[a] < phi[b])
                    and (p[a] < p[b]) == (p[phi[a]] < p[phi[b]])
                    for a in phi for b in phi))


def guard_tests():
    """Enumerate hosts, arbitrary selected regions, all mask types and pairs."""
    cases = paired = changes = moved = emptyproxy = 0
    for n in range(1, 6):
        masks = powerset(n)
        allsites = masks[-1]
        for p in permutations(range(n)):
            families = defaultdict(list)
            for a in masks:
                families[pattern(p, a)].append(a)
            pos = {a: [sum(j < i for j in a) for i in range(n+1)]
                   for a in masks}
            for s in masks[1:]:
                # The small instance uses lists of length two. Any region
                # containing prescribed sites works; we prescribe all of s.
                runs = {j for j in s if j-1 not in s}
                ends = {j+1 for j in s if j+1 not in s}
                lists = {(j, d): sorted(
                    (h for h in allsites-s if d*(p[h]-p[j]) > 0),
                    key=lambda h: abs(p[h]-p[j]))[:2]
                    for j in s for d in [-1, 1]}
                w = {h for l in lists.values() for h in l}
                v = w | s
                guards = runs | ends | w | {j+1 for j in w}
                for t, family in families.items():
                    cases += 1
                    base = family[0]
                    if any(pos[a][g] != pos[base][g]
                           for g in guards for a in family):
                        continue
                    clean = [a for a in family if
                             all(len(l) < 2 or any(j in a for j in l)
                                 for l in lists.values())]
                    if not clean:
                        continue
                    x = clean[0]
                    for y in clean:
                        paired += 1
                        xy = dict(zip(sorted(x), sorted(y)))
                        image = {xy[j] for j in x & s}
                        assert image == y & s
                        local = {j: xy[j] for j in x & s}
                        local.update({j: j for j in (x-s) | (allsites-v)})
                        assert order_map(p, local)
                        if x & s != y & s:
                            moved += 1
                        for j in sorted(allsites - set(local)):
                            for h in sorted(allsites-set(local.values())):
                                if order_map(p, dict(list(local.items())+[(j,h)])):
                                    local[j] = h
                                    break
                        k = n - len(local)
                        assert all(abs(pos[x][j+1]-pos[y][j+1]) <= k for j in s)
                        # No y outside s in the following decoding.
                        preds = {}
                        for j in s:
                            start = max(g for g in runs if g <= j)
                            left = pos[x][start] + sum(start <= u < j for u in image)
                            proxy = next((u for u in lists[j, -1] if u in x), None)
                            if proxy is None:
                                low = sum(p[u] < p[j] for u in image)
                                emptyproxy += 1
                            else:
                                low = t[pos[x][proxy]] + sum(
                                    p[proxy] < p[u] < p[j] for u in image)
                            assert left == pos[y][j]
                            assert low == sum(p[u] < p[j] for u in y)
                            preds[j] = left-sum(u < j for u in image), (
                                low-sum(p[u] < p[j] for u in image))
                        # Independently restore every old vector on s.
                        for old in (a for a in masks if a <= s):
                            removed = {pos[x][max(g for g in runs if g <= j)]
                                       + sum(max(g for g in runs if g <= j) <= u < j
                                             for u in image) for j in image}
                            exterior = [v for i, v in enumerate(t) if i not in removed]
                            joined = [(i, 1, 0, v) for i, v in enumerate(exterior)]
                            joined += [(preds[j][0], 0, j, j) for j in old]
                            yorder = [(i, 1, 0, z) for i, z in enumerate(sorted(exterior))]
                            yorder += [(preds[j][1], 0, p[j], j) for j in old]
                            ranks = {(flag,z): i+1
                                     for i, (_,flag,_,z) in enumerate(sorted(yorder))}
                            recovered = tuple(ranks[flag,z] for _, flag, _, z in sorted(joined))
                            assert recovered == pattern(p, (y-s) | old)
                            changes += 1
    assert moved and emptyproxy
    print('guards n=1..5: region-types, localized pairs, moved, '
          'no predecessor, reconstructions:', cases, paired, moved, emptyproxy, changes)


def source_cuts():
    """Evaluate the sparse-block decoder on modular high-breadth hosts.
    Toy scales obey the proof inequalities but are smaller than the
    deliberately conservative asymptotic constants."""
    t = 27
    n = 2*t*t + 2*t + 1
    step = 2*t+1
    p = tuple(step*i % n for i in range(n))
    breadth = min(i + min(p[i], n-p[i]) for i in range(1, n))
    T, l = 11, 2
    assert len(set(p)) == n and breadth//2 - 1 >= 2*T and T > 5*l
    full = set(range(n))
    orders = (tuple(range(n)), p)
    flags = total = pruned = missing = ties = 0
    for shift in [0, 1, 3]:
        move = p[shift]
        for width in [step, 2*step]:
            phi = {x: x+shift for x in range(n-shift)
                   if p[x] + move < n
                   and not 1 <= p[x] <= width
                   and not 440 <= x < 470}
            assert all(p[y] == p[x]+move for x, y in phi.items())
            dom, img = set(phi), set(phi.values())
            k = n - len(dom)
            decoder = []
            for coord in orders:
                def ranks(s):
                    pos = sorted(coord[u]+1 for u in s)
                    marks = sorted(coord[u]+1 for u in full-s)[l-1::l]
                    return ([bisect_right(pos, i) for i in range(n+1)],
                            [i-l*bisect_right(marks,i) for i in range(n+1)])
                A, a = ranks(dom)
                C, c = ranks(img)
                cuts = []
                for j in range(T, n+1, T):
                    if c[j]-c[j-T] <= 4*l:
                        g = bisect_left(A, C[j])
                        assert A[g] == C[j] and abs(g-j) <= k
                        ties += int(bisect_right(A,C[j]) > g+1)
                        cuts.append((g,j))
                assert len(cuts)*(T-5*l) <= k
                flags += len(cuts)
                table = defaultdict(set)
                for v in range(n):
                    for r in range(c[coord[v]+1]-l+1,c[coord[v]+1]+l):
                        table[r].add(v)
                decoder.append((coord, a, table, cuts))
            for u in range(n):
                candidates = set.intersection(*[
                    tab[a[o[u]+1]] for o,a,tab,_ in decoder])
                total += len(candidates)
                keep = [v for v in candidates if all(
                    (o[u]+1 <= g) == (o[v]+1 <= j)
                    for o,_,_,cuts in decoder for g,j in cuts)]
                assert len(keep) <= 1
                if u in phi:
                    assert keep == [phi[u]]
                else:
                    missing += 1
                pruned += len(candidates)-len(keep)
    assert pruned and ties
    print('decoder n, breadth, flags, tied cuts, candidate pairs, '
          'pairs removed, omitted sources:', n, breadth, flags, ties, total,
          pruned, missing)


def terminal_tests():
    """Toy histories testing the three anchor cases under arbitrary terminal
    recuts. They test the stated implications, not OEIS maximizing rows."""
    n, H, R, L = 1000, 40, 3, 2
    f, m, last, q = 500, 502, 504, 2
    assert H > 10*R and m >= f+q
    rows = hits = split = sparse = crowded = pairs = 0
    for mode in ['old', 'surviving', 'split']:
        x = f if mode == 'old' else f+1
        y, z = x-1, f+1
        order = {119:y, 240:x, 350:f+2,
                 (180 if mode == 'split' else 420):f+3, 490:f+4}
        if mode == 'old':
            order[39] = z
        for v in range(f-2*H,f):
            if v != y:
                order[v+400] = v
        old_left = iter(range(1,f-2*H))
        future = iter(range(last+1, n+1))
        for j in range(n):
            if j not in order and (40 if mode == 'old' else 120) <= j < 240:
                order[j] = next(future)
        for j in range(n):
            if j not in order:
                label = next(old_left,None)
                order[j] = next(future) if label is None else label
        base = [order[i] for i in range(n)]
        assert sorted(base) == list(range(1,n+1))
        for reverse in range(2):
            if reverse:
                base.reverse()
            for rotate in range(H):
                w = base[rotate:]+base[:rotate]
                pos = {v:i for i,v in enumerate(w)}
                def dist(a,b):
                    return min((pos[a]-pos[b]) % n, (pos[b]-pos[a]) % n)
                new = range(f,last+1)
                for t in new:
                    assert all(dist(t,r)>H for r in range(t-2*H,t))
                starts = [0]
                for a in w:
                    starts.append(starts[-1]+int(a < f))
                def old(v):
                    j = pos[v]//H*H
                    return starts[min(j+H,n)]-starts[j]
                def delta2(a,b):
                    # Twice the weighted path distance, with half endpoints.
                    i,j = sorted([pos[a],pos[b]])
                    k = 2*(starts[j]-starts[i])-int(w[i] < f)+int(w[j] < f)
                    return min(k,2*starts[n]-k)
                r = [a for a in w if a <= m]
                assert (r.index(x)-r.index(y)) % m in [1,m-1]
                assert abs(x-y)+1 <= L
                assert z >= m-q+1 and delta2(z,x)<=2*R
                if mode == 'split':
                    t = f+3
                    assert old(t) <= 6*R and delta2(x,t) <= 2*R
                    anchor = t
                    split += 1
                else:
                    oldrow = f if mode == 'old' else last
                    r = [a for a in w if a <= oldrow]
                    assert (r.index(x)-r.index(y)) % oldrow in [1,oldrow-1]
                    anchor = x  # allowed as first letter at the chosen recut
                assert delta2(z,anchor) <= 4*R
                if old(z) > 6*R:
                    crowded += 1
                else:
                    sparse += 1
                heavy = [a for a in new if old(a)>6*R]
                for a in w:
                    num = sum(delta2(a,t)<=4*R for t in heavy)
                    assert num <= 2
                    pairs += int(num == 2)
                    hits += num
                rows += 1
    assert split and crowded and sparse and pairs
    print('terminal recuts, split cases, sparse/crowded witnesses, '
          'anchor hits, two-hit anchors:', rows, split, sparse, crowded, hits, pairs)


if __name__ == '__main__':
    prefix_ties()
    source_cuts()
    terminal_tests()
    guard_tests()
