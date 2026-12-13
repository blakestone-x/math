"""Checks supporting the analytic proof, not a geometric realizability test.
Standard library only. Run python3 -IB verify.py.
"""
from collections import Counter
from fractions import Fraction as Q
from itertools import combinations, product

assert __debug__
C = Counter()


def guards():
    D, d, p, a = map(Q, ('1.12', '.86', '.255', '1.732'))
    assert a*a < 3 and D*D-1 < p
    assert (1325-1568*Q('.7'))**2 < 159*327
    assert D+1 < a*(3-D) and 1-p > d*d and D*D < 2*d*d
    assert (D+1)*(1-D/a) > Q('.748') > p
    assert 1/(2*d) < Q('.6')
    assert Q('.252')/Q('1.6') < Q('.5')
    u = Q('.70')
    assert u-Q('.748')/u+Q('.252')/Q('.8') < 0 and u*u > p
    assert 4*u*u*Q('.8')**2 > 1
    assert 2*((D+1)/2+D-1)**2 < 3
    assert (1+Q('.415'))**2 > 2 and D-1 < Q('.415')
    assert Q('.707')**2 < Q('.5') and Q('.867')**2 > Q('.75')
    assert Q('.415')**2+Q('.16')**2 < d*d
    assert a-D+1 > (D+1)/a and a-1 > p/a
    # q in (0,1/4): sqrt(1-q*q) >= 1-q,
    # so cos(pi/3+asin q) > 1/2-2q.
    assert 1+Q('1.733') < 4 and Q('1.733')**2 > 3 and 1/a < 1


def e(x,y):
    return frozenset((x,y))


def encoding(sizes, flips, extras):
    """Emit a half-period, inserting negative labels inside specified fans."""
    w = []
    t = 0
    off = 0
    for g, size in enumerate(sizes):
        a = [off,off+1]
        off += size
        def put():
            w.append(tuple(a[::flips[g]]))
        put()
        for idx in range(2,size):
            r = idx%2
            for _ in range(extras.count((g,idx-1))):
                t -= 1
                a[r] = t
                put()
            a[r] = off-size+idx
            put()
    assert -t == len(extras)
    return w


def inspect(sizes, flips, extras):
    w = encoding(sizes, flips, extras)
    k = len(sizes)
    n = sum(sizes)+len(extras)
    ring = []
    for row in zip(*w):
        ring.extend(x for j,x in enumerate(row) if not j or x!=row[j-1])
    assert len(set(ring)) == len(ring) == n
    pos = {x:i for i,x in enumerate(ring)}
    def step(x,t):
        return ring[(pos[x]+t)%n]
    def nb(x):
        return {step(x,-1),step(x,1)}
    dia = {e(*z) for z in w}
    mats = {v:set() for v in ring}
    for x,y in dia:
        mats[x].add(y)
        mats[y].add(x)
    assert len(dia) == n-k
    assert all(len(mats[x])==1 for x in ring if x<0)
    # Compare switch/leg positions to the disjoint diameter test.
    slots, ordinary = set(), set()
    z = w+[w[0][::-1]]
    for t,(a,b) in enumerate(w):
        c,d = z[t+1]
        if a!=c and b!=d:
            ordinary.update((e(a,c),e(b,d)))
            slots.update((e(a,d),e(b,c)))
        else:
            f,g = z[t+2]
            if a==c and g==d and f!=c:
                slots.add(e(f,b))
            if b==d and f==c and g!=d:
                slots.add(e(a,g))
    assert len(slots) == n-k-len(extras)
    terms = set().union(*ordinary)
    assert len(terms)==4*k and min(terms)>=0
    assert sum(len(mats[x])>=2 for x in terms)==2*k
    # Find pairs with at least one exchange diameter in each
    # noncrossing disjoint test (necessary since D+d > 2).
    strong = []
    direct = set()
    for i,x in enumerate(ring):
        for j in range(i+1,n):
            y = ring[j]
            if y in mats[x]:
                continue
            need = 2
            for c,d in w:
                u,v = pos[c],pos[d]
                if i in (u,v) or j in (u,v) or ((i<u<j)!=(i<v<j)):
                    continue
                if j<u or v<i:  # x,y,c,d or c,d,x,y
                    test = (c in mats[x])+(d in mats[y])
                else:  # c,x,y,d or x,c,d,y
                    test = (d in mats[x])+(c in mats[y])
                need = min(need,test)
                if not need:
                    break
            if need==2:
                direct.add(e(x,y))
            if need:
                strong.append((x,y))
    assert slots==direct
    for x,y in slots|dia:
        assert 2 < (pos[x]-pos[y])%n < n-2
    ext = {x:set() for x in ring}
    for x,y in slots:
        ext[x].add(y)
        ext[y].add(x)
    owners = {x:set() for x in ring}
    for x,y in strong:
        # Enumerate local marks only, removing xy if itself a slot.
        opts = [(p,q) for p,q in ((x,y),(y,x))]
        near = [(p,v) for p,q in opts for v in ext[p]-{q}]
        assert len(near)<=4
        for mask in range(1<<len(near)):
            hi = {p:set(mats[p]) for p,q in opts}
            for t,(p,v) in enumerate(near):
                if mask>>t & 1:
                    hi[p].add(v)
            if any(not (hi[p]&nb(q)) for p,q in opts):
                continue
            C["mutual flank readings"]+=1
            if all(mats[p]&nb(q) for p,q in opts):
                assert e(x,y) in slots
                continue
            found = False
            for p,q in opts:
                for v in (hi[p]-mats[p]) & nb(q):
                    found = True
                    assert mats[v]<=mats[q] and len(mats[v])==1
                    z, = nb(v)-{q}
                    assert p in mats[z]
                    owners[v].add(e(x,y))
                    if v>=0:
                        assert e(v,z) in ordinary
                    C["fallback readings"]+=1
            assert found
    assert all(len(owners[x]) <= 1+(x<0) for x in ring)
    C["diameter words"]+=1
    C["suppressed vertices"]+=len(extras)
    return ordinary


def polygon_tests():
    for sizes in product(range(4,8),repeat=3):
        for flips in product((1,-1),repeat=3):
            ordinary = inspect(sizes,flips,[])
            z = sum(sizes) % (sizes[0]-2) + 1
            for extra in [[(0,z)],[(0,z)]*2,[(0,1),(0,2)],
                          [(0,sizes[0]-2),(1,1)]]:
                assert inspect(sizes,flips,extra)==ordinary
    for k in (4,5,6):
        sizes = tuple(4+j%4 for j in range(k))
        for flips in product((1,-1),repeat=k):
            old = inspect(sizes,flips,[])
            extra = [(j,1) for j in range(k-1)]
            assert inspect(sizes,flips,extra)==old


def shore_tests():
    # Shores 0,1 and 2,3. Matched pairs 0-2 and 1-3.
    # One leaf per diagonal. Port bits: 1 seam, 2 ordinary.
    peaks = Counter()
    for p,j,s in product(product((0,1),repeat=2),product((0,1),repeat=2),
                         product(range(3),repeat=4)):
        def pivot(x):
            return x//2 == p[x%2]
        def group(x):
            return [[],[(x,3)],[(x,1),(x,2)]][s[x]]
        def cuts(g):
            return group(2*g)+([(4+g,0)] if j[g] else [])+group(2*g+1)[::-1]
        def supp(z):
            x,h = z
            return {x} if h else {2*(x-4),2*(x-4)+1}
        def allowed(x,y):
            u,h = x
            if not h:
                return True
            if not j[u//2] and h&2:
                return True
            return (not pivot(u)) and (u^2) in supp(y) and (h&1)
        a,b = cuts(0),cuts(1)
        edges = [(x,y) for x,y in product(a,b) if allowed(x,y) and allowed(y,x)]
        def conflict(x,y):
            u,v=x
            w,z=y
            if u==w:
                return bool(supp(v)&supp(z))
            if v==z:
                return bool(supp(u)&supp(w))
            return (a.index(u)-a.index(w))*(b.index(v)-b.index(z))<0
        for full in range(1+int(all(j))):
            cap = 1 if full else 2 if any(j) else 3
            take = [z for z in edges if not full or bool(z[0][1])==bool(z[1][1])]
            for t in range(len(take),-1,-1):
                if any(not any(conflict(x,y) for x,y in combinations(combo,2))
                       for combo in combinations(take,t)):
                    assert t<=cap
                    peaks[sum(j),full] = max(peaks[sum(j),full],t)
                    break
            C["shore masks"]+=1
    assert peaks=={(0,0):3,(1,0):2,(2,0):2,(2,1):1}
    for key,val in sorted(peaks.items()):
        print("shore peak (selected,full)",key,val)


def budget_tests():
    # State: missed leg or junction positions, missing junctions,
    # full jumps, open sides. Allow all 16 readings per jump.
    states = {(0,0,0,0)}
    for k in range(1,15):
        states = {(q+4-a-b-c-d,f+2-c-d,F+a*b*c*d,o+(1-a)*(1-b)*(2-c-d))
                  for q,f,F,o in states for a,b,c,d in product((0,1),repeat=4)}
        if k<3:
            continue
        for q,f,F,o in states:
            for u in range(k-q):
                for i in range(k-q-u):
                    for sw in range(k-q-u-i):
                        h = 4*k
                        j = 2*k-f
                        s = max(0,23-h-u-j-i)
                        n = h+u+s+j+i
                        b = q-f+sw
                        N = h-k-b+s+2*j
                        r = N-n
                        assert n>=23 and r>0 and F>=r+u+i+sw+o
                        cost = (h+s+b-2*k+4*u)+(3*k-2*F)+(3*i+2*o)
                        assert cost<=n-3*r-i-2*sw
                        C["population profiles"]+=1


guards()
polygon_tests()
shore_tests()
budget_tests()
for key,val in sorted(C.items()):
    print(key,val)
