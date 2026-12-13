"""Finite exact checks of identities and counts, not the asymptotic proof."""
from collections import Counter, defaultdict
from itertools import product, permutations, combinations
from math import gcd


def add(a,b):
    return a[0]+b[0], a[1]+b[1]


def sub(a,b):
    return a[0]-b[0], a[1]-b[1]


def dot(a,b):
    return a[0]*b[0]+a[1]*b[1]


def det(a,b):
    return a[0]*b[1]-a[1]*b[0]


def d2(a,b):
    u = sub(a,b)
    return dot(u,u)


def area(a,b,c):
    return det(sub(b,a),sub(c,a))


def rec(X,p):
    return tuple(d2(x,p) for x in X)


def shape(X):
    return tuple(d2(x,y) for x,y in combinations(X,2))


def D3(W):
    a,b,c = W
    return sum(a[i]*(b[(i+1)%3]*c[(i+2)%3]-b[(i+2)%3]*c[(i+1)%3]) for i in range(3))


def gram(a,u,v):
    cols = [(u,0),(0,v),(-2*a[0],-2*a[1])]
    return [[dot(x,y) for y in cols] for x in cols]


# A genuine noncongruent affine match: H=diag(2, 1/2), with A,B and
# the Gram difference scaled by 2,2,4 respectively to use integers.
hyper = [(i*x,j*y) for i,j in product((-1,1),repeat=2)
         for x,y in ((7,1),(9,3),(23,11))]
assert all(x*x-4*y*y==45 for x,y in hyper)
X = [(2*x,2*y) for x,y in hyper]
Y = [(x,4*y) for x,y in hyper]
V = [[12,0,0],[0,-3,0],[0,0,-540]]
assert D3(V) != 0 and shape(X[:3]) != shape(Y[:3])
for a,b in zip(X,Y):
    G = gram(a,2,2)
    F = gram(b,4,1)
    assert all(F[i][j]-G[i][j]==V[i][j] for i,j in product(range(3), repeat=2))
    def polynomial(t):
        return D3([[G[i][j]+t*V[i][j] for j in range(3)] for i in range(3)])
    assert polynomial(0)==polynomial(1)==0
    assert sum(c*polynomial(t) for t,c in enumerate((-1,3,-3,1))) == 6*D3(V)
for x,y in Y:
    assert 12*x*x-3*y*y-540==0
    assert rec(X,(x,y)) == rec(Y,(2*x,y//2))
isolations = 0
for five in combinations(Y,5):
    for i,p in enumerate(five):
        a,b,c,d = five[:i]+five[i+1:]
        def f(z):
            return area(a,b,z)*area(c,d,z)
        assert f(p)!=0 and all(f(q)==0 for q in (a,b,c,d))
        isolations += 1

anchors = ((2,3),(-3,7),(5,4))
reflections = set()
for signs in product((1,-1), repeat=3):
    other = tuple((x,s*y) for (x,y),s in zip(anchors, signs))
    for p in ((-2,0),(0,0),(4,0)):
        assert rec(other,p) == rec(anchors,p)
    reflections.add(other)
assert len(reflections)==8

# Projected-difference lines for all collinear ordered triples in a grid.
grid = list(product(range(3),repeat=2))
cols = [t for t in permutations(grid,3) if not area(*t)]
types = {}
for a,b,c in cols:
    v = sub(b,a)
    q = dot(v,v)
    t = dot(v,sub(c,a))
    # The projected line is q*w=t*u+t*(t-q).
    for p in grid:
        r,s,u = rec((a,b,c),p)
        assert q*(u-r)==t*(s-r)+t*(t-q)
    common = gcd(q,t)
    key = (q//common,t//common,t*(t-q)//common)
    previous = types.setdefault(key,shape((a,b,c)))
    assert previous == shape((a,b,c))

# Exact finite powers in Z^2 semidirect C4 and subfamilies.
def rotate(r,z):
    x,y = z
    return ((x,y),(-y,x),(-x,-y),(y,-x))[r%4]


def mul(g,h):
    r,x = g
    s,y = h
    return (r+s)%4, add(x,rotate(r,y))


def inv(g):
    r,x = g
    return (-r)%4, rotate(2-r,x)


def trans(B):
    return {x for r,x in B if not r}


def check_group(H):
    assert all(inv(g) in H for g in H)
    rotations = {r for r,x in H}
    R = len(rotations)
    P = {1:H}
    for j in range(2,16):
        P[j] = {mul(g,h) for g in H for h in P[j-1]}
    T = trans(P[6])
    M = len(T)
    assert R*len(trans(P[2]))>=len(H)
    for j in range(1,15):
        assert R*len(trans(P[j]))<=len(P[j+1])
    noncomm = 0
    for g,h in product(H, repeat=2):
        w = mul(mul(g,h),mul(inv(g),inv(h)))
        assert w[0]==0 and w in P[4]
        if w[1]!=(0,0):
            orbit = {mul(mul(f,w),inv(f)) for f in H}
            assert len(orbit)==R and orbit<=P[6]
            noncomm += 1
    rich = set()
    Bnum = len(trans(P[14]))
    for r in rotations:
        assert {rotate(r,p) for p in T}<=trans(P[8])
        shifts = Counter(sub(q,rotate(r,p)) for p,q in product(T,repeat=2))
        assert set(shifts)<=trans(P[14])
        assert sum(shifts.values())==M*M
        seen = {b for b,k in shifts.items() if 2*Bnum*k>=M*M}
        assert 2*len(seen)>=M
        rich.update((r,b) for b in seen)
    assert 2*len(rich)>=R*M
    return (R,M,noncomm,len(rich))


box = list(product(range(-1,2),repeat=2))
groups = [set(product(range(4),box)),
          set(product((0,2),[(x,0) for x in range(-2,3)])),
          set(product((0,),box)),
          set(product(range(4),[(0,0)]))]
group_rows = [check_group(H) for H in groups]

# Recover every direct motion matching at least two grid sites via two
# ordered images. Rational parameters (cos,sin,tx,ty)/den are reduced.
def motions(P):
    out = Counter()
    for a,b in permutations(P,2):
        v = sub(b,a)
        d = dot(v,v)
        for x,y in permutations(P,2):
            if d2(x,y)!=d:
                continue
            w = sub(y,x)
            c,s = dot(v,w),det(v,w)
            tx = d*x[0]-c*a[0]+s*a[1]
            ty = d*x[1]-s*a[0]-c*a[1]
            h = gcd(c,s,tx,ty,d)
            out[c//h,s//h,tx//h,ty//h,d//h]+=1
    counts = []
    for (c,s,u,v,d),copies in out.items():
        assert c*c+s*s==d*d
        scaled = {(d*x,d*y) for x,y in P}
        k = sum((c*x-s*y+u,s*x+c*y+v) in scaled for x,y in P)
        assert k*(k-1)==copies
        counts.append(k)
    return counts


triangles = 0
for mask in range(1<<len(grid)):
    P = [x for i,x in enumerate(grid) if (mask>>i)&1]
    if len(P)<3:
        continue
    rs = motions(P)
    direct = Counter((shape(t),(area(*t)>0)-(area(*t)<0)) for t in permutations(P,3))
    e = sum(k*k for k in direct.values())
    assert e==sum(k*(k-1)*(k-2) for k in rs)
    assert e==sum(3*(j-1)*(j-2)*sum(k>=j for k in rs) for j in range(3,len(P)+1))
    triangles += 1

windows = 0
for step in range(1,9):
    chain = [(i,i//step) for i in range(36)]
    S = chain+[(-4,41),(42,-5),(0,54)]
    ranks = {v:i+1 for i,v in enumerate(sorted({d2(x,y) for x,y in combinations(S,2)}))}
    q = 6
    for p in chain[-3*q:]:
        row = [ranks[d2(x,p)] for x in chain[:3*q]]
        assert all(a>b for a,b in zip(row,row[1:]))
        assert sum(row[i]-row[i+2] for i in range(0,3*q,3))<=len(ranks)
        windows += 1
    # Every step of this horizontal strip is transformed into a strictly
    # increasing pair after omitting the common factor 1/sqrt(2).
    strip = [(9*i,(step*i)%3) for i in range(36)]
    assert 9*4<min(d2(x,y) for x,y in combinations(strip,2))
    turned = [(x-y,x+y) for x,y in strip]
    assert all(a<c and b<d for (a,b),(c,d) in zip(turned,turned[1:]))

print("Gram and five-pin isolations / line positions / collinear frames:",
      isolations, len(reflections), len(cols))
print("group rows (rotations, T6 size, noncommuting ordered pairs, rich shifts):", group_rows)
print("direct-motion triple energy tests / chain windows:", triangles, windows)
print("PASS: exact finite diagnostics only")
