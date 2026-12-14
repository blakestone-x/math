"""Finite diagnostics only, Python 3.10+, no dependencies."""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import permutations
from math import factorial


def prefix(bits, m):
    return tuple((bits & ((1 << j) - 1)).bit_count() for j in range(m + 1))


def regular(path, t):
    return all((2*(path[j] - path[i]) - (j-i))**2 <= 4*t*(j-i)
               for j in range(1, len(path)) for i in range(j))


def local(paths, t):
    m = len(paths[0])-1
    costs, intervals = [], {}
    for g, col in enumerate(zip(*paths)):
        r = len(set(col))
        costs.append(r-1)
        if r > 1:
            d = max(col)-min(col)
            J = {j for j in range(m+1) if 4*t*abs(j-g) < d*d}
            assert len(J) == 2*((d*d+4*t-1)//(4*t))-1
            assert not ({0, m} & J) and r*r <= 16*t*len(J)
            intervals[g] = J
    for J in intervals.values():
        assert all(costs[j] > 0 for j in J)
    p = sum(costs)
    assert p > 0 and max((a+1)**2 for a in costs) <= 16*t*p
    return costs, intervals, p


def peeling(Z, J, W, K):
    def load(z, o, family):
        return sum(W[u, o] for u in family if J[z, o] & J[u, o])

    # Directly search every nonempty subfamily for the first alternative.
    heavy = False
    for bits in range(1, 1 << len(Z)):
        T = [z for i, z in enumerate(Z) if bits >> i & 1]
        if all(load(z, o, T) > K for z in T for o in range(2)):
            heavy = True
            break
    remaining = list(Z)
    assigned = {}
    while remaining:
        move = next(((z, o) for z in remaining for o in range(2)
                     if load(z, o, remaining) <= K), None)
        if move is None:
            break
        z, o = move
        remaining.remove(z)
        assigned[z] = o
    assert bool(remaining) == heavy
    for o in range(2):
        gaps = Counter()
        for z in assigned:
            if assigned[z] == o:
                for j in J[z, o]:
                    gaps[j] += W[z, o]
        assert max(gaps.values(), default=0) <= K
    return heavy


def cube(m):
    # Masks initially indexed by position, labels are 0 through m-1.
    U = 1 << m
    P = [prefix(y, m) for y in range(U)]
    ok = [regular(p, 1) for p in P]
    assert all(regular(p, 2) for p in P)  # m <= 7
    totals = Counter()
    for perm in permutations(range(m)):
        typ, val = [], []
        fibers = defaultdict(list)
        for y in range(U):
            w = [perm[z] for z in range(m) if y >> z & 1]
            b = sum(1 << v for v in w)
            val.append(b)
            a = tuple(P[b][v] for v in w)
            typ.append(a)
            fibers[a].append(y)
        totals['hosts'] += 1
        totals['types'] += len(fibers)
        bad = {y for y in range(U) if not ok[y] or not ok[val[y]]}
        badtypes = {typ[y] for y in bad}
        assert len(badtypes) <= len(bad)
        totals['mixed'] += sum(any(y not in bad for y in fibers[a]) for a in badtypes)
        ex = count = good = Wp = Wv = peak = 0
        for a, masks in fibers.items():
            if len(masks) < 2:
                continue
            totals['repeated'] += 1
            t = 2 if a in badtypes else 1
            A, X, p = local([P[y] for y in masks], t)
            B, Y, v = local([P[val[y]] for y in masks], t)
            Wp += p
            Wv += v
            N = Counter()
            slots = defaultdict(list)
            for y in masks:
                for i, j in enumerate(perm):
                    if not (y >> i & 1):
                        unique = len(fibers[typ[y | 1 << i]]) == 1
                        slots[P[y][i+1], P[val[y]][j+1]].append(unique)
                        if unique:
                            N[i] += 1
            for flags in slots.values():
                assert all(flag == (len(flags) == 1) for flag in flags)
            full = sum(N.values())
            largest = max(N.values(), default=0)
            peak += largest
            if a in badtypes:
                ex += full
            else:
                good += largest
            count += full
            assert full <= len(slots) <= (m+1)**2
            assert largest**2 <= (16*t)**2*p*v
            if not N:
                continue
            J, W, Z = {}, {}, []
            small = 0
            for z, n in N.items():
                k, h = z+1, perm[z]+1
                r, s = 1+A[k], 1+B[h]
                assert n <= r*s
                if min(r, s) == 1:
                    if r == s == 1:
                        assert A[k-1] > 0
                    small += n
                    continue
                Z.append(z)
                J[z, 0], J[z, 1] = X[k], Y[h]
                W[z, 0], W[z, 1] = F(n, r*r), F(n, s*s)
            assert small <= 3*p+2*v
            if Z:
                totals['double'] += len(Z)
                loads = [max(sum(j in J[z, o] for z in Z) for j in range(m+1))
                         for o in range(2)]
                assert (full-small)**2 <= (16*t)**2*loads[0]*loads[1]*p*v
                for K in (F(1, 8), F(1, 2), F(2)):
                    heavy = peeling(Z, J, W, K)
                    totals['cores'] += heavy
                    if not heavy:
                        assert full-small <= 16*t*K*(p+v)
        assert ex <= len(bad)*(m+1)**2
        assert good**2 <= 16**2*Wp*Wv
        assert peak <= good + ex
        totals['pivots'] += count
        totals['peaks'] += peak
    assert totals['hosts'] == factorial(m)
    return [m] + [totals[k] for k in
                  ('hosts', 'types', 'repeated', 'mixed', 'pivots',
                   'peaks', 'double', 'cores')]


def endgap():
    # Two half-block masks of the identity: same type, only these paths used.
    for k in (4, 16, 64, 128):
        m = 2*k
        paths = [prefix(((1 << k)-1) << j, m) for j in (0, k)]
        t = k//4
        assert all(regular(p, t) and not regular(p, t-1) for p in paths)
        _, J, p = local(paths, t)
        assert J[k] == set(range(1, m)) and p == m-1
        print('radius', k, 'interior gaps', len(J[k]))


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Run without -O')
    print('m hosts types repeated mixed pivots peaks double cores')
    for m in range(2, 8):
        print(*cube(m))
    endgap()
