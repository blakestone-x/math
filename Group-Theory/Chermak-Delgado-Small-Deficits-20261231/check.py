"""Exhaustive small examples. Python 3.10+, no packages. Run without -O."""
from itertools import permutations, product
from collections import Counter

def indices(mask):
    while mask:
        bit = mask & -mask
        yield bit.bit_length() - 1
        mask ^= bit

def table(elements, multiply):
    loc = {x: i for i, x in enumerate(elements)}
    t = [[loc[multiply(x, y)] for y in elements] for x in elements]
    e = list(range(len(t)))
    assert t[0] == e and all(sorted(row) == e and row[0] == i
                              for i, row in enumerate(t))
    return t

def perm(n, even=False):
    elements = [a for a in permutations(range(n))
                if not even or sum(a[i] > a[j] for i in range(n)
                                   for j in range(i + 1, n)) % 2 == 0]
    return table(elements, lambda x, y: tuple(x[i] for i in y))

def linear(q, projective=False):
    def rep(m):
        return min(m, tuple(-i % q for i in m)) if projective else m
    def mul(x, y):
        a,b,c,d = x
        e,f,g,h = y
        return rep(tuple(v % q for v in (a*e+b*g, a*f+b*h, c*e+d*g, c*f+d*h)))
    matrices = {rep((a,b,c,d)) for a,b,c,d in product(range(q), repeat=4)
                if (a*d-b*c) % q == 1}
    matrices.remove((1,0,0,1))
    return table([(1,0,0,1)] + sorted(matrices), mul)

def cyclic_product(t, p, twist=0):
    # Representatives (x,i), with central t0^p equal to element 'twist'.
    assert all(t[twist][i] == t[i][twist] for i in range(len(t)))
    def mul(a,b):
        x,i = a
        y,j = b
        carry,k = divmod(i+j,p)
        return t[t[x][y]][twist if carry else 0], k
    return table(list(product(range(len(t)), range(p))),mul)

def scan(name, t, expected, detail=False):
    n = len(t)
    whole = (1 << n) - 1
    inv = [row.index(0) for row in t]
    central = [sum(1 << j for j in range(n) if t[j][i] == t[i][j])
               for i in range(n)]
    conj = [[t[t[inv[i]][j]][i] for j in range(n)] for i in range(n)]

    # Enumerate <H,g> by closing under right multiplication by generators.
    # One g per right coset Hg suffices. Every subgroup is finitely generated.
    groups = {1: ()}
    queue = [1]
    for h in queue:
        todo = whole ^ h
        members = list(indices(h))
        while todo:
            g = (todo & -todo).bit_length() - 1
            todo &= ~sum(1 << t[x][g] for x in members)
            gens = groups[h] + (g,)
            k = h
            frontier = [t[x][g] for x in members]
            for x in frontier:
                k |= 1 << x
            for x in frontier:
                for y in gens:
                    z = t[x][y]
                    if not k >> z & 1:
                        k |= 1 << z
                        frontier.append(z)
            if k not in groups:
                groups[k] = gens
                queue.append(k)

    # Descend through all normal inclusions, independently of CD measures.
    subnormal = {whole}
    measure = {}
    for h in sorted(groups, key=int.bit_count, reverse=True):
        c = whole
        for g in groups[h]:
            c &= central[g]
        measure[h] = h.bit_count() * c.bit_count()
        normalizer = sum(1 << x for x in range(n)
                         if all(h >> conj[x][g] & 1 for g in groups[h]))
        if any((h & k) == h and (normalizer & k) == k for k in subnormal):
            subnormal.add(h)
    best = max(measure.values())
    cd = {h for h in groups if measure[h] == best}
    assert cd <= subnormal
    counts = len(groups), len(groups)-len(subnormal), len(groups)-len(cd)
    print(f'{name:16} {n:4} {counts[0]:4} {counts[1]:4} {counts[2]:4} '
          f'{best:5}  {sorted(h.bit_count() for h in cd)}',flush=True)
    if detail:
        print('  order histogram', sorted(Counter(h.bit_count() for h in groups).items()))
    assert counts == expected, (name, counts, expected)

if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Run without -O')
    print('Group             |G|  ell   nu  del    m*  orders in CD')
    a, d = perm(5, True), linear(5)
    scan('A5', a, (59,57,57), True)
    scan('SL(2,5)', d, (76,73,74), True)
    scan('S5', perm(5), (156,153,154), True)
    scan('PSL(2,7)', linear(7,True), (179,177,177))
    for p, extra in [(2,46),(3,30),(5,24),(7,0)]:
        scan(f'A5 x C{p}', cyclic_product(a,p), (118+extra,114+extra,116+extra))
    for p in (2,3,5,7):
        # Independently deduce the number of graphs by the abelianizations
        # of the preimages in 2.A5 and the extra C3 and C5 subgroups.
        extra = {2: 63,3:50,5:48,7:0}[p]
        scan(f'SL(2,5) x C{p}', cyclic_product(d,p),
             (152+extra,146+extra-(p==2),150+extra))
    z = next(i for i in range(1,len(d)) if d[i][i] == 0)
    scan('2.A5 * C4', cyclic_product(d,2,z), (243,238,241))
