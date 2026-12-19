"""Exact one-energy current projection tests. Python 3.11+, standard library.

Input T is symmetric off-diagonal terminal transmission stored on i < j.
Diagonal blocks only return particles to the same terminal and are omitted.
The relaxed cases require capacity bounds but need not be unistochastic.
The unitary cases use rational symmetric orthogonal Householder reflectors.
This regression tests finite algebra, not the atomless purification theorem.
"""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations, product
from random import Random

if not __debug__:
    raise RuntimeError("Run without -O so that all assertions execute")

SEED = 20261219
SINGLE = 2500
MULTI = 500


def currents(f, T):
    result = [F(0)]*len(f)
    for (i,j), weight in T.items():
        q = weight*(f[i]-f[j])
        result[i] += q
        result[j] -= q
    return tuple(result)


def usage(n, T):
    load = [F(0)]*n
    for (i,j), weight in T.items():
        load[i] += weight
        load[j] += weight
    return load


def project(f, T):
    """Eliminate two-edge through flows, starting at the highest occupation."""
    J = currents(f,T)
    flow = {}
    for (i,j), weight in T.items():
        if not weight or f[i] == f[j]:
            continue
        if f[i] < f[j]:
            i,j = j,i
        flow[i,j] = weight*(f[i]-f[j])

    steps = 0
    for k in sorted(range(len(f)), key=f.__getitem__, reverse=True):
        # New edges skip k, so the incident edge count drops at each step.
        while True:
            i = next((i for i,j in flow if j == k), None)
            j = next((j for i,j in flow if i == k), None)
            if i is None or j is None:
                break
            assert f[i] > f[k] > f[j]
            q = min(flow[i,k], flow[k,j])
            assert q > 0
            # Both endpoint mode usages fall. The middle usage also falls.
            direct = q/(f[i]-f[j])
            assert direct < min(q/(f[i]-f[k]), q/(f[k]-f[j]))
            for edge in ((i,k),(k,j)):
                flow[edge] -= q
                if not flow[edge]:
                    del flow[edge]
            flow[i,j] = flow.get((i,j),0)+q
            steps += 1
    projected = {(i,j): q/(f[i]-f[j]) for (i,j),q in flow.items()}
    assert all(J[i] > 0 > J[j] for i,j in projected)
    assert currents(f,projected) == J
    assert all(x <= y for x,y in zip(usage(len(f),projected), usage(len(f),T)))
    return projected, steps


def matching(matrix):
    """Perfect matching on the positive support, by augmenting paths."""
    owner = [-1]*len(matrix)

    def augment(i, seen):
        for j, mass in enumerate(matrix[i]):
            if mass and j not in seen:
                seen.add(j)
                if owner[j] == -1 or augment(owner[j],seen):
                    owner[j] = i
                    return True
        return False

    for i in range(len(matrix)):
        assert augment(i,set())
    assert sorted(owner) == list(range(len(matrix)))
    return list(enumerate(owner))  # (column,row)


def decompose(caps, T):
    """Split capacities into unit modes, then complete and peel matchings."""
    modes = [i for i,c in enumerate(caps) for _ in range(c)]
    identity = tuple(range(len(modes)))
    if not T:
        return {identity: F(1)}
    sources = {i for i,j in T}
    sinks = {j for i,j in T}
    assert sources.isdisjoint(sinks)
    left = [k for k,i in enumerate(modes) if i in sources]
    right = [k for k,i in enumerate(modes) if i in sinks]
    r,c = len(left),len(right)
    a = [[F(0)]*(r+c) for _ in range(r+c)]
    unused = [F(1)]*len(modes)
    for (i,j), weight in sorted(T.items()):
        while weight:
            u = next(u for u,k in enumerate(left) if modes[k] == i and unused[k])
            v = next(v for v,k in enumerate(right) if modes[k] == j and unused[k])
            q = min(weight,unused[left[u]],unused[right[v]])
            a[u][v] += q
            unused[left[u]] -= q
            unused[right[v]] -= q
            weight -= q

    # Square doubly stochastic completion [[X,diag(slackL)],[diag(slackR),X^T]].
    for u,k in enumerate(left):
        a[u][c+u] = unused[k]
        for v in range(c):
            a[r+v][c+u] = a[u][v]
    for v,k in enumerate(right):
        a[r+v][v] = unused[k]
    assert all(sum(row) == 1 for row in a)
    assert all(sum(col) == 1 for col in zip(*a))

    weights = Counter()
    remaining = F(1)
    while remaining:
        pairs = matching(a)
        q = min(a[u][v] for v,u in pairs)
        assert 0 < q <= remaining
        swap = list(identity)
        for v,u in pairs:
            a[u][v] -= q
            if u < r and v < c:
                i,j = left[u],right[v]
                swap[i],swap[j] = j,i
        weights[tuple(swap)] += q
        remaining -= q
    assert not any(any(row) for row in a)
    return weights


def test(f, caps, T, stats, seen):
    n = len(f)
    assert len(caps) == n and all(0 < x < 1 for x in f)
    assert all(0 <= i < j < n and x >= 0 for (i,j),x in T.items())
    assert all(x <= cap for x,cap in zip(usage(n,T),caps))
    projected,steps = project(f,T)
    weights = decompose(caps,projected)
    assert sum(weights.values()) == 1
    modes = [i for i,c in enumerate(caps) for _ in range(c)]
    reconstructed = Counter()
    J = [F(0)]*n
    for swap,x in weights.items():
        assert x > 0
        assert sorted(swap) == list(range(len(modes)))
        for k,l in enumerate(swap):
            assert swap[l] == k  # each pattern is reciprocal
            i,j = modes[k],modes[l]
            if k != l:
                assert f[i] != f[j]
                if f[i] > f[j]:
                    reconstructed[i,j] += x
                J[i] += x*(f[i]-f[j])
        if caps == (1,1,1,1):
            seen.add(swap)
    assert reconstructed == projected
    assert tuple(J) == currents(f,T)
    stats['cases'] += 1
    stats['ties'] += int(len(set(f)) != n)
    stats['shortcuts'] += steps
    stats['terms'] += len(weights)
    stats['zero'] += int(not projected)
    return projected,weights


def reflector(caps, vector):
    """Symmetric orthogonal S=I-2vv^T/(v^Tv), aggregated by terminal."""
    modes = [i for i,c in enumerate(caps) for _ in range(c)]
    assert len(vector) == len(modes)
    d = sum(x*x for x in vector)
    assert d > 0
    # Check (d S)^2 = d^2 I and square amplitudes before aggregating.
    matrix = [[d*(i==j)-2*x*y for j,y in enumerate(vector)]
              for i,x in enumerate(vector)]
    T = Counter()
    for i,row in enumerate(matrix):
        assert sum(x*x for x in row) == d*d
        for j in range(i):
            assert row[j] == matrix[j][i]
            assert sum(x*y for x,y in zip(row,matrix[j])) == 0
            if row[j] and modes[j] != modes[i]:
                T[modes[j],modes[i]] += F(row[j]**2,d*d)
    return T


def relaxed(caps,rng):
    pairs = list(combinations(range(len(caps)),2))
    rng.shuffle(pairs)
    # Include dense interiors and greedy boundary samples of the capacity polytope.
    if rng.randrange(2):
        T = {ij: F(rng.randrange(20),19) for ij in pairs}
        scale = max([F(1)]+[u/c for u,c in zip(usage(len(caps),T),caps)])
        return {ij:x/scale for ij,x in T.items()}
    d = rng.randrange(1,21)
    free = [c*d for c in caps]
    T = {}
    for i,j in pairs:
        z = rng.randrange(min(free[i],free[j])+1)
        free[i] -= z
        free[j] -= z
        T[i,j] = F(z,d)
    return T


def main():
    rng = Random(SEED)
    stats = Counter()
    seen = set()
    four = (1,1,1,1)
    # The first three modes form the Householder triangle, fourth reflects.
    tri = reflector(four,(1,1,1,0))
    assert sum(tri.values()) == F(4,3) > 1
    f = (F(3,4), F(1,2), F(1,4), F(1,8))
    T,mixture = test(f,four,tri,stats,seen)
    assert T == {(0,2): F(2,3)}
    assert mixture == {(2,1,0,3): F(2,3), (0,1,2,3): F(1,3)}
    print("PASS Householder triangle: edge sum 4/3, swap 0-2 at 2/3, identity at 1/3")

    # All weak occupancies on a three-value grid, including complete equality.
    chain = {(0,1): F(1,2), (1,2): F(1,2), (2,3): F(1,2)}
    odd = {(0,1): F(1,2), (1,2): F(1,2), (0,2): F(1,2)}
    for grid in product((F(1,5),F(1,2),F(4,5)),repeat=4):
        for candidate in (chain,odd,tri):
            test(grid,four,candidate,stats,seen)

    # Random tests alternate exactly orthogonal and relaxed inputs.
    for size,count in [('single',SINGLE),('multi',MULTI)]:
        for trial in range(count):
            if size == 'single':
                caps = four
            else:
                n = rng.randrange(3,8)
                caps = (rng.randrange(2,4),)+tuple(rng.randrange(1,4) for _ in range(n-1))
            scale = rng.choice((4,7,16,101))
            f = tuple(F(rng.randrange(1,scale),scale) for _ in caps)
            if trial%2 == 0:
                vector = [rng.randrange(-7,8) for _ in range(sum(caps))]
                if not any(vector):
                    vector[0] = 1
                candidate = reflector(caps,vector)
            else:
                candidate = relaxed(caps,rng)
            test(f,caps,candidate,stats,seen)

    # An independent enumeration of the ten single-mode involutions.
    from itertools import permutations
    assert seen == {p for p in permutations(range(4)) if all(p[p[i]] == i for i in range(4))}
    assert len(seen) == 10
    assert stats['cases'] == 1+3*3**4+SINGLE+MULTI
    print(f"PASS seed {SEED}, 244 fixed/grid, {SINGLE} random four single-mode, "
          f"{MULTI} random multimode")
    print(f"PASS {stats['cases']} cases, {stats['ties']} with ties, "
          f"{stats['zero']} with zero current, {stats['shortcuts']} shortcuts")
    print(f"PASS {stats['terms']} weighted terms, all ten four-mode patterns seen")


if __name__ == '__main__':
    main()
