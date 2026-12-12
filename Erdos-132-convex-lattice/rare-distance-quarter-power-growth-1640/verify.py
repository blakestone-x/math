"""Exact finite diagnostics for the prefix proof and its three auxiliary notes.
These tests do not certify the analytic argument or the cited theorems.
"""
from collections import Counter
from fractions import Fraction as Q
from itertools import product, permutations, combinations


if not __debug__:
    raise RuntimeError("Run without -O")


def radial_order():
    # 0 inside, 1 outside, 2 excluded on one side of an ordered strip.
    # Recover the necessary steep-degree budget just from the inversions.
    trials = 0
    for word in product(range(3), repeat=10):
        need = word.count(2)
        outs, ins = 0, word.count(0)
        for item in word:
            if item == 1:
                outs += 1
                need = max(need, ins)
            if item == 0:
                ins -= 1
                need = max(need, outs)
        if 1 in word and 0 in word:
            i, j = word.index(1), len(word)-1-word[::-1].index(0)
            assert j-i+1 <= 3*need+2
            if i <= j:
                assert word[i:j+1].count(2) <= need
        size = max(1, need)
        mixed = sum({0,1} <= set(word[i:i+size])
                    for i in range(0, len(word), size))
        assert mixed <= 6
        trials += 1
    print("Radial inversion and mixed-block tests:", trials)


def traces():
    trials = 0
    for mask in range(16):
        v = [(mask>>i)&1 for i in range(4)]
        first = int(v[0] != v[1])+int(v[2] != v[3])
        second = int(v[0] != v[2])
        for t in combinations(v,3):
            assert int(min(t) != max(t)) <= first+second
            trials += 1
    print("Two-level matching-to-triple tests:", trials)
    trials = 0
    for xyz in product(range(17), repeat=3):
        assert max(xyz)-min(xyz) == sum(
            any(x <= threshold for x in xyz)
            and any(x > threshold for x in xyz) for threshold in range(16))
        trials += 1
    print("Rank widths equal split counts:", trials)


def displacement():
    def energy(A, B):
        counts = Counter((x-u, y-v) for x, y in A for u, v in B)
        return sum(w*w for w in counts.values())

    layers = [[(x, x*x+offset) for x in range(4)] for offset in range(3)]
    P = sum(layers, [])
    trials = 0
    for mask in range(1 << len(P)):
        S = [p for i, p in enumerate(P) if mask >> i & 1]
        assert energy(S, S) <= 3*3**2*len(S)**2
        trials += 1
    print("Translation-energy tests on translated convex layers:", trials)


def norm(u):
    return u[0]*u[0]+u[1]*u[1]


def sub(u,v):
    return u[0]-v[0], u[1]-v[1]


def det(u,v):
    return u[0]*v[1]-u[1]*v[0]


def dot(u,v):
    return u[0]*v[0]+u[1]*v[1]


def shape(u,v):
    return norm(u), norm(v), dot(u,v)


def record(u,v,x):
    return norm(x), norm(sub(x,u)), norm(sub(x,v))


def solve(u,v,delta):
    a,b = Q(norm(u)-delta[0],2), Q(norm(v)-delta[1],2)
    den = det(u,v)
    return (v[1]*a-u[1]*b)/den, (u[0]*b-v[0]*a)/den


def conics():
    sites = list(product(range(-1,2), repeat=2))
    bases = [p for p in sites if norm(p)]
    rows = list(permutations(bases, 2))
    comparisons = Counter()
    for (u,v),(w,t) in product(rows, repeat=2):
        if shape(u,v) == shape(w,t):
            continue
        if det(u,v) and det(w,t):
            # A nonzero degree-two polynomial cannot vanish on a 3x3 grid.
            nonzero = False
            for x in sites:
                d,p,q = record(u,v,x)
                y = solve(w,t,(p-d,q-d))
                nonzero |= norm(y) != d
                a,b,c = record(w,t,y)
                assert (b-a,c-a) == (p-d,q-d)
            assert nonzero
            comparisons["two noncollinear"] += 1
        elif not det(u,v):
            r = Q(dot(u,v),norm(u))
            c = r*(r-1)*norm(u)
            assert r not in (0,1)
            if not det(w,t):
                R = Q(dot(w,t),norm(w))
                assert (r,c) != (R, R*(R-1)*norm(w))
                comparisons["two collinear"] += 1
            else:
                assert sub(t,(r*w[0],r*w[1])) != (0,0)
                comparisons["mixed"] += 1
    print("Ordered shape / proper locus tests:", dict(comparisons))


def rotations():
    mats = {(Q(a*a-b*b,a*a+b*b), Q(2*a*b,a*a+b*b))
            for a,b in product(range(-6,7), repeat=2) if a or b}
    count = 0
    for x,y in product(range(-3,4), repeat=2):
        if not (x or y):
            continue
        images = {(x-c*x+s*y,y-s*x-c*y) for c,s in mats}
        assert len(images) == len(mats)
        count += 1
    print("Rotation displacements:", len(mats), "matrices on", count, "vectors")


def shallow():
    tests = 0
    # Convex baselines with height perturbations; support slopes 2i.
    # Strict support is y[j] > y[i] + 2*i*(j-i).
    for n in (7, 8):
        for delta in product((0, 1, 5), repeat=n):
            y = [i*i + h for i,h in enumerate(delta)]
            bad = [set() for i in range(n)]
            for i,j in combinations(range(n),2):
                if not 2*i*(j-i) < y[j]-y[i] < 2*j*(j-i):
                    bad[i].add(j)
                    bad[j].add(i)
            g = 2*max(map(len,bad))+2
            long = Counter()
            for i,j in combinations(range(n),2):
                if j-i >= g:
                    assert 2*i*(j-i) < y[j]-y[i] < 2*j*(j-i)
                    long[j-i,y[j]-y[i]] += 1
            assert max(long.values(), default=0) <= g
            tests += 1
    print("Shallow-support orders:", tests)


def projection():
    slopes = [(Q(1-t*t,1+t*t),Q(2*t,1+t*t),t)
              for t in range(-5,6)]
    checked = 0
    for a,b,t in slopes:
        for x,y,c,d in product(range(-2,3),repeat=4):
            # v=(a+ib)w+(c+id), s=v+w, h=-i(v-w).
            u,z = a*x-b*y+c,b*x+a*y+d
            assert (z-y)-t*(u+x) == d-t*c
            assert (x-u)-t*(z+y) == -c-t*d
            checked += 1
    print("Real-slope projection identities:", checked)


def curvature():
    tested = 0
    for a,b,c,d in product(range(1,8),repeat=4):
        alpha=Q(a*b,c*d)
        beta=Q(c*c+d*d-a*a-b*b,2*c*d)
        assert (not beta and alpha==1) == (sorted((a,b)) == sorted((c,d)))
        for x in map(lambda i: Q(i,4),range(-4,5)):
            y=alpha*x+beta
            assert x*(1-y*y)-alpha*(1-x*x)*y == (
                -alpha*beta*x*x+(1-alpha*alpha-beta*beta)*x-alpha*beta)
            tested += 1
    print("Angular branch identities:", tested)


def supports():
    # Squared form of K^2 lambda^t <= B^2 q^6/(sqrt B q)^t.
    tests=0
    for B,q,r,m in product(range(1,11),range(1,6),range(1,17),range(1,17)):
        if r>m:
            continue
        lam=Q(r,m)
        K2=min(B**2*q**6, B*q**4/lam**2)
        for twot in (0,2,3,4):
            assert K2**4 * lam**(2*twot) * (B*q*q)**twot <= (B*B*q**6)**4
            tests += 1
    print("Dual support / owner-fraction tests:", tests)


def exponents():
    # T q <= B q^4 <= H^4 d / D^4 <= H^5 / D^4.
    q=(Q(1,2),Q(1,2),-1)
    B=(2,-1,0)
    assert tuple(x+4*y for x,y in zip(B,q)) == (4,1,-4)
    # Exponents in B,q,n after K^2 lambda^t.
    def bound(t,x,y,z):
        return 2-t/2+x,6-t+y,z
    assert bound(Q(1),1,1,-1) == (Q(5,2),6,-1)
    assert bound(Q(3,2),Q(1,2),Q(1,2),-Q(1,2)) == (Q(7,4),5,-Q(1,2))
    assert bound(Q(0),0,2,-Q(1,2)) == (2,8,-Q(1,2))
    assert bound(Q(1),0,Q(5,6),Q(3,8)-Q(5,6)) == (Q(3,2),Q(35,6),-Q(11,24))
    assert Q(35,6) < 8*Q(3,4)
    assert -Q(11,24) < -Q(1,2)*Q(3,4)
    assert Q(5,4)*Q(1,20) == Q(1,16)
    assert Q(1,4)*Q(1,4) == Q(1,16)
    assert Q(3,4)*Q(4,3) == 1
    assert (1+Q(5,6))/2 == Q(11,12)
    print("Support condition B q^4 = o(n^1/4); exponent 1/4, log exponent 5")


if __name__ == "__main__":
    radial_order()
    traces()
    conics()
    displacement()
    rotations()
    shallow()
    projection()
    curvature()
    supports()
    exponents()
