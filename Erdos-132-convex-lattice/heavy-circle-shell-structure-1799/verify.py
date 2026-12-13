"""Exact checks for the heavy-circle transfer. Python 3.9+ standard library."""
from collections import Counter, defaultdict
from itertools import product, combinations, combinations_with_replacement
from fractions import Fraction as F
from math import gcd

def sq(p):
    return p[0]**2+p[1]**2

def dist(p,q):
    return sq((p[0]-q[0],p[1]-q[1]))

def canon(v):
    g=gcd(*v)
    assert g
    if next(x for x in v if x)<0:
        g=-g
    return tuple(x//g for x in v)

def axes(t):
    return (1-t*t,2*t,1+t*t)

def check_charts():
    counts=Counter()
    pts=[p for p in product(range(-3,4),repeat=2) if p!=(0,0)]
    for a,b in product(range(1,5),repeat=2):
        reps=defaultdict(list)
        for p,q in product(pts,repeat=2):
            r,s=sq(p),sq(q)
            c=a*a-b*b
            e=r-s
            matched=sorted([a*a,r])==sorted([b*b,s])
            counts["matched" if matched else "unmatched"]+=1
            # factor double-root conditions modulo the positive denominator:
            # lambda^2 = a^2 r / (b^2 s), beta = -(c+e)/(2 b sqrt(s)).
            assert matched==(a*a*r==b*b*s and c+e==0)
            assert matched==((c+e)==0 and (c+e)**2+4*b*b*s==4*a*a*r)
            v=(2*a*p[0],2*a*p[1],-2*b*q[0],-2*b*q[1],-c-e)
            A,B,C,D,E=v
            # Tensor basis coefficients in t^i u^j, i,j=0,1,2.
            H=(A+C+E,2*D,A-C+E,2*B,0,2*B,-A+C+E,2*D,-A-C+E)
            assert (H[0]+H[2]-H[6]-H[8],2*H[3],
                    H[0]-H[2]+H[6]-H[8],2*H[1],
                    H[0]+H[2]+H[6]+H[8])==tuple(4*x for x in v)
            if not matched:
                reps[canon(H)].append((p,q))
                counts["zero one constant"]+=int(not c or not e)
                assert c or e
            for t,u in ((-2,1),(1,-1),(0,2)):
                x,y,d=axes(t)
                z,w,f=axes(u)
                poly=sum(H[i*3+j]*t**i*u**j for i,j in product(range(3),repeat=2))
                assert poly==A*x*f+B*y*f+C*z*d+D*w*d+E*d*f
                lhs=dist((a*x,a*y),(d*p[0],d*p[1]))*f*f
                rhs=dist((b*z,b*w),(f*q[0],f*q[1]))*d*d
                assert lhs-rhs==-poly*d*f
                counts["chart identities"]+=1
        for block in reps.values():
            assert len(block)<=2
            if len(block)==2:
                (p,q),(r,s)=block
                factor=F(a*a-b*b,sq(p)-sq(q))
                assert tuple(factor*t for t in p+q)==r+s
                counts["negative double labels" if factor<0 else "positive double labels"]+=1
    assert counts["negative double labels"] and counts["positive double labels"]
    return counts

def check_shells():
    # The polygons of orders 3,4,6 admit rational cosines for every step.
    counts=Counter()
    for cos2 in ((2,-1,-1),(2,0,-2,0),(2,1,-1,-2,-1,1)):
        size=len(cos2)
        masks=sorted({1,2,3,2**size-1,2**size-2,2**size-3})
        for k in (1,2,3):
            for masks0,center in product(product(masks,repeat=k),(False,True)):
                radii=range(1,k+1)
                A={i:[a for a in range(size) if bit>>a&1]
                   for i,bit in zip(radii,masks0)}
                P=[(i,a) for i in radii for a in A[i]]
                n=len(P)+int(center)
                if n<2:
                    continue
                def d(x,y):
                    i,a=x
                    j,b=y
                    return i*i+j*j-i*j*cos2[(a-b)%size]
                L={}
                for i,j in combinations_with_replacement(radii,2):
                    pairs=combinations(A[i],2) if i==j else product(A[i],A[j])
                    M=Counter(d((i,a),(j,b)) for a,b in pairs)
                    assert 0 not in M
                    cap=len(A[i]) if i==j else 2*min(len(A[i]),len(A[j]))
                    assert max(M.values(),default=0)<=cap<=n
                    L[i,j]=set(M)|({0} if i==j else set())
                    assert 2*len(L[i,j])>=max(len(A[i]),len(A[j]))
                T=Counter(d(x,y) for x,y in combinations(P+([(0,0)] if center else []),2))
                assert sum(T.values())==n*(n-1)//2
                bad={x for x in T if T[x]>n}
                shared=set().union(*(x & y for x,y in combinations(L.values(),2)))
                centers={i*i for i in radii} if center else set()
                assert bad<=shared|centers
                counts["nonrare lengths"]+=len(bad)
                counts["lengths exactly at threshold"]+=sum(v==n for v in T.values())
                counts["intersecting shell labels"]+=len(shared)
                counts["configurations with center" if center else "configurations without center"]+=1
                m=sorted(map(len,A.values()),reverse=True)
                assert 2*sum((k-i)*b for i,b in enumerate(m))==(k+1)*sum(m)+sum(x-y for x,y in combinations(m,2))
    return counts

if __name__=="__main__":
    assert __debug__
    # Exponents at the lower endpoint h=n^(3/4+delta); all ratios decrease
    # or stay fixed for larger h. Affine in delta, second ratio = -delta/2.
    for d in [F(0),F(1,4)]:
        a=F(3,4)+d
        e=d/4
        raw=[(4*a+4)/3,a+F(7,4)+2*e,2*a,F(2)]
        excess=[t-1-2*a for t in raw]
        assert excess==[(1-2*a)/3,-d/2,-1,1-2*a]
        assert max(excess)<=-d/2
        print("endpoint",d,"relative powers",*excess)
    for k,v in sorted((check_charts()+check_shells()).items()):
        print(k,v)
