"""Exact arithmetic and finite geometry checks for the shape-density argument."""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import product, permutations


def ledger():
    a, g, s, h = F(4501,10000), F(123,250), F(301,2000), F(429,2000)
    eps, cap = F(1,50000), F(49,50)
    k = 1-a+s
    assert h == 5*(a+s)/14 and k == F(1751,2500)
    assert (a-s)/2 < h and 2*a-s-1 < 0
    assert 0 < s < F(1,4) < a < F(1,2)
    assert a-F(9,20) == F(1,10000)
    assert cap/2 < g and k < cap
    assert (2*(1+s)+g)/3 == F(931,1000) < cap

    def six(E,C):
        # E denotes the exponent of the initial union parameter eta.
        A = C-E/2                 # exponent lower bound for a2
        D = E/2                   # upper power for E2 squared
        return [D+a-A,D+(a-1)/2,D+3*(a-A)/4,D-A/4,
                D+2*g-2*A,D+F(1,6)+g/2-A]

    v = six(h,k)
    assert v == [-F(179,5000),-F(1677,10000),-F(3,80000),
                 -F(3283,80000),-F(1901,20000),-F(2197,30000)]
    print("motion at kappa:", *v)
    # All bounds with e <= tau/3 are affine over this closed interval.
    for tau in (F(0),1+s-g):
        v = six(tau/3,g+2*tau/3)
        assert v[4] == -5*tau/6
        assert all(c < 0 for i,c in enumerate(v) if i != 4)
        assert max(v) == 0 if not tau else max(v) < 0
        print("motion at tau",tau,"maximum",max(v))
    M, V = 1+2*s, 1+a+s
    assert M < 2
    L = 2*(M+1)-V
    # At each endpoint in rho choose the largest nu allowed by the
    # second bound in (8).  Same-shape uses the separate strict nu<k.
    for r in (F(0),g,1+s):
        v = min(r,(2*r+g)/3)
        b = M-r
        delta = [M+v+c-L for c in (F(1),b,2*(1+b)/3,
                                    F(10,21)+19*b/21+2*eps)]
        assert delta[0] == v-k
        assert delta[1] <= a+s-1 == -F(1997,5000)
        assert delta[2] <= a+s/3-F(2,3)+g/3 == -F(3,1250)
        assert delta[3] <= a+17*s/21-F(13,21)+2*eps+2*g/21 == -F(19,87500)
        print("other three collision differences at rho",r,":",*delta[1:])


def sub(p,q):
    return p[0]-q[0],p[1]-q[1]


def dot(p,q):
    return p[0]*q[0]+p[1]*q[1]


def cross(p,q):
    return p[0]*q[1]-p[1]*q[0]


def norm(p):
    return dot(p,p)


def dist(p,q):
    return norm(sub(p,q))


def gram(t):
    u,v = sub(t[1],t[0]),sub(t[2],t[0])
    return norm(u),dot(u,v),norm(v)


def nonsingular(t):
    a,b,c = gram(t)
    return a*c != b*b


def belongs(G,rec):
    a,b,c = G
    x,y = rec[1]-rec[0]-a,rec[2]-rec[0]-c
    return c*x*x-2*b*x*y+a*y*y == 4*(a*c-b*b)*rec[0]


def reflection_tests():
    examples = folds = collinear = on_line = by_three = 0
    for n in [(0,1),(1,0),(1,-1),(2,1),(-2,3)]:
        for c in [0,1,4]:
            def flip(p):
                l = 2*F(dot(n,p)-c,norm(n))
                return p[0]-l*n[0],p[1]-l*n[1]
            def line(t):
                return (F(c*n[0],norm(n))-t*n[1],
                        F(c*n[1],norm(n))+t*n[0])
            for P in [((0,0),(2,0),(0,2)),((1,1),(3,2),(-1,4)),
                      ((3,0),(-2,1),(1,-3)),((0,1),(1,1),(2,-1))]:
                assert nonsingular(P)
                examples += 1
                on_line += any(flip(p)==p for p in P)
                labels = set()
                for mask in range(8):
                    T = tuple(flip(p) if (mask>>j)&1 else p for j,p in enumerate(P))
                    folds += 1
                    assert gram(T) == gram(tuple(flip(p) for p in T))
                    if not nonsingular(T):
                        collinear += 1
                        continue
                    labels.add(gram(T))
                    for q in [line(t) for t in [-3,0,1,4]]:
                        r = tuple(dist(q,p) for p in P)
                        assert r == tuple(dist(q,p) for p in T)
                        assert belongs(gram(T),r)
                assert gram(P) in labels and len(labels) <= 4
                by_three += (len(labels)==4)
    assert by_three and on_line and collinear
    print("reflection choices",folds,"lines/triples",examples,
          "attaining three opposing labels",by_three,
          "anchor on line",on_line,"singular choices",collinear)
    # A full circle comparison is not removed from this proof.
    P = ((0,0),(1,0),(0,1))
    H = ((0,0),(2,0),(0,2))
    for x,y in product([-1,1],repeat=2):
        z = (F(1,2)+x,F(1,2)+y)
        w = (1+F(x,2),1+F(y,2))
        rec = tuple(dist(z,p) for p in P)
        assert rec == tuple(dist(w,p) for p in H)
        assert belongs(gram(P),rec) and belongs(gram(H),rec)
    print("four points of a circular locus: retained")


def dyadic(i):
    return 1 << (i.bit_length()-1)


def layers():
    P = list(product(range(4),range(3)))
    Ts = [t for t in permutations(P,3) if nonsingular(t)]
    label = {t:gram(t) for t in Ts}
    sizes = Counter(label.values())
    ranks = {x:j for j,x in enumerate(sorted({dist(p,q) for p in P for q in P}))}
    total = collisions = cross_shape = strata = reflected = reduced = 0
    for W in (1,3,7,len(ranks)):
        raw = defaultdict(list)
        for t in Ts:
            for z in P:
                rec = tuple(dist(p,z) for p in t)
                vals = [ranks[x] for x in rec]
                if max(vals)-min(vals) <= W:
                    assert belongs(label[t],rec)
                    raw[label[t],rec].append((t,z))
        by_layer = defaultdict(list)
        for (G,rec),hits in raw.items():
            k = dyadic(sizes[G]),dyadic(len(hits))
            for t,z in hits:
                by_layer[k].append((G,rec,t,z))
        for (R,D),hits in by_layer.items():
            strata += 1
            shapes = set(G for G,_,_,_ in hits)
            assert R*len(shapes) <= len(Ts)
            fq = Counter(rec for _,rec,_,_ in hits)
            Q = sum(x*x for x in fq.values())
            assert Q*len(fq) >= len(hits)**2
            O = Counter((G,rec) for G,rec,_,_ in hits)
            same = sum(x*x for x in O.values())
            assert all(D <= v < 2*D for v in O.values())
            total += len(hits)
            collisions += Q
            cross_shape += Q-same
            # Explicitly charge each first incidence to all compatible
            # shapes, including its own. Some tests have no matching
            # finite second incidence even when they lie on a conic.
            cost = 0
            for rec,freq in fq.items():
                k = sum(belongs(H,rec) for H in shapes)
                assert freq <= 2*D*k
                cost += freq*2*D*k
            assert Q <= cost
            # Split by orientation; a normalized image is encoded by its
            # dot/cross products with the first edge, of fixed length.
            parts = defaultdict(list)
            for G,rec,t,z in hits:
                v = sub(t[1],t[0])
                side = cross(v,sub(t[2],t[0])) > 0
                u = sub(z,t[0])
                parts[G,side].append((t,rec,(dot(v,u),cross(v,u))))
            for G in shapes:
                l,r = parts[G,False],parts[G,True]
                reflected += bool(l and r)
                keep = max((l,r),key=len)
                assert len(keep)*2 >= len(l)+len(r)
                imgs = defaultdict(set)
                for t,rec,x in keep:
                    imgs[rec].add(x)
                assert all(len(j)==1 for j in imgs.values())
                assert len(imgs)*D <= len(l)+len(r)
                reduced += any(O[G,rec] < sizes[G] for rec in imgs)
    assert cross_shape and reflected and reduced
    print("layers",strata,"incidences",total,"ordered collisions",collisions,
          "cross-shape",cross_shape,"both orientations",reflected,
          "groups with record frequency below shape size",reduced)


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run with assertions enabled.")
    ledger()
    reflection_tests()
    layers()
