"""Finite, integer-only checks of global comparison accounting (Python 3.9+)."""
from collections import Counter, defaultdict
from itertools import combinations, permutations
from math import gcd, isqrt


def primitive(v):
    d=gcd(*v)
    if next(t for t in v if t)<0:
        d=-d
    return tuple(t//d for t in v)


def det(A):
    if not A:
        return 1
    return sum((-1)**i*a*det([r[:i]+r[i+1:] for r in A[1:]])
               for i,a in enumerate(A[0]) if a)


def sq(x):
    return sum(t*t for t in x)


def sub(u,v):
    return tuple(x-y for x,y in zip(u,v))


def dot(u,v):
    return sum(x*y for x,y in zip(u,v))


def shape(A):
    return tuple(sq(sub(x,y)) for x,y in combinations(A,2))


def rec(A,x):
    return tuple(sq(sub(x,p)) for p in A)


def on(x):
    a,b=x
    return a*a,a*b,b*b,a,b,1


def nonsingular(c):
    a,b,d,e,f,g=c
    return 4*a*d*g-a*f*f-d*e*e-b*b*g+b*e*f!=0


def local_cap(part):
    # Five-site determinants. Only rank-five systems can define a
    # nonsingular conic: five distinct points on it force uniqueness.
    r=4
    for five in combinations(part,5):
        rows=[on(p) for p in five]
        c=tuple((-1)**j*det([row[:j]+row[j+1:] for row in rows])
                for j in range(6))
        if nonsingular(c):
            r=max(r,sum(not dot(c,on(p)) for p in part))
    return min(r,len(part))


def compare(A,B):
    # The ordered squared-distance differences give 2(B_i-B_0).y,
    # as an affine function of x. Use Cramer's rule, no fractions.
    rows=[sub(q,B[0]) for q in B[1:]]
    D=2*det(rows)
    def val(x):
        r=rec(A,x)
        t=[sq(q)-sq(B[0])+r[0]-r[i] for i,q in enumerate(B[1:],1)]
        u=rows[1][1]*t[0]-rows[0][1]*t[1]
        v=rows[0][0]*t[1]-rows[1][0]*t[0]
        Z=[D*D*y-(u-D*p[0])**2-(v-D*p[1])**2 for p,y in zip(B,r)]
        assert Z[0]==Z[1]==Z[2]
        return Z[0]
    g=val((0,0))
    e=(val((1,0))-val((-1,0)))//2
    f=(val((0,1))-val((0,-1)))//2
    a=val((1,0))-g-e
    d=val((0,1))-g-f
    b=val((1,1))-g-e-f-a-d
    assert (a,b,d)!=(0,0,0)
    return primitive((a,b,d,e,f,g))


def line(x,y):
    a,b=sub(x,y)
    return primitive((b,-a,a*x[1]-b*x[0]))


def interior(c,x,y):
    a,b=[u+v for u,v in zip(x,y)]
    return not dot(c,(a*a,a*b,b*b,2*a,2*b,4))


def check(parts,extra,R,thin):
    P=sum(parts,[])+extra
    assert len(set(P))==len(P)
    placements=[A for p in parts for A in permutations(p,3)
                if det([sub(q,A[0]) for q in A[1:]])]
    shp=Counter(map(shape,placements))
    rep={shape(A):A for A in placements}
    layers=[(A,x,shape(A),rec(A,x)) for A in placements for x in P
            if shp[shape(A)]>=R and (not thin or (x[0]+A[1][1])%3)]
    mult=Counter((z,r) for _,_,z,r in layers)
    present={z for z,r in mult}
    M,m,b,D=len(placements),len(P),len(present),max(mult.values())
    q=sum(v*v for v in Counter(r for _,_,_,r in layers).values())
    assert b*R<=M
    conics=Counter()
    line_cost=proper_cost=single=0
    deg=Counter()
    for A in placements:
        lines=defaultdict(set)
        seen=set()
        S=shape(A)
        for T in present-{S}:
            c=compare(A,rep[T])
            hits={x for x in P if not dot(c,on(x))}
            assert all(x in hits for x in P if (T,rec(A,x)) in mult)
            if nonsingular(c):
                assert c not in seen
                seen.add(c)
                conics[c]+=1
                proper_cost+=len(hits)
                continue
            # Recover every component containing at least two test sites.
            # Any missed component accounts for at most one site.
            covered=set()
            for x,y in combinations(hits,2):
                if interior(c,x,y):
                    ell=line(x,y)
                    lines[ell].add(T)
                    covered.update([x,y])
                    assert any(a==b for a,b in zip(S,T))
            assert len(hits-covered)<=2
            single+=len(hits-covered)
        for ell,choices in lines.items():
            assert len(choices)<=3
            deg[len(choices)]+=1
            line_cost+=len(choices)*sum(not dot(ell,x+(1,)) for x in P)
    W=max(conics.values())
    L=max(map(local_cap,parts))
    assert 1<W<=min(M,m*(L-1)*(L-2))
    assert sum(conics.values())<=M*b
    assert proper_cost==sum(w*sum(not dot(c,on(x)) for x in P)
                            for c,w in conics.items())
    assert single<=2*M*b
    assert q<=D*(M*m+proper_cost+line_cost+single)
    assert deg and proper_cost and line_cost
    print("layer m M shapes R D Q:",m,M,b,R,D,q)
    print("proper polynomials, max weight, local cap:",len(conics),W,L)
    print("line degrees:",sorted(deg.items()),"costs:",line_cost,proper_cost,single)
    return max(deg)


def main():
    assert __debug__
    # Sharp three-shape test on a horizontal mirror, all anchors off it.
    A=((0,1),(1,2),(3,1))
    mirror=[]
    for i in range(3):
        B=tuple((x,-y if j==i else y) for j,(x,y) in enumerate(A))
        assert det([sub(p,B[0]) for p in B[1:]])
        mirror.append(shape(B))
        c=compare(A,B)
        assert c[0]==c[3]==c[5]==0
    assert len(set(mirror))==3 and shape(A) not in mirror
    print('three distinct reflected shapes: passed')
    U=[(i,j) for i in range(3) for j in range(3)]
    V=[(x+5,y+1) for x,y in U if x+y<=2]
    check([U,V],[(11,0),(3,-1)],1,False)
    check([U,V],[(11,0),(3,-1)],9,True)
    for s in range(10,10011):
        L=isqrt(100*s-1)+1
        for t in (s,2*s):
            assert 8*t<=L*L
            assert 100*t*(t-1)*(t-2)-12*t**3>=50*t**3
    print("selection endpoint checks:",2*(10011-10))


if __name__=='__main__':
    main()
