"""Exact checks for Clipping tournament scores at paired prefixes.
Python 3.10+, standard library, assertions enabled. No numerical libraries.
"""
from collections import defaultdict, deque
from fractions import Fraction as Q
from itertools import combinations, combinations_with_replacement, product
from math import comb, floor, isqrt

BETA, RHO = Q(7, 17), Q(100, 47)
assert __debug__ and 4 / RHO == Q(47, 25)


def gap(a, c, z):
    return (a * (c - 1) / 2 - c * z**2 + Q(2, 3) * a * z**3
            - Q(2, 5) * z**5 - BETA * a * (a - RHO))


def certificate():
    """Polynomial identities by evaluation, followed by rational shifts."""
    a = Q(7, 5)
    assert Q(7, 6)**2 < a and Q(2, 5)**2 * a < (BETA + Q(1, 2))**2
    assert Q(4, 15) * a * Q(7, 6) - a / 2 > BETA * (a - RHO)
    for u in map(Q, range(3)):
        assert gap(3+u, 2+u, Q(1)) == 3*u*u/34 + 173*u/2397 + Q(179, 7990)
    assert Q('.60')**2 <= Q(2, 5) and Q('.75')**2 >= Q(1, 2)
    assert Q('.71')**2 >= Q(1, 2) and Q('.618')**2 + Q('.618') < 1
    # Polynomial coefficients are listed from constant to leading.
    for row, (p, l, r) in enumerate([
        ([-855,11985,-10725,3995,-9870,6392], '.60', '.75'),
        ([-9870,11985,28755,-23970,-38625,15980,28755,-3995,-9870,6392],
         '.618', '.71'),
        ([-855,1260,3375,-3760,-5875,6392], '.61', '1')
    ]):
        l, r = Q(l), Q(r)
        n = len(p) - 1
        for z in map(Q, range(1, n+2)):
            c = (z, 1/z-z, z*z+z)[row]
            a = 1 + (c*c if row != 2 else c)
            expected = 23970 * gap(a, c, z) * (z**4 if row == 1 else 1)
            assert sum(b*z**i for i, b in enumerate(p)) == expected
        transformed = [Q(0)]*(n+1)
        for j, b in enumerate(p):
            for k in range(j+1):
                for h in range(n-j+1):
                    transformed[k+h] += (b * comb(j,k) * l**(j-k)
                                         * r**k * comb(n-j,h))
        assert min(transformed) > 0
        print(f'row {row+1} coefficient floors', *map(floor, transformed))
    print('integral certificate OK')


def budgets(n, cap):
    if n == 0:
        yield ()
    else:
        for x in range(cap+1):
            for tail in budgets(n-1, cap-x):
                yield (x,) + tail


def incidence():
    """Check every 0-1 matrix through 4x4, including empty sides.
    For the clipping inequality only the sorted left degrees, the right
    clipped sum, and the left outgoing list are needed. Reuse these tests.
    """
    signatures = set()
    all_matrices = valid = subsets = cases = 0
    for m, n in product(range(5), repeat=2):
        for rows in product(range(1 << n), repeat=m):
            all_matrices += 1
            if any((x & y).bit_count() > 1 for x,y in combinations(rows,2)):
                continue
            valid += 1
            for mask in range(1 << n):
                k = mask.bit_count()
                r = [(x & mask).bit_count() for x in rows]
                assert sum(j*(j-1) for j in r) <= k*(k-1)
                subsets += 1
            left = tuple(sorted(x.bit_count() for x in rows))
            right = [sum((x >> j) & 1 for x in rows) for j in range(n)]
            for t in [1, 2, 3]:
                signatures.add((t, left, sum(min(i,t) for i in right)))
    # After multiplication by t, replacing the final sqrt(Y) error by
    # min(1,sqrt(Y)) gives the stronger test sum (i-1)*min(1,sqrt(Y)).
    scale = 10**12
    for t, left, rhs in sorted(signatures):
        ul = []
        for o in range(t**3+1):
            rad = min(o,t)*scale**2
            lo = isqrt(rad//t)
            ul.append((lo, lo + int(lo*lo*t < rad)))
        for out in budgets(len(left), t**3):
            cases += 1
            lhs = sum((i-1)*ul[o][int(i>1)] for i,o in zip(left,out))
            assert lhs <= rhs*scale
    print('binary matrices', all_matrices, 'quadrilateral-free', valid,
          'subsets', subsets)
    print('clipped incidence tests after degree reuse', cases)


# Fixed-point enclosures for Phi and for the symmetric minorant.
SCALE = 10**16


def root_pair(rad):
    raw = SCALE*SCALE*rad
    lo = isqrt(floor(raw))
    return lo, lo + int(lo*lo != raw)


def scores(m, t, i):
    """Bounds in units 1/(2*SCALE), with an extra factor t."""
    j = m-1-i
    i,j = min(i,j),max(i,j)
    x,y = i/t,j/t
    a = x+y
    sx, sy = root_pair(x), root_pair(y)
    phi = tuple(j*min(SCALE,u)+i*min(SCALE,v)
                - (min(t,i)+min(t,j))*SCALE for u,v in zip(sx,sy))
    if a <= Q(7, 5):
        h = tuple(j*u+i*v-(m-1)*SCALE for u,v in zip(sx,sy))
    else:
        c = (root_pair(a-1) if a <= 2 else (SCALE*(a-1),)*2)
        if x >= min(a-1, 1):
            h = tuple(t*(w-SCALE) for w in c)
        else:
            h = tuple(min(t*w,j*u)-t*SCALE for w,u in zip(c,sx))
    assert h[0] <= phi[1]
    return h, phi


def tournaments():
    """Every sorted score list through order 12 that passes Landau's tests."""
    lists = checks = 0
    for m in range(2,13):
        scales = [Q(1),Q(3,2),Q(2),Q(3),Q(5),Q(7),Q(10)]
        tab = [[scores(m,t,i) for i in range(m)] for t in scales]
        for row in tab:
            h = [entry[0] for entry in row]
            assert all(2*h[i][1] >= h[i-1][0]+h[i+1][0]
                       for i in range(1,m-1))
        for seq in combinations_with_replacement(range(m), m):
            if sum(seq) != comb(m,2):
                continue
            if any(sum(seq[:k]) < comb(k,2) for k in range(2,m)):
                continue
            lists += 1
            for row in tab:
                # Any overlap must be resolved: cancel exactly equal terms.
                lower = sum(row[j][1][0] for j in seq)
                upper = sum(entry[0][1] for entry in row)
                if lower < upper:
                    from collections import Counter
                    a = Counter(row[j][1] for j in seq)
                    b = Counter(entry[0] for entry in row)
                    assert sum(k[0]*v for k,v in (a-b).items()) >= sum(
                        k[1]*v for k,v in (b-a).items())
                checks += 1
    # Phi(1,1)=0 < Phi(3/4,5/4)=(5 sqrt(3)/8-1)/2.
    assert 25*3 > 8**2
    print('tournament score lists', lists, 'comparisons', checks)


def realization(state):
    """Four five-edge branches, then add a fresh path at selected pairs."""
    adj = defaultdict(set)
    def path(start, end):
        p = (start, *range(len(adj),len(adj)+4), end)
        for x,y in zip(p,p[1:]):
            adj[x].add(y)
            adj[y].add(x)
        return p
    adj[0],adj[1] = set(),set()
    base = [path(0,1) for _ in range(4)]
    for s,(i,j) in zip(state,combinations(range(4),2)):
        if s:
            if s == 2:
                i,j = j,i
            path(base[i][2],base[j][3])
    return adj, base


def path_checks(state):
    adj,base = realization(state)
    # Bipartite, no cycle of length below ten, by BFS from every vertex.
    for start in adj:
        q,dist = deque([start]),{start:0}
        while q:
            u = q.popleft()
            for v in adj[u]:
                if v not in dist:
                    dist[v] = dist[u]+1
                    q.append(v)
                else:
                    assert dist[v] != dist[u]
        for v in dist:
            if 1 <= dist[v] <= 4:
                assert sum(dist[z]<dist[v] for z in adj[v]) == 1
    paths = [(x,) for x in adj]
    for _ in range(4):
        paths = [p+(y,) for p in paths for y in adj[p[-1]] if y not in p]
    p4 = len(paths)
    pairs = defaultdict(list)
    for p in paths:
        for y in adj[p[-1]]:
            if y not in p:
                pairs[p[0],y].append(p+(y,))
    heavy = {k:v for k,v in pairs.items() if len(v)>=3}
    # Enumerate all ten-cycles from their halves. For each four-edge arc
    # store the initial and final edges of every complementary path.
    ends = defaultdict(set)
    cycles = set()
    for (x,y),ps in pairs.items():
        if x<y:
            for p,q in combinations(ps,2):
                cycle = p + q[1:-1][::-1]
                assert len(set(cycle)) == 10
                for r in [cycle,cycle[::-1]]:
                    for k in range(10):
                        w = r[k:] + r[:k]
                        ends[w[:5]].add((w[-1],w[5]))
                        if w[0] == min(w) and w[1]<w[-1]:
                            cycles.add(w)
    for options in ends.values():
        assert all(i == j or k == l for (i,k),(j,l) in combinations(options,2))
    ct = [0,0,0]
    for w in cycles:
        mask = [(w[j],w[j+5]) in heavy for j in range(5)]
        assert not any(mask[i] and mask[i-1] for i in range(5))
        ct[sum(mask)] += 1
    s = sum(map(len,heavy.values()))
    loss2 = sum(len(ps)-1 for ps in pairs.values())
    assert 3*p4-2*loss2 >= 4*(10*ct[0]+5*ct[1]+s)
    assert loss2 <= 10*ct[0]+8*ct[1]+6*ct[2]+s
    # Build the graphs D(c) directly from the paths.
    directed = {}
    neighborhoods = defaultdict(set)
    for ps in heavy.values():
        for x,a,b,c,p,y in ps:
            assert (c,y,a) not in directed and (c,a,y) not in directed
            directed[c,y,a] = x
            neighborhoods[c,a,x].add(y)
    assert len(directed) == s
    assert all(directed[b,x,p] == y for ps in heavy.values()
               for x,a,b,c,p,y in ps)
    inc,out = defaultdict(set),defaultdict(set)
    irows = defaultdict(set)
    ocounts = defaultdict(int)
    missing = penalty = 0
    for (c,v),ps in heavy.items():
        for p,q in combinations(ps,2):
            fwd,rev = (p[2],q[3]) in heavy,(q[2],p[3]) in heavy
            assert not (fwd and rev)
            if not (fwd or rev):
                missing += 1
                penalty += len(ps)-2
                continue
            if rev:
                p,q = q,p
            assert directed[c,p[2],q[2]] == q[3]
            inc[q].add(p)
            out[p].add(q)
            ocounts[p[:4]] += 1
            b = q[:4][::-1]+p[1:3]
            assert b in heavy[b[0],b[-1]]
            assert b not in irows[q]
            irows[q].add(b)
    assert sum(map(len,inc.values())) == 4*ct[2]
    assert missing == 2*ct[1]
    assert all(ocounts[pref] <= len(adj[pref[0]]) for pref in ocounts)
    assert set(irows) == set(inc)
    assert all(len(irows[q]) == len(inc[q]) for q in irows)
    assert all(q in irows[b] for q in list(irows) for b in irows[q])
    assert all(len(irows[p]&irows[q]) <= 1 for p,q in combinations(irows,2))
    assert all({p[::-1] for p in inc[q]} == out[q[::-1]] for q in inc)
    for val,(i,j) in zip(state,combinations(range(4),2)):
        assert (base[j] in out[base[i]]) == (val == 1)
        assert (base[i] in out[base[j]]) == (val == 2)
    left = sum((c,y,a) in directed for (c,_,_),ns in neighborhoods.items()
               for y in ns for a in ns)
    right = sum(comb(len(x),2) for x in inc.values()) - penalty
    embedded = sum(len(out[v]&ns) for ns in inc.values() for v in ns)
    assert left >= embedded >= right
    return len(cycles), left, embedded


def actual_graphs():
    total = ten = triangles = positive = 0
    for state in product(range(3), repeat=6):
        n, lhs, rhs = path_checks(state)
        total += 1
        ten += n
        triangles += lhs
        positive += int(rhs>0)
    assert positive and triangles
    print('graphs',total,'ten-cycles',ten,'colored triangles',triangles,
          'positive transitive counts',positive)


if __name__ == '__main__':
    certificate()
    incidence()
    tournaments()
    actual_graphs()
