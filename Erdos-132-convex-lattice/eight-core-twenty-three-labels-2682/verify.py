"""Exact bisector, rational-site and old-hit gates, standard library only."""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import combinations
from math import gcd, isqrt

if not __debug__:
    raise RuntimeError("Enable assertions")

H = [(i,j) for i in range(-2,3) for j in range(-2,3) if abs(i+j)<=2]
C = {1,3,4,7,9,12,13,16}
CAP = 15
TARGET = 13

def Q(i,j):
    return i*i + i*j + j*j

def twice_dot(p,q):
    i,j = p
    x,y = q
    return (2*i+j)*x + (i+2*j)*y

def sub(p,q):
    return p[0]-q[0], p[1]-q[1]

def line(a,b,c):
    # primitive equation a*i + b*j = c
    g = gcd(a,b,c) * (1 if (a,b)>(0,0) else -1)
    return a//g, b//g, c//g

def line_orbit(a,b,c):
    # 60-degree rotation (i,j) -> (-j,i+j), and coordinate swap
    for _ in range(6):
        yield line(a,b,c)
        yield line(b,a,c)
        a,b = a-b,a

def site_orbit(q):
    # q=(i0,i1,j0,j1), each coordinate a pair in the same quadratic field
    i,x,j,y = q
    for _ in range(6):
        yield i,x,j,y
        yield j,y,i,x
        i,x,j,y = -j,-y,i+j,x+y

def bisectors():
    old = Counter()
    mid = {}
    for p,q in combinations(H,2):
        x,y = sub(p,q)
        old[Q(x,y)] += 1
        key = line(2*x+y, x+2*y, Q(*p)-Q(*q))
        mid[key] = F(p[0]+q[0],2), F(p[1]+q[1],2)
    assert set(old)==C and len(mid)==78
    print("H labels and counts",sorted(old.items()))
    return mid

MID = bisectors()

def forms(key):
    a,b,c = key
    o = MID[key]
    assert a*o[0]+b*o[1]==c
    u = b,-a
    Z = {(twice_dot(u,sub(o,p)),Q(*sub(o,p))) for p in H}
    return Q(*u),sorted(Z)

LINES = {key:forms(key) for key in MID}
REPS = [(2,1,0),(0,1,0),(2,1,1)]

def check_lines():
    census = Counter()
    for A,Z in LINES.values():
        maxrow = max(Counter(h for h,r in Z).values())
        census[len(Z),maxrow] += 1
        assert len(Z)-maxrow >= 8
    for key,n,size in zip(REPS,[11,12,13],[3,3,6]):
        orbit = set(line_orbit(*key))
        assert len(orbit)==size
        assert orbit=={k for k,(A,Z) in LINES.items() if len(Z)==n}
    assert {len(Z) for A,Z in LINES.values() if len(Z)<=CAP}=={11,12,13}
    print("line census (forms, largest layer)",sorted(census.items()))
    print("A B C orbits", [len(set(line_orbit(*k))) for k in REPS])

def roots(A,h,r):
    # All real roots of A*t^2 + h*t + r as x+y*sqrt(D).
    # D=1, y=0 denotes the rational case.
    delta = h*h - 4*A*r
    if delta<0:
        return
    x = -h/(2*A)
    m = delta.numerator*delta.denominator
    if isqrt(m)**2==m:
        y = F(isqrt(m),2*A*delta.denominator)
        for t in {x-y,x+y}:
            yield 1,t,F(0)
        return
    D = m
    k = 2
    while k*k <= D:
        while D%(k*k)==0:
            D //= k*k
        k += 1
    y = F(isqrt(m//D),2*A*delta.denominator)
    assert D>1 and y>0 and D*(2*A*y)**2==delta
    yield D,x,y
    yield D,x,-y

def site(key,x,y):
    a,b,c = key
    i,j = MID[key]
    return i+b*x,b*y,j-a*x,-a*y

def new_labels(A,Z,D,x,y):
    labels = {(A*(x*x+D*y*y)+h*x+r, (2*A*x+h)*y) for h,r in Z}
    return frozenset((u,v) for u,v in labels if v or u not in C)

def old_hits():
    # Record irrational anchors by (D,N), retaining every distinct position.
    # Also do the separate rational-site gate of the mixed A,C case.
    irr,rat = defaultdict(set),defaultdict(set)
    for key,(A,Z) in LINES.items():
        choices = {t for h,r in Z for c in C for t in roots(A,h,r-c)}
        for D,x,y in choices:
            q = site(key,x,y)
            if D==1:
                if (q[0],q[2]) in H:
                    continue
                N = frozenset(Q(*sub((q[0],q[2]),p)) for p in H)-C
                assert 0 not in N
                if len(N)<=3:
                    rat[N].add((q[0],q[2]))
                continue
            N = new_labels(A,Z,D,x,y)
            assert sum(bool(v) for u,v in N)>=8
            assert len(N)>=9
            if len(N)<=CAP:
                irr[D,N].add(q)
    print("rational outside H, <=3 new", sorted((sorted(map(int,N)),len(Y))
                                                 for N,Y in rat.items()))
    assert {N:len(Y) for N,Y in rat.items()}=={
        frozenset({19,21}):12, frozenset({19,21,25}):6}
    print("irrational hit records",len(irr),"sites",sum(map(len,irr.values())))
    print("hit census (new labels, sites)",sorted(
        Counter((len(N),len(Y)) for (D,N),Y in irr.items()).items()))
    return irr

def free_sites(D,N):
    # No-hit sites on a line representative. A matched pair of forms from
    # one group is forced. Scatter the exact solutions over the H symmetries.
    for key in REPS:
        A,Z = LINES[key]
        groups = len(Z) - (CAP-len(N)) - 1
        assert groups>=1
        candidates = set()
        for i in range(groups):
            for (h,r),(k,s) in combinations(Z[i::groups],2):
                assert h!=k
                for a,b in N:
                    for u,v in N:
                        if b==v:
                            continue
                        candidates.add(((a-u-r+s)/(h-k),(b-v)/(h-k)))
        for x,y in candidates:
            M = new_labels(A,Z,D,x,y)
            if len(M)!=len(Z) or len(M|N)>CAP:
                continue
            for q in site_orbit(site(key,x,y)):
                yield q,M

def new_edge(D,q,r):
    i,x,j,y = (a-b for a,b in zip(q,r))
    u,v = Q(i,j)+D*Q(x,y),twice_dot((i,j),(x,y))
    return frozenset() if v==0 and u in C else frozenset({(u,v)})

def possible(D,chosen,options):
    # options[q] is exactly the set of non-C costs of chosen plus q.
    if chosen>=TARGET:
        return True
    while chosen+len(options)>=TARGET:
        q,R = options.popitem()
        rest = {}
        for r,S in options.items():
            U = R|S|new_edge(D,q,r)
            if len(U)<=CAP:
                rest[r] = U
        if possible(D,chosen+1,rest):
            return True
    return False

def check_hits(irr):
    widths = Counter()
    for (D,N),anchors in irr.items():
        pts = {}
        for (E,M),Y in irr.items():
            if E==D and len(N|M)<=CAP:
                for q in Y:
                    pts[q] = M
        for q,M in free_sites(D,N):
            if q in pts:
                assert pts[q]==M
            pts[q] = M
        widths[len(pts)] += 1
        for a in anchors:
            options = {}
            for q,M in sorted(pts.items()):
                if q==a:
                    continue
                R = N|M|new_edge(D,a,q)
                if len(R)<=CAP:
                    options[q] = R
            assert not possible(D,1,options)
    print("candidate positions per anchor record, before mutual edges",
          sorted(widths.items()))
    print("feasible 13-site irrational sets containing a hit: 0")

if __name__=="__main__":
    check_lines()
    check_hits(old_hits())
