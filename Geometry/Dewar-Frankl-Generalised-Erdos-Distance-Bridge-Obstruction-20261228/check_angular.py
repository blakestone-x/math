"""Exact Gaussian arithmetic, angular packing and joint lifts. Python 3.10+.

A code (j,e_1,...,e_4) denotes i^j times the product of (pi/conj(pi))^e.
The signed exponents specify which prime ideal is in the denominator.
"""
from collections import Counter, defaultdict
from functools import lru_cache
from itertools import combinations, product
from math import gcd, lcm, prod

GENERATORS = ((2,1), (3,2), (4,1), (5,2))
UNITS = ((1,0), (0,1), (-1,0), (0,-1))
ONE = (0,0,0,0,0)
ZERO = (0,0)


def mul(z,w):
    a,b=z
    c,d=w
    return a*c-b*d, a*d+b*c


def sub(z,w):
    return z[0]-w[0], z[1]-w[1]


def conj(z):
    return z[0],-z[1]


def norm(z):
    return z[0]**2 + z[1]**2


def ggcd(z,w):
    # Euclidean algorithm with nearest Gaussian integer division.
    while w != ZERO:
        a,b=mul(z,conj(w))
        n=norm(w)
        q=((2*a+n)//(2*n),(2*b+n)//(2*n))
        z,w=w,sub(z,mul(q,w))
        assert norm(w)<n
    return min(mul(z,u) for u in UNITS)


def divides(z,w):
    a,b=mul(w,conj(z))
    return a%norm(z)==b%norm(z)==0


def combine(x,y,sign=1):
    v=tuple(a+sign*b for a,b in zip(x,y))
    return (v[0]%4,)+v[1:]


@lru_cache(None)
def rotation(code):
    z=(1,0)
    for pi,t in zip(GENERATORS,code[1:]):
        for _ in range(abs(t)):
            z=mul(z,pi if t>0 else conj(pi))
    a,b=mul(UNITS[code[0]],z),conj(z)
    q=prod(norm(pi)**abs(t) for pi,t in zip(GENERATORS,code[1:]))
    assert norm(a)==norm(b)==q and norm(ggcd(a,b))==1
    return q,sub(a,b),mul(a,conj(b))


def triple(u,v):
    # Factors w_0,w_1,w_2 with u=w_0*w_1, v=w_0*w_2.
    d=(0,)+tuple((min(i,j) if i>0 else max(i,j)) if i*j>0 else 0
                 for i,j in zip(u[1:],v[1:]))
    return d,combine(u,d,-1),combine(v,d,-1)


def dyadic(x):
    return 1<<(x.bit_length()-1)


def common(u,v,Q):
    g=ggcd(rotation(u)[1],rotation(v)[1])
    return ggcd(g,(Q,0)) if Q else g


def audit(codes,stats):
    buckets=defaultdict(set)
    # Q=0 is a marker for the untruncated common ideal.
    moduli=(0,3*5*13*17*29,2**4*3**3*5**4*7**2*13**2*17*29)
    for u,v in combinations(codes,2):
        w=combine(u,v,-1)
        assert w!=ONE
        q1,n1,c1=rotation(u)
        q2,n2,c2=rotation(v)
        q3,n3,c3=rotation(w)
        assert mul(c1,conj(c2))==tuple(x*(q1*q2//q3) for x in c3)
        factors=triple(u,v)
        d,a,b=(rotation(x)[0] for x in factors)
        assert (q1,q2,q3)==(d*a,d*b,a*b)
        oriented=prod(norm(pi)**(max(i,j,0)-min(i,j,0))
                      for pi,i,j in zip(GENERATORS,u[1:],v[1:]))
        assert oriented==d*a*b
        assert all(0<norm(n)<=4*q for n,q in ((n1,q1),(n2,q2),(n3,q3)))
        stats['distinct_rotation_pairs']+=1
        stats['unit_in_pair']+=min(q1,q2)==1
        stats['unit_factor']+=min(d,a,b)==1
        stats['opposite_sides']+=any(i*j<0 for i,j in zip(u[1:],v[1:]))
        stats['repeated_power']+=any(abs(t)>1 for t in u[1:]+v[1:])
        scales=tuple(map(dyadic,(d,a,b)))
        D,A,B=sorted(scales,reverse=True)
        stats['ties']+=scales.count(B)>1
        for Q in moduli:
            ideal=common(u,v,Q)
            T=norm(ideal)
            assert T==gcd(norm(n1),norm(n2),Q*Q)
            assert all(divides(ideal,z) for z in (n1,n2,n3))
            assert T<=4*min(q1,q2,q3)<16*A*B
            stats['common_ideal_checks']+=1
            stats['nontrivial_ideal']+=T>1
            stats['trivial_ideal']+=T==1
            for i in range(3):
                if scales[i]!=B:
                    continue
                # Include all choices in a tie. Opposite i is respectively
                # w_1/w_2, w_0*w_2, w_0*w_1, determined by the fixed factors.
                x,y=factors[:i]+factors[i+1:]
                opposite=combine(x,y,-1 if i==0 else 1)
                assert opposite==(w,v,u)[i] and divides(ideal,rotation(opposite)[1])
                buckets[i,x,y,B,ideal].add(factors[i])
    for (_,_,_,B,ideal),angles in buckets.items():
        T=norm(ideal)
        # min chord >= sqrt(T)/(2B); 4*pi < 13.
        assert (len(angles)-1)**2*T<=169*B*B
        stats['packing_buckets']+=1
        stats['nontrivial_crowded_buckets']+=len(angles)>1 and T>1
        for r,s in combinations(angles,2):
            q,n,_=rotation(combine(r,s,-1))
            assert divides(ideal,n)
            assert T<=norm(n) and q<=rotation(r)[0]*rotation(s)[0]<4*B*B
            assert 4*B*B*norm(n)>=q*T
            stats['chord_checks']+=1


def joint_lifts(stats):
    # Enumerate two higher digits in common Gaussian coordinates. For each
    # prescribed x,y mod Q, lifts of y-x are uniform modulo Q*lcm(q1,q2).
    Q=3*5*13
    cases=[((0,1,0,0,0),(1,0,1,0,0)),
           ((1,1,0,0,0),(2,0,1,0,0)),
           ((1,1,0,0,0),(3,-1,0,0,0)),
           ((0,2,0,0,0),(2,1,0,0,0)),
           ((1,0,0,0,0),(2,1,0,0,0)),
           ((2,0,0,0,0),(1,0,0,0,0)),
           ((2,1,1,0,0),(1,1,0,0,0))]
    for u,v in cases:
        U,V=rotation(u),rotation(v)
        d,a,b=(rotation(x)[0] for x in triple(u,v))
        T=norm(common(u,v,Q))
        L=lcm(U[0],V[0])
        masks=[{(i*13,j*5) for i in range(3) for j in range(3)},
               {(0,0),(65,0),(0,65),(39,78),(156,117),(15,120),(90,135)}]
        for S in masks:
            hits=0
            for x,y in product(S,repeat=2):
                for i,j in product(range(L),repeat=2):
                    delta=(y[0]-x[0]+Q*i,y[1]-x[1]+Q*j)
                    for q,_,c in (U,V):
                        m,n=mul(c,delta)
                        if m%q or n%q or ((x[0]+m//q)%Q,(x[1]+n//q)%Q) not in S:
                            break
                    else:
                        hits+=1
            total=len(S)**2*L**2
            # Squared overlap <= common kernel / oriented denominator lcm.
            assert hits>0 and hits**2*(d*a*b)<=T*total**2
            stats['lift_cases']+=1
            stats['singular_lift_cases']+=T>1
            stats['simultaneous_lifts']+=total


if __name__=='__main__':
    assert __debug__
    stats=Counter()
    codes=[(j,)+v for v in product(range(-4,5),repeat=4)
           if prod(norm(p)**abs(t) for p,t in zip(GENERATORS,v))<=900
           for j in range(4) if (j,)+v!=ONE]
    stats['nonidentity_rotations']=len(codes)
    audit(codes,stats)
    joint_lifts(stats)
    assert all(stats.values())
    for key,count in sorted(stats.items()):
        print(key,count)
    print('All exact Gaussian packing checks passed.')
