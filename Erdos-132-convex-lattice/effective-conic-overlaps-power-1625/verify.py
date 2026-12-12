"""Finite diagnostics, not a certification of the complete theorem."""
from collections import Counter
from fractions import Fraction as Q
from itertools import product, permutations, combinations

if not __debug__:
    raise RuntimeError("Run without -O")


def sweeps():
    def reduced(seq):
        p = seq[-1]
        more = False
        for i in range(len(p)-1):
            if p[i] < p[i+1]:
                more = True
                q = p[:i]+(p[i+1], p[i])+p[i+2:]
                yield from reduced(seq+[q])
        if not more:
            yield seq

    trials = 0
    for seq in reduced([tuple(range(5))]):
        for d in (3, 4, 5):
            for a in range(1, (d+1)//2):
                start, restarts, shallow = 0, 0, 0
                common = set(seq[0][:d])
                marks = set(seq[0][:d-a])
                for j, order in enumerate(seq[1:], 1):
                    swap = next(i for i in range(4)
                                if order[i] != seq[j-1][i])
                    if swap < d:
                        shallow += 1
                    nxt = common & set(order[:d])
                    if len(marks-nxt) >= a:
                        restarts += 1
                        assert j-start >= a*a
                        assert shallow >= restarts*a*a
                        start = j
                        common = set(order[:d])
                        marks = set(order[:d-a])
                    else:
                        common = nxt
                    assert len(common & marks) >= d-2*a
                trials += 1
    print("Complete five-curve sweep / threshold tests:", trials)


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


def exponents():
    # Monomials in scale d, J*log(2J), and density D.
    q = Q(1,2), Q(1,2), -1
    b = -1, 2, 0
    assert tuple(2*x+4*y for x,y in zip(b,q)) == (0,6,-4)
    assert Q(6,4) == Q(3,2)
    assert 1-Q(1,6)/4 == Q(23,24)
    J, R = Q(1,12), Q(5,6)
    assert max(2*J-1, J-Q(1,2), 2*R-2, J/2+3*R/4-1) == -Q(1,3)
    assert Q(1,36)*Q(3,2) == Q(1,24)
    assert Q(1,12)*Q(1,2) == Q(1,24)
    assert Q(1,8)-Q(1,64) > Q(1,32)
    print("Cancellation b^2 q^4: (JL)^6 D^-4; limiting frame power n^-1/3")


if __name__ == "__main__":
    sweeps()
    conics()
    displacement()
    rotations()
    exponents()
