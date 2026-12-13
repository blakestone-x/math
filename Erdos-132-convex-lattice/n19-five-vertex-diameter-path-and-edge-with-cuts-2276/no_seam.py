"""No occupied seam: complete unit words and d-pair bounds for 2276.

Python 3.10+ with assertions enabled. No geometry is sampled.
"""
from collections import Counter
from itertools import combinations, product

if not __debug__:
    raise RuntimeError('Run with assertions enabled')

A = '1356247'
D = ['12', '23', '34', '45', '67']
mate = {z: set() for z in A}
for x, y in D:
    mate[x].add(y)
    mate[y].add(x)


def pair(x, y):
    return tuple(sorted((x, y)))


def subsets(s):
    for n in range(len(s)+1):
        for u in combinations(s, n):
            yield set(u)


# One bit per vector of single populations truncated at two.
codes = list(product(range(3), repeat=7))
allmask = (1 << len(codes)) - 1
singles = [z+t for z in A for t in '-+']
act = {z+t: sum(1 << k for k, v in enumerate(codes) if v[A.index(z)] >= n)
       for z in A for n, t in enumerate('-+', start=1)}
size = {n: sum(1 << k for k, v in enumerate(codes)
               if sum(v) == n or (sum(v) < n and 2 in v)) for n in range(13)}


def words():
    for q in (1, 2):
        for M in subsets(['14', '25'] + (['46', '57'] if q == 1 else [])):
            for J in subsets(['56', '47'] if q == 1 else []):
                for i in (0, 1):
                    # drop=-1 means all arms. Only q=1 allows a missing arm.
                    for drop in range(-1, 4):
                        for bridge in (0, 1):
                            if len(M)+len(J)+3*q-(drop >= 0)-bridge < 8+i:
                                continue
                            assert q == 1 or not (drop >= 0 or bridge or i)
                            for c in range(2*q, 13-i-len(J)):
                                # c=2q + length of step words + number of B steps
                                steps = c-2*q-bridge
                                if steps < bridge:
                                    continue
                                for z in product('XYB' if bridge else 'XY', repeat=steps):
                                    if z.count('B') != bridge:
                                        continue
                                    w = ''.join(z)
                                    if q == 1:
                                        yield (w,), M, drop, J, i
                                    else:
                                        for cut in range(steps+1):
                                            yield (w[:cut], w[cut:]), M, drop, J, i


def lists(word, x, y):
    L, R = [x+'0'], [y+'0']
    cells = [(L[0], R[0])]
    for step in word:
        if step != 'Y':
            L.append(x+str(len(L)))
        if step != 'X':
            R.append(y+str(len(R)))
        cells.append((L[-1], R[-1]))
    return L, R, cells


def screen(word, M, drop, J, i):
    q = len(word)
    H, cuts, arms = list(A), [], []
    for t, (r, s, l, v) in enumerate(['6271', '5647'][:q]):
        L, R, cells = lists(word[t], *('xy', 'uv')[t])
        H[H.index(r)+1:H.index(r)+1] = L
        H[H.index(l)+1:H.index(l)+1] = R
        cuts.extend(cells)
        arms.extend([(r, R[0]), (l, L[0]), (s, R[-1]), (v, L[-1])])
    c = len(H)-7
    miss = set() if drop < 0 else {arms.pop(drop)[0]}
    assert len(cuts) == c-q-sum(w.count('B') for w in word)
    assert 12-c-i-len(J) >= 0
    actual = size[12-c-i-len(J)]
    hi = {v: set() for v in H}
    for x, y in D+sorted(M)+arms+cuts:
        hi[x].add(y)
        hi[y].add(x)
    N = {v: H[(j+1) % len(H)] for j, v in enumerate(H)}
    P = {x: y for y, x in N.items()}
    order, flank = {}, {}
    for j, v in enumerate(H):
        order[v] = seq = H[j+1:]+H[:j]
        h = [x for x in seq if x in hi[v]]
        assert h == seq[seq.index(h[0]):seq.index(h[-1])+1]
        assert N[v] not in hi[v] and P[v] not in hi[v]
        flank[v] = {P[h[0]], N[h[-1]]}
    HH = {pair(x, y) for x in H for y in flank[x] if x in flank[y]}

    # Potential E sites. Each junction label is directed in active order.
    support = {z: set(z) for z in J} | {z: {z[0]} for z in singles}
    for z, centers in support.items():
        hi[z] = centers
        for v in centers:
            hi[v].add(z)
    tests = {v: [] for v in hi}
    for v in A:
        block = [x for x in order[v] if x in hi[v]]
        a = min(block.index(x) for x in mate[v])
        b = max(block.index(x) for x in mate[v])
        assert a <= 1 and len(block)-b <= 2
        assert set(block[a:b+1]) == mate[v]
        # Each extension lies farther from the indicated polygon neighbor
        # than any E entry: D for active, 1 for cut.
        for t, h in [(z, P[v]) for z in block[:a]] + [(z, N[v]) for z in block[b+1:]]:
            if t in A:
                assert h in mate[t]
            else:
                assert h not in A and h in hi[t]
        positions = [z for z in (P[v]+v, v+'-', v+'+', v+N[v]) if z in support]
        seq = block[:a]+positions+block[b+1:]
        assert set(seq) == hi[v]-mate[v]
        for j, z in enumerate(seq):
            tests[z].append((v, set(seq[:j]), set(seq[j+1:])))

    present = {v: allmask for v in hi}
    present.update(act)

    def any_of(S):
        mask = 0
        for v in S:
            mask |= present[v]
        return mask

    admissible = {}

    def edge(x, y):
        yes = present[x] & present[y] & actual
        for z, t in ((x, y), (y, x)):
            for v, left, right in tests[z]:
                L = allmask if t == N[v] else any_of(left-hi[t])
                R = allmask if t == P[v] else any_of(right-hi[t])
                yes &= ~(L & R)
        if yes:
            e = pair(x, y)
            assert e not in admissible
            admissible[e] = yes

    for x, y in HH:
        edge(x, y)
    ctrl = {'13': {'2'}, '35': {'4'}, '24': {'3'},
            '56': {'4', '7'}, '47': {'5', '6'}}
    gaps = {v+N[v] for v in A if N[v] in A}
    assert gaps == ({'13', '35', '24'} | ({'56', '47'} if q == 1 else set()))
    assert q == 2 or M & {'46', '57'}
    for z, centers in support.items():
        for h in (P[z[0]], N[z[-1] if z in J else z[0]]):
            if z in J and not (ctrl[z] & hi[h] or centers & mate.get(h, set())):
                continue
            edge(z, h)

    def allows(z, t):
        if z in J:
            return bool(ctrl[z] & support[t])
        if z[0] in miss:
            return True
        return any(z[0] in g and support[t] & ctrl[g] for g in gaps-J)

    for x, y in combinations(support, 2):
        if allows(x, y) and allows(y, x):
            edge(x, y)

    # The score histogram carries disjoint bit sets for the exact admitted codes.
    score = {2*i: actual}

    def add(mask):
        nonlocal score
        new = Counter()
        for j, f in score.items():
            if mask & f:
                new[j+1] |= mask & f
            if f & ~mask:
                new[j] |= f & ~mask
        score = new

    if i:
        assert i == 1 and q == 1 and not miss and len(J) == 2 and len(M) == 4
        for v in A:
            add(actual & ~any_of(hi[v]-set(A)))
    for mask in admissible.values():
        add(mask)
    assert sum(m.bit_count() for m in score.values()) == actual.bit_count()
    assert sum(score.values()) == actual
    stats[q, 'shapes'] += 1
    stats[q, 'codes'] += actual.bit_count()
    for k, mask in score.items():
        if k < 20:
            continue
        while mask:
            bit = mask & -mask
            mask ^= bit
            code = ''.join(map(str, codes[bit.bit_length()-1]))
            assert k == 20 and word == ('',) and not miss and i == 0
            assert J == {'56', '47'} and {'46', '57'} <= M
            # Reading B,P,K,F,Q,O = 5,6,2,4,7,3.
            # y0 is a cut end with exactly the two displayed active contacts.
            assert hi['y0'] & set(A) == {'6', '2'}
            assert hi['56'] == {'5', '6'} and hi['47'] == {'4', '7'}
            bad.append((word, sorted(M), drop, sorted(J), i, code, k))


stats, bad = Counter(), []
for data in words():
    screen(*data)
print('No seam: cut/mark rows and single codes by q')
for q in (1, 2):
    print(q, stats[q, 'shapes'], stats[q, 'codes'])
assert len(bad) == 2
for row in sorted(bad):
    print('raw terminal', row)
print('1838 reading 562473: supports 56,47,62; marks 57,46. Survive: 0')
