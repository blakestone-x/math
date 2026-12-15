"""Exact finite checks of the triangular-box and weighted-tree arguments.

Run with Python 3.10+ and no dependencies. The checks illustrate the
lemmas on finite inputs. The proofs in the text handle arbitrary sizes.
"""
from itertools import product
from random import Random


def require(ok, msg):
    if not ok:
        raise ArithmeticError(msg)


def rank(rows):
    pivots = {}
    for row in rows:
        while row:
            p = row.bit_length()
            if p not in pivots:
                pivots[p] = row
                break
            row ^= pivots[p]
    return len(pivots)


def triangle(a, b, width):
    return {(a+i, b+j) for i in range(width+1) for j in range(width-i+1)}


def box(u, v):
    return {p+q for p, q in product(u, v)}


def triangle_tests():
    # A common translation makes all exponents nonnegative. This
    # multiplies the two images by the same invertible rational function.
    def power(i, j):
        # Terms of X^i (1+X)^j modulo 2, using submasks of j.
        return [i+k for k in range(j+1) if not k & ~j]

    def evaluate(p):
        return sum(1 << (i+32*j) for i, j in product(power(*p[:2]), power(*p[2:])))

    def check(d, e):
        shift = [min(p[i] for p in d | e) for i in range(4)]
        values = {p: evaluate(tuple(p[i]-shift[i] for i in range(4))) for p in d | e}

        def image(dim):
            return rank(values[p] for p in dim)

        index = {p: 1 << j for j, p in enumerate(d)}
        generators = []
        for p in d:
            for a in (0, 2):
                r = tuple(x+(j == a) for j, x in enumerate(p))
                s = tuple(x+(j == a+1) for j, x in enumerate(p))
                if r in d and s in d:
                    require(values[p] ^ values[r] ^ values[s] == 0, 'syndrome')
                    generators.append(index[p] ^ index[r] ^ index[s])
        require(rank(generators) == len(d)-image(d), 'internal kernel')
        require(image(d)+image(e)-image(d | e) == image(d & e), 'intersection')

    singleton = triangle(0, 0, 0)
    tested = 0
    for r, s, a, b in product(range(5), range(5), range(-5, 6), range(-5, 6)):
        check(box(triangle(0, 0, r), singleton), box(triangle(a, b, s), singleton))
        tested += 1
    rng = Random(171)
    for _ in range(250):
        d = box(*(triangle(0, 0, rng.randrange(5)) for _ in range(2)))
        e = box(*(triangle(rng.randint(-3, 3), rng.randint(-3, 3), rng.randrange(5))
                  for _ in range(2)))
        check(d, e)
    print(f'Kernel and intersection tests passed on {tested} planar and 250 product pairs.')


def tree_tests():
    # These trees already have at least n/4 leaves. Check that grouping
    # respects ownership, connectivity through bridges and all constants.
    rng = Random(271)
    total = groups = 0
    for n in (4, 169, 252, 509, 1500, 5000):
        for kind, s, pattern in product(range(3), (1, 3), range(3)):
            # Star, binary tree, and a root with long comb-shaped branches.
            parent = [-1] + [0 if kind == 0 else (i-1)//2 if kind == 1
                             else (i-1 if i % 3 != 1 else max(0, i-3))
                             for i in range(1, n)]
            child = [[] for _ in parent]
            for i in range(1, n):
                child[parent[i]].append(i)
            core = {i for i in range(n) if child[i]}
            require(4*(n-len(core)) >= n, 'leaf fraction')
            wt = [rng.randint(s, 2*s) if pattern == 0 else
                  (2*s if (i in core) == (pattern == 1) else s) for i in range(n)]
            require(7*sum(wt[i] for i in core) <= 6*sum(wt), 'core fraction')
            leftovers, batches = {}, []
            for i in reversed(range(n)):
                if i not in core:
                    continue
                members, u = [], 0
                for j in child[i]:
                    if j in leftovers:
                        chunk, cost = leftovers[j]
                        members += chunk
                        u += cost
                        if u >= 252*s:
                            batches.append((members, u, i))
                            members, u = [], 0
                members.append(i)
                u += wt[i]
                if u >= 252*s:
                    batches.append((members, u, None))
                else:
                    leftovers[i] = (members, u)
            groups += len(batches)
            if 0 in leftovers:
                members, u = leftovers[0]
                batches.append((members, u, None))
            cost, claimed = 0, []
            for members, u, bridge in batches:
                claimed += members
                connected = set(members) | ({bridge} if bridge is not None else set())
                require(sum(parent[i] not in connected for i in connected) == 1, 'bridge')
                require(u == sum(wt[i] for i in members) and u < 504*s, 'group')
                new = max(256*s, u+6*s+(wt[bridge] if bridge is not None else 0))
                require(new <= 512*s, 'new size')
                require(252*new <= 260*u if u >= 252*s else new <= 260*s, 'charge')
                cost += new
            require(sorted(claimed) == sorted(core), 'ownership')
            require(7*252*(cost-260*s) <= 6*260*sum(wt), 'contraction')
            total += 1
    print(f'Weighted grouping passed on {total} trees with {groups} completed groups.')


if __name__ == '__main__':
    triangle_tests()
    tree_tests()
