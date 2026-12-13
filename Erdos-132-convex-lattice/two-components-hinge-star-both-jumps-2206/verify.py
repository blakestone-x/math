"""Exact finite diagnostics for 2206; the proof itself is analytic.
The two-list walk and height guards adapt the tests of 2200.
"""
from fractions import Fraction as F
from itertools import combinations, product


def pair(x, y):
    return tuple(sorted((x, y)))


def strip(a, b, word):
    X, Y, edges = [a+'0'], [b+'0'], []
    for step in ('',)+word:
        if step in ('x','z'):
            X.append(a+str(len(X)))
        if step in ('y','z'):
            Y.append(b+str(len(Y)))
        edges.append((X[-1], Y[-1]))
    return X, Y, edges


def check(star, u, v, turn, missing):
    X,Y,C = strip('x','y',u)
    Z,T,K = strip('z','t',v)
    left = 'C' if star == 'BC' else 'A'
    right = 'F' if star == 'AF' else 'B'
    H = list('PQ')+X+['A']+(['C'] if left == 'C' else [])+Z+list('UV')+Y+['B']+(['F'] if right == 'F' else [])+T
    neighbors = {x: (H[i-1], H[(i+1)%len(H)]) for i,x in enumerate(H)}
    high = {x: set() for x in H}
    unit = set()

    def edge(x,y,one):
        if one:
            unit.add(pair(x,y))
        high[x].add(y)
        high[y].add(x)

    for x,y in ['PU','UQ','QV','AB',star]:
        edge(x,y,False)
    for x,y in C+K+(['PV'] if turn else []):
        edge(x,y,True)

    strips = [('Q','A','V','B',X,Y),(left,'U',right,'P',Z,T)]
    for j,(r,s,l,m,G,F0) in enumerate(strips):
        for k,(a,b) in enumerate(((r,F0[0]),(s,F0[-1]),(l,G[0]),(m,G[-1]))):
            if j*4+k not in missing:
                edge(a,b,True)
    flanks = {}
    for x,nbrs in high.items():
        fs = {w for t in nbrs for w in neighbors[t] if w not in nbrs}
        assert x not in fs and len(fs) == 2
        flanks[x] = fs
    cand = {pair(x,y) for x in H for y in flanks[x] if x in flanks[y]}
    external = cand.copy()
    sat = 0
    for j,(r,s,l,m,G,F0) in enumerate(strips):
        inside = {pair(x,y) for x in [r]+G+[s] for y in [l]+F0+[m]}
        external -= inside
        lost = sum(k//4 == j for k in missing)
        legs = sum(e in cand for e in [pair(r,m),pair(s,l)])
        if legs:
            assert len(G) == len(F0) == 1
        if legs == 2:
            sat += 1
            assert not lost
        assert len(inside & cand) <= len(G)+len(F0)-1+lost+(legs == 2)

    # Each triple (x,w,y) represents the d-pair xy via the slot w -> y.
    assignments = [('x0','V','U'), (Z[-1],'P','Q')]
    if turn:
        assignments += [('y0','Q','P'), (T[-1],'U','V')]
    if star == 'AF':
        assignments += [('z0','F','B'), (X[-1],'B','F')]
    elif star == 'BC':
        assignments += [('t0','C','A'), (Y[-1],'A','C')]
    else:
        assignments += [(X[-1],'B','t0'), ('t0','A',X[-1]),
                        (Y[-1],'A','z0'), ('z0','B',Y[-1])]
    allowed = set() if turn else {pair('P','V')}
    for x,w,y in assignments:
        if pair(x,y) in external:
            assert pair(x,w) in unit and y in neighbors[w]
            allowed.add(pair(x,y))
    assert external <= allowed
    return len(external), sat


words = [w for k in range(4) for w in product('xyz',repeat=k) if w.count('z') <= 2]
for star in ('AB','AF','BC'):
    hist = [0,0,0]
    maxext = 0
    for u,v,turn in product(words, words, (0,1)):
        for k in range(2+turn-(u+v).count('z')):
            for missing in combinations(range(8),k):
                ext, sat = check(star,u,v,turn,missing)
                maxext = max(maxext, ext)
                hist[sat] += 1
    print(star,'rows',sum(hist),'saturable 0/1/2',*hist,'max external',maxext)

assert F(173,100)**2 < 3 and 1+1/(1+F(173,100)) < F(117,100)**2
assert 2-F(173,100) < F(52,100)**2
assert F(217,100)/6 < F(37,100)
assert F(217,100)*F(52,100)/(2*F(173,100)) < F(33,100)
assert F(74,100)*F(117,100) < 1
assert F(7,18)**2 < F(23,144)
print('rational guards passed')

rows = 0
for b,v in product((0,1),repeat=2):
    for j in range(3+b):
        for ell,f,i,u in product(range(3),repeat=4):
            if 2+b-j+ell+f+i+u > 1+v or (u and not b):
                continue
            # Constant terms after omitting c+s from n, mu1, and the d bound.
            n = 6+b+j+i+u
            mu1 = 6-ell-f+2*j+v
            dmax = -2+f+2*i+4+2+2*b+3-v+2*min(1,u)
            assert mu1 > n and mu1 + dmax == 2*n+1-ell-2*max(0,u-1)
            if i:
                assert 2+b-j+ell+f <= 1
            rows += 1
print('defect sums',rows)
