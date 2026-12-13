"""Exact one-jump masks, path placements and scalar margins for 2276."""
from collections import Counter
from fractions import Fraction as Q
from itertools import combinations
from math import factorial

if not __debug__:
    raise RuntimeError('Run with assertions enabled')


def universal_margins():
    def cos_lower(z):
        return sum((-1)**j*z**(2*j)/factorial(2*j) for j in range(6))

    root2, root3 = Q('1.41421'), Q('1.732')
    assert root2**2 < 2 and root3**2 < 3
    # The pi upper bound is the classical 22/7, sharpened below by
    # pi=16 atan(1/5)-4 atan(1/239) with alternating series.
    def atan_sum(x, n):
        return sum((-1)**j*x**(2*j+1)/(2*j+1) for j in range(n))

    hi = 16*atan_sum(Q(1, 5), 7)-4*atan_sum(Q(1, 239), 2)
    assert hi < Q('3.141593')
    for q, bound, u, v, z, w in [
        (1, '1.114', '.32127', '.66080', '.45635', '.130'),
        (2, '1.089', '.28686', '.58645', '.40709', '.102'),
    ]:
        H, u, v, z, w = map(Q, [bound, u, v, z, w])
        assert cos_lower(u) > (1+1/H)/2
        assert cos_lower(v) > (3-H**2)/(2*H)
        assert cos_lower(z) > 1/H
        assert 2*root2*u+2*q*v+2*(2-q)*z > hi
        assert H**2-1 < w*(root3+w)
    H, w = Q('1.114'), Q('.130')
    assert H/(H-1) > 16/root3
    assert H**2-1 < Q('.241')
    assert H+3*w < root3 and 11*w < root3
    assert H/(H-1)*(1-H*(H-1)/4) > 9
    assert (1-w*w)/H**2 > Q('.79')
    assert 4*H*(H-1) < Q('.714')**2
    assert (1-w*w)/H > Q('.88')
    assert (Q('1.241')/2)**2 + Q('.78')**2 < 1
    assert (1/(2*Q('.78')) + Q('.241'))/2 < Q('.442')
    assert Q('.442')**2 + Q('.89')**2 < 1
    assert 1/(2*Q('.89')) < Q('.562')
    assert 4-Q('.562')**2 > (1+2*Q('.442'))**2
    print('scale, gap and projection margins: pass')


ring = '1356247'
diam = ['12', '23', '34', '45', '67']
marks = ['14', '25', '46', '57']
sites = ['13', '24', '35', '56', '47']


def edge(x, y):
    return ''.join(sorted((x, y)))


def masks():
    # Six-letter orientations from the actual active polygon.
    tests = []
    for choice in combinations(ring, 6):
        for p in (choice, choice[::-1]):
            for j in range(6):
                b, w, k, f, q, v = z = p[j:]+p[:j]
                if not {edge(b, f), edge(w, q), edge(k, v)} <= set(diam):
                    continue
                req = {edge(b, w), edge(f, q), edge(w, k)}
                ban = {edge(b, q), edge(w, f)} & set(marks)
                if req <= set(sites) and ban:
                    tests.append((req, ban))
                    print('1838', ''.join(z), sorted(req), 'forbids', sorted(ban))
    for bits in range(1 << 9):
        chosen = {z for k, z in enumerate(marks+sites) if bits >> k & 1}
        if len(chosen) < 7:
            continue
        if any(req <= chosen and ban & chosen for req, ban in tests):
            continue
        M, J = chosen & set(marks), chosen & set(sites)
        S = {int(z[0])+1 for z in J if z in sites[:3]}
        O = J & set(sites[3:])
        assert len(chosen) == 7
        assert len(S) == 3 or (M == set(marks) and 2 in S)
        yield M, S, O


def words(nx, ny):
    """All connected staircase cells, using one-coordinate steps."""
    if nx == ny == 1:
        yield [(0, 0)]
    if nx > 1:
        for w in words(nx-1, ny):
            yield w+[(nx-1, ny-1)]
    if ny > 1:
        for w in words(nx, ny-1):
            yield w+[(nx-1, ny-1)]


def partitions(k, n=10, mx=10):
    if k == 0:
        if n == 0:
            yield ()
        return
    for a in range(min(mx, n-k+1), 0, -1):
        for v in partitions(k-1, n-a, a):
            yield (a,)+v


def embeds(V, restrictions, parts):
    """Inject the indicated B sites into paths of given orders.
    A constraint is a lower bound on the index difference if in one path."""
    links = {v: [] for v in V}
    for x, y, span in restrictions:
        if x in V and y in V:
            links[x].append((y, span))
            links[y].append((x, span))
    slots = {(j, z) for j, n in enumerate(parts) for z in range(n)}
    assigned = {}

    def rec(free, todo):
        if not todo:
            return True
        options = {v: [(j, z) for j, z in free
                       if all(assigned[x][0] != j or abs(assigned[x][1]-z) >= span
                              for x, span in links[v] if x in assigned)] for v in todo}
        v = min(todo, key=lambda x: (len(options[x]), -len(links[x]), x))
        for pos in options[v]:
            assigned[v] = pos
            if rec(free-{pos}, todo-{v}):
                return True
            del assigned[v]
        return False

    return rec(slots, V)


def path_screen(S, O):
    # 1..7 are active images, 8..7+c cut sites, 15.. ordinary doubles.
    A = set(range(1, 8))
    cnt = Counter()
    for k in (1, 2, 3):
        for alpha in range(4-k):
            for excluded in combinations(sorted(A-S), alpha):
                if 4 not in S and 4 not in excluded:
                    continue
                F = A-set(excluded)
                for c in range(2, 11-len(O)-len(F)):
                    for nx in range(1, c):
                        ny = c-nx
                        for cells in words(nx, ny):
                            Q0 = [(int(x), int(y), 7) for x, y in diam]
                            Q0 += [(int(x), int(y), 6) for x, y in marks]
                            Q0 += [(8+x, 8+nx+y, 8) for x, y in cells]
                            Q0 += [(8, 7, 7), (7+nx, 1, 7), (8+nx, 6, 7), (7+c, 2, 7)]
                            Q0 += [(15+j, int(x), 7) for j, v in enumerate(sorted(O)) for x in v]
                            V = F | set(range(8, 8+c)) | set(range(15, 15+len(O)))
                            for parts in partitions(k):
                                cnt['tested'] += 1
                                if not embeds(V, Q0, parts):
                                    continue
                                cnt['admitted'] += 1
                                assert S == {2, 4} and len(O) == 1
                                assert (k, alpha, c) == (3, 0, 2)
    return cnt


universal_margins()
rows = list(masks())
assert len(rows) == 6
totals = Counter()
for M, S, O in rows:
    print('marks', sorted(M), 'S', sorted(S), 'ordinary', sorted(O))
    if len(S) == 3:
        assert M & {'14', '25'}
        continue
    got = path_screen(S, O)
    print('  placements tested/admitted', got['tested'], got['admitted'])
    totals.update(got)
assert totals == {'tested': 415, 'admitted': 6}
print('Total placement profiles tested/admitted', totals['tested'], totals['admitted'])
print('All admissions require S={2,4}, one ordinary, k=3, alpha=0, c=2.')
