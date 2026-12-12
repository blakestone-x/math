"""Finite diagnostics of the shell split and the inherited order and label steps.
This program does not certify the analytic theorem or its cited inputs.
"""
from collections import Counter
from fractions import Fraction as Q
from itertools import combinations, permutations, product


if not __debug__:
    raise RuntimeError("Run without -O")


def order_tests():
    trials=0
    # All bipartitions, also testing both choices on a tie.
    for size in range(1,15):
        for bits in range(1<<size):
            groups=[[i for i in range(size) if (bits>>i & 1)==b]
                    for b in (0,1)]
            assert 2*max(map(len,groups))>=size
            for part in groups:
                if 2*len(part)<size:
                    continue
                for i,j in combinations(range(len(part)),2):
                    assert part[j]-part[i]>=j-i
                trials+=1
    print("Majority subsequences including ties:",trials)


def center_tests():
    # Squared radii and integer points include concentric, coincident,
    # equal-radius distinct-center, tangent and transverse examples.
    radii=[1,2,4,5,8,9,10,13,16,17,18,20,25]
    centers=[(0,0),(0,0),(1,0),(2,0),(2,0),(2,2),(3,4),(6,0)]
    rings={d:{(x,y) for x,y in product(range(-5,6),repeat=2)
              if x*x+y*y==d} for d in radii}
    def shell(c,d):
        return {add(c,x) for x in rings[d]}
    counts=Counter()
    for u,v in product(centers,repeat=2):
        for d,e in product(radii,repeat=2):
            h=len(shell(u,d) & shell(v,e))
            if u!=v:
                assert h<=2
                counts["distinct-center",h]+=1
                if d==e and h==2:
                    counts["equal-radius transverse"]+=1
            elif d==e:
                assert h==len(rings[d])
                counts["coincident"]+=1
            else:
                assert h==0
                counts["concentric disjoint"]+=1
    assert counts["equal-radius transverse"] and counts["distinct-center",1]
    print("Circle-pair comparisons:",dict(counts))
    trials=0
    r=len(centers)
    cap=max(Counter(centers).values())
    for k in range(1,5):
        for rs in combinations(radii,k):
            P=set.union(*(rings[d] for d in rs))
            m=len(P)
            images=[{add(c,z) for z in P} for c in centers]
            mass=sum(map(len,images))
            total=sum(len(x&y) for x,y in product(images,repeat=2))
            assert mass*mass<=len(set.union(*images))*total
            assert total<=2*k*k*r*r + cap*r*m
            trials+=1
    print("Combined normalized-support estimates:",trials)


def exponents():
    off,shell=Q(2,7),Q(7,24)
    s=Q(1,24)
    for t in (off,shell):
        assert t/4<Q(1,12)
        assert 2*t<Q(2,3)
        assert 1-t/4>2*t
    assert Q(1,20)>s
    assert Q(3,4)-2*s==Q(2,3)
    assert 2*(1-Q(2,3))==Q(2,3)
    assert shell+s==Q(1,3)
    assert off<Q(1,3)
    # F4 net exponents in B, q, n with constant s.
    def bound(t,x,y,z):
        return 2-t/2+x,6-t+y,z
    rows=[bound(Q(1),1,1,-1),
          bound(Q(3,2),Q(1,2),Q(1,2),-Q(1,2)),
          bound(Q(0),0,2,2*Q(2,3)-2),
          bound(Q(1),0,Q(5,6),Q(1,3)-Q(5,6))]
    assert rows==[(Q(5,2),6,-1),(Q(7,4),5,-Q(1,2)),
                  (2,8,-Q(2,3)),(Q(3,2),Q(35,6),-Q(1,2))]
    assert all(4*u>=v for u,v,w in rows)
    net=[off*u+w for u,v,w in rows]
    assert net==[-Q(2,7),0,-Q(2,21),-Q(1,14)]
    assert 1-off/4==Q(13,14)
    assert Q(2,35)*Q(5,4)==Q(1,14)
    print("On-shell: cap 2/3, threshold 7/24, width-pool exponent 1/24")
    print("Off-shell net powers:",", ".join(map(str,net)))
    print("Combined: 2/7; prefix density exponent 13/14; shorter prefix 2/35")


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


def norm(u):
    return u[0]*u[0]+u[1]*u[1]


def sub(u,v):
    return u[0]-v[0], u[1]-v[1]


def det(u,v):
    return u[0]*v[1]-u[1]*v[0]


def dot(u,v):
    return u[0]*v[0]+u[1]*v[1]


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
    order_tests()
    labels()
    depletion()
    center_tests()
    supports()
    exponents()
