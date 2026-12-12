"""Exact finite diagnostics for the radius-order and balanced-frame argument.
Not a formal proof or a verification of the cited inputs.
"""
from collections import Counter
from fractions import Fraction as Q
from itertools import product, permutations, combinations


if not __debug__:
    raise RuntimeError("Run without -O")


def add(x,y):
    return x[0]+y[0],x[1]+y[1]


def mul(t,x):
    return t*x[0],t*x[1]


def rot(x,w):
    return x[0]*w[0]-x[1]*w[1], x[0]*w[1]+x[1]*w[0]


def conj(x):
    return x[0],-x[1]


def unit(k):
    return Q(k*k-1,k*k+1), Q(2*k,k*k+1)


def radius_swap():
    trials=Counter()
    origin=(Q(5,3),Q(-7,2))
    for a,b,phase,flip,index in product(range(1,7),range(1,7),
                                      range(-2,3),range(2),range(-3,4)):
        # In coordinates about O, T is a similarity of ratio b/a.
        def U(x):
            return rot(conj(x) if flip else x,unit(phase))
        def world(x):
            return add(origin,x)
        first=[world(mul(b,unit(i))) for i in (-2,0,2)]
        second=[world(mul(a,U(unit(i)))) for i in (-2,0,2)]
        z=world(mul(a,unit(index)))
        t=world(mul(b,U(unit(index))))
        def records(P,x):
            return tuple(norm(sub(x,y)) for y in P)
        assert records(first,z)==records(second,t)
        def order(P,x):
            return norm(sub(P[0],origin))-norm(sub(x,origin))
        d1,d2=order(first,z),order(second,t)
        same_weak=(d1>=0 and d2>=0) or (d1<=0 and d2<=0)
        assert d1==-d2
        assert same_weak==(a==b)
        distances=lambda P: tuple(norm(sub(i,j)) for i,j in combinations(P,2))
        assert (distances(first)==distances(second))==(a==b)
        trials["tie and congruent" if a==b else "opposite and noncongruent"]+=1
    print("Reciprocal radii, including reflected similarities:",dict(trials))


def label(i,u,v):
    # Equivalent to (length, h(v), h(0)) using squared length and
    # dot/determinant numerators before division by length.
    d,t=sub(u,i),sub(v,i)
    return (norm(d),dot(d,t),det(d,t),dot(d,i),det(d,i))


def labels():
    grid=list(product(range(-1,2),repeat=2))
    checked=0
    for i in grid:
        if not norm(i):
            continue
        seen=set()
        for u,v in permutations([x for x in grid if x!=i],2):
            k=label(i,u,v)
            assert k not in seen
            seen.add(k)
            assert k[3]**2+k[4]**2==k[0]*norm(i)
            checked+=1
    print("Distinct oriented labels at a fixed owner:",checked)


def depletion():
    # Rotated copies of the same part create many deliberately repeated
    # labels. Reserve owners, deplete partners, and keep GLOBAL caps.
    tested,rejected=0,0
    for s,a,copies in [(16,16,49),(16,24,51),(24,37,71),(32,40,65)]:
        cap=(16*copies+s*s-1)//(s*s)
        counts=Counter()
        used=set()
        expected=(a//8)*copies
        for j in range(1,copies+1):
            axis=unit(j)
            points=[mul(k,axis) for k in range(1,a+1)]
            reserved=points[:a//8]
            free=points[a//8:]
            for i in reserved:
                assert 8*len(free)>=5*a
                assert 4*len(free)*(len(free)-1)>=s*s
                for u,v in permutations(free,2):
                    k=label(i,u,v)
                    if counts[k]>=cap:
                        rejected+=1
                        continue
                    counts[k]+=1
                    assert not ({i,u,v}&used)
                    used.update([i,u,v])
                    free.remove(u)
                    free.remove(v)
                    tested+=1
                    break
                else:
                    raise AssertionError("No unsaturated partner pair")
        assert len(used)==3*expected and max(counts.values())<=cap
    assert rejected>0
    print("Adaptive triples selected:",tested,"saturated choices bypassed:",rejected)
    for a in range(16,10001):
        r=a//8
        assert 16*r>=a and 8*(a-3*r)>=5*a
        assert 4*(a-3*r)*(a-3*r-1)>=a*a


def algebra():
    assert 32*11+156<=2**9 and 72*16<=11**3
    assert 64*2+56<=2**8 and 2**12//2**8==16
    assert (9-3+14*Q(4,3))/2==Q(37,3)<13
    h,s=Q(13,48),Q(1,48)
    R=max(Q(2,3),Q(3,4)-2*s)
    assert R==Q(17,24)
    assert 342*100<256**2
    assert Q(13,192)<Q(1,12)
    assert 2*h==Q(13,24)<Q(2,3)
    assert h+s<Q(1,3)
    assert Q(1,20)>s
    assert Q(13,240)*Q(5,4)==Q(13,192)
    assert 1-Q(13,192)==Q(179,192)
    # K_0^2 lambda^t <= (Bs)^2 q^6 (q sqrt(Bs))^(-t);
    # exponents in B,s,q,n after multiplying each term of (F4).
    def bound(t,b,q,p):
        return 2-t/2+b,2-t/2,6-t+q,p
    powers=[
        bound(Q(1),1,1,-1),
        bound(Q(3,2),Q(1,2),Q(1,2),-Q(1,2)),
        bound(Q(0),0,2,2*R-2),
        bound(Q(1),0,Q(5,6),R/2-Q(5,6))]
    assert powers==[
        (Q(5,2),Q(3,2),6,-1),
        (Q(7,4),Q(5,4),5,-Q(1,2)),
        (2,2,8,-Q(7,12)),
        (Q(3,2),Q(3,2),Q(35,6),-Q(23,48))]
    assert all(4*x>=q for x,y,q,z in powers)
    net=[x*h+y*s+z for x,y,q,z in powers]
    assert net==[-Q(7,24),0,0,-Q(1,24)]
    print("Net frame powers:",", ".join(map(str,net)))
    U=Q(7,4),Q(5,4),-Q(1,2)
    V=2,-2,-Q(1,2)
    combined=tuple(8*x+5*y for x,y in zip(U,V))
    assert combined==(24,0,-Q(13,2))
    assert -combined[2]/combined[0]==h
    print("Majorant product: U^8 V^5 = X^24 n^(-13/2); threshold 13/48")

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


def packing():
    # All membership words of length four except at least one word:
    # every such family has shattering dimension at most three.
    count = 0
    for mask in range(2**16-1):
        edges = sum((mask >> i & 1) and (mask >> (i ^ (1<<k)) & 1)
                    for i in range(16) for k in range(4) if not i>>k & 1)
        assert edges <= 3*mask.bit_count()
        count += 1
    print("Packing unit-graph families:",count)
    for b in range(1,251):
        for a in range(b+1):
            assert min(a,b-a)*b >= a*(b-a)
    for size in range(4,1001):
        assert 6*(size//3) >= size
    for xyz in product(range(17), repeat=3):
        assert max(xyz)-min(xyz) == sum(
            any(x <= threshold for x in xyz)
            and any(x > threshold for x in xyz) for threshold in range(16))
    print("Active split / rank identities:",17**3)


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



if __name__=="__main__":
    radius_swap()
    conics()
    labels()
    depletion()
    radial_order()
    packing()
    supports()
    algebra()
