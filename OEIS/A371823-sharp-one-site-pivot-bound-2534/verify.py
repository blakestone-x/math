"""Finite diagnostics for the single-site pivot theorem. Python 3.10+, no packages."""
from collections import Counter, defaultdict
from functools import lru_cache
from itertools import permutations, product


def std(word):
    ranks = {w: i for i, w in enumerate(sorted(word))}
    return tuple(ranks[w] for w in word)


def inverse(p):
    q = [0] * len(p)
    for x, y in enumerate(p):
        q[y] = x
    return tuple(q)


def comp(p):
    return tuple(len(p) - 1 - y for y in p)


def inflate(skeleton, *blocks):
    assert len(blocks) == len(skeleton)
    out = []
    for i, (w, a) in enumerate(zip(skeleton, blocks)):
        offset = sum(len(b) for j, b in enumerate(blocks) if skeleton[j] < w)
        out.extend(offset + x for x in a)
    return tuple(out)


def marker(h):
    return tuple(range(1, 2*h+6, 2)) + tuple(range(0, 2*h+6, 2))


def add(p, x, y):
    q = tuple(v + (v >= y) for v in p)
    return q[:x] + (y,) + q[x:]


def simple(p):
    for i, w in enumerate(p):
        lo = hi = w
        for j in range(i+1, len(p)):
            lo, hi = min(lo, p[j]), max(hi, p[j])
            if hi-lo == j-i and j-i+1 < len(p):
                return False
    return True


def pattern(h):
    if not h:
        beta = inflate(marker(0), *((1, 0),)*6)
        return inflate((0, 1), beta, beta)
    a = comp(pattern(h-1))
    return inflate((0, 2, 1), a, marker(h), a)


def host(h):
    if not h:
        beta = inflate(marker(0), *((1, 0),)*6)
        return inflate((1, 3, 0, 2), *(beta,)*4)
    a = comp(pattern(h-1))
    return inflate((0, 3, 1, 4, 2), a, marker(h), comp(host(h-1)), marker(h), a)


def interval_ends(p):
    # All proper or improper intervals; no symbolic host tree is supplied.
    ans = [[] for _ in p]
    for i, w in enumerate(p):
        lo = hi = w
        for j in range(i, len(p)):
            lo, hi = min(lo, p[j]), max(hi, p[j])
            if hi-lo == j-i:
                ans[i].append(j+1)
    return ans


def occurrences(p, target):
    """Independently enumerate masks using any greedy proper-interval partition."""
    ends = interval_ends(p)
    allowed = interval_ends(target)

    @lru_cache(None)
    def rec(u, v, start, stop):
        if v-u < stop-start:
            return ()
        if stop == start:
            return (0,)
        if v-u == stop-start:
            return (((1 << v) - (1 << u)),) if std(p[u:v]) == std(target[start:stop]) else ()
        # A proper host chunk contributes an interval of the selected pattern.
        kids = []
        j = u
        while j < v:
            e = max(t for t in ends[j] if t <= v and (j != u or t < v))
            kids.append((j, e))
            j = e
        out = []
        def walk(j, left, used, partial):
            if left == stop:
                out.extend(partial)
                return
            if j == len(kids):
                return
            a, b = kids[j]
            if v-b >= stop-left:
                walk(j+1, left, used, partial)
            if any((p[a] < r) != (target[left] < s) for r, s in used):
                return
            for e in allowed[left]:
                if e > min(stop, left+b-a):
                    break
                if v-b < stop-e:
                    continue
                placements = rec(a, b, left, e)
                if placements:
                    walk(j+1, e, used+[(p[a], target[left])],
                         [x | y for x in partial for y in placements])
        walk(0, start, [], [0])
        assert len(set(out)) == len(out)
        return tuple(out)
    masks = rec(0, len(p), 0, len(target))
    rec.cache_clear()
    return masks


def project(p, y):
    return std([w for i, w in enumerate(p) if y >> i & 1])


def costs(p, ys):
    costs = []
    for order in (range(len(p)), inverse(p)):
        a = mask = 0
        for x in order:
            mask |= 1 << x
            a += len({(y & mask).bit_count() for y in ys})-1
        costs.append(a)
    return tuple(costs)


def examples(h):
    p, a = host(h), pattern(h)
    n = len(a)
    assert n == 34*2**h-2*h-10 and len(p) == 2*n
    found = occurrences(p, a)
    assert len(found) == 5*2**h - 2 and all(project(p, y) == a for y in found)
    ranks = Counter((y & ((1 << n)-1)).bit_count() for y in found)
    unique = [r for r, s in ranks.items() if s == 1]
    assert len(unique) == 2**h + 2
    cp, cv = costs(p, found)
    assert cp+cv <= (192+408*h)*2**h
    print("cut", h, n, len(found), len(unique), cp, cv, flush=True)
    return p, a, found, unique


def combined(h):
    p, a, found, unique = examples(h)
    n, guard = len(a), marker(h+2)
    Q = inflate((0, 1, 2), p, guard, inverse(p))
    hostz = add(Q, n, 3*n+len(guard))
    target = inflate((0, 1, 2), a, guard, inverse(a))
    # If z occurs at rank i, preceding and higher elements must fit.
    assert all(i>n or len(target)-1-w>n for i,w in enumerate(target))
    low=(1<<n)-1
    F = tuple((y & low) | ((y & ~low) << 1) for y in occurrences(Q, target))
    assert len(F) == len(found)**2 and all(project(hostz, y) == target for y in F)
    assert all(not (y >> n & 1) for y in F)
    cp, cv = costs(hostz, F)
    k, z = private_pairs(hostz, F, n)
    assert k == len(unique)**2 and z == len(unique)**2
    assert cp + cv <= 1000*(h+1)*2**h
    rank_count = len({(y & low).bit_count() for y in found})
    assert cp == cv == sum(costs(p, found)) + rank_count - 1
    print("combined", h, len(hostz), len(F), k, cp, cv, flush=True)
    return hostz, F, n


def private_pairs(p, ys, x):
    # Count alternative realizations across every omitted site, not just x.
    occupied = Counter()
    marked = Counter()
    for y in ys:
        selected = {w for i, w in enumerate(p) if y >> i & 1}
        rank = [0]
        for w in range(len(p)):
            rank.append(rank[-1] + (w in selected))
        r = 0
        for i, w in enumerate(p):
            if w in selected:
                r += 1
            else:
                occupied[r, rank[w]] += 1
                if i == x:
                    marked[r, rank[w]] += 1
    return sum(j == 1 for j in marked.values()), sum(occupied[e] == 1 for e in marked)


def asymmetric(q, r):
    a = list(range(1, 2*q, 2))+list(range(0, 2*q, 2))
    p = tuple(a[:q]+[2*q+r]+a[q:]+[2*q+b for j in range(r) for b in (r+1+j,j)])
    # All increasing bases from the two threshold splits, plus z-containing masks.
    ys = [sum(1 << (i if i < t else q+1+i) for i in range(q))
          + sum(1 << (2*q+1+2*j+(j<u)) for j in range(r))
          for t,u in product(range(q+1),range(r+1))]
    longest = list(range(q+1))+list(range(2*q+1,len(p),2))
    ys += [sum(1 << i for i in longest if i != j) for j in longest if j != q]
    assert len(ys) == len(set(ys)) == (q+1)*(r+1)+q+r
    assert all(project(p, y) == tuple(range(q+r)) for y in ys)
    if q+r <= 8:
        assert set(ys) == set(occurrences(p, tuple(range(q+r))))
    cp, cv = costs(p, ys)
    assert (cp,cv) == (3*r+q*q+2*q-1, 3*q+r*r+2*r-1)
    count = private_pairs(p, ys, q)[1]
    assert count >= q*r
    if max(q,r) == 60:
        print("asymmetric", q, r, len(ys), count, cp, cv)


def upper():
    # Exhaustion small enough for direct enumeration independent of rec().
    for n in range(1, 7):
        t = u = 0
        for p in permutations(range(n)):
            ys = defaultdict(list)
            a = [project(p, m) for m in range(1 << n)]
            for m, b in enumerate(a):
                ys[b].append(m)
            for b, F in ys.items():
                if len(F) == 1:
                    continue
                t += 1
                assert set(occurrences(p, b)) == set(F)
                for ordering in (list(range(n)), inverse(p)):
                    prefix = 0
                    sizes = [1]
                    for j in ordering:
                        prefix |= 1 << j
                        sizes.append(len({(m & prefix).bit_count() for m in F}))
                    for g,r in enumerate(sizes):
                        assert all(r <= (j+1)*sizes[g-j] for j in range(r))
                for x in range(n):
                    count = sum(not (m >> x & 1) and len(ys[a[m | 1<<x]]) == 1 for m in F)
                    assert private_pairs(p, F, x)[1] == count
                    u += count
        print("cube", n, t, u, flush=True)


def grid(t):
    return tuple(j*t + t-1-i for i in range(t) for j in range(t))


def decode(q, t):
    r = inverse(q)
    row = [0]
    col = [0]
    for a, b in zip(q, q[1:]):
        row.append(row[-1] + (a>b))
    for a, b in zip(r, r[1:]):
        col.append(col[-1] + (a<b))
    assert row[-1] == col[-1] == t-1
    return sum(1 << (t*row[j] + col[w]) for j,w in enumerate(q))


def tiles():
    p = grid(3)
    cells = defaultdict(list)
    for y in range(1, 1<<9):
        cells[project(p,y)].append(y)
    full = 0
    for w, ys in cells.items():
        inv = inverse(w)
        if sum(u>v for u,v in zip(w,w[1:])) == sum(u<v for u,v in zip(inv,inv[1:])) == 2:
            assert ys == [decode(w,3)]
            full += 1
    print("all-grid3", len(cells), full)
    p = grid(9)
    checked = 0
    for a, b, c, d in product(range(3), repeat=4):
        # Omit one cyclic diagonal in each of nine 3 x 3 subblocks.
        y = 0
        for i,j in product(range(9), repeat=2):
            u,v = i//3,j//3
            if (j-i-a-b*u-c*v-d*u*v) % 3:
                y |= 1 << (9*i+j)
        assert y.bit_count() == 54
        for z in (0, *(1 << i for i in range(81) if y>>i & 1)):
            q = project(p, y ^ z)
            assert simple(q) and decode(q,9) == y^z
            checked += 1
    print("grid9", checked)


def lifted(p, ys, z):
    # Check the lifted list, not a fresh exhaustive search on thousands of sites.
    t = 9
    T = t*t
    hostz = inflate(p, *((0,) if i == z else grid(t) for i in range(len(p))))
    F = [sum(((1 << T)-1) << (i*T if i < z else (i-1)*T+1)
             for i in range(len(p)) if y >> i & 1) for y in ys]
    assert len({project(hostz, y) for y in F}) == 1
    k, u = private_pairs(hostz, F, z*T)
    assert k == u == 9
    cp, cv = costs(hostz, F)
    assert cp+cv <= 2000*T
    print("lifted-list", len(hostz), len(F), k, cp, cv)


upper()
for h in range(4):
    result = combined(h)
    if not h:
        lifted(*result)
tiles()
for q,r in product(range(1,5), repeat=2):
    asymmetric(q,r)
asymmetric(60,12)
asymmetric(12,60)
