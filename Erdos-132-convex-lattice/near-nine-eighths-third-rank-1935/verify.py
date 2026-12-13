#!/usr/bin/env python3
"""Finite exact diagnostics for the third-rank proof; Python 3.9+."""
from fractions import Fraction as F
from itertools import product
from math import isqrt


def norm(v):
    return v[0]**2+v[1]**2


def sub(v,w):
    return v[0]-w[0],v[1]-w[1]


def walks():
    # Unit-radius angular walk; scale all squared lengths by R2.
    paths=switched=0
    for k,sign in product((48,64,100,1001,10**6),(-1,1)):
        c,s=F(k*k-1,k*k+1),F(2*k*sign,k*k+1)
        D=1/(2*c-1)
        R2=D**2/(2+2*c)
        def turn(z):
            return -c*z[0]-s*z[1],s*z[0]-c*z[1]
        V=[(F(1),F(0))]
        for j in range(18): V.append(turn(V[-1]))
        for j in range(len(V)-5):
            x,y,z=V[j:j+3]
            assert norm(x)==norm(y)==norm(z)==1
            assert R2*norm(sub(x,y))==D**2
            assert R2*norm(sub(x,z))==2*D**2*(1-c)
            assert R2*norm(sub(x,V[j+3]))==1
            p=D**2-1
            assert R2*norm(sub(x,V[j+5]))==1-2*(2*c*c-1)*p
            # Independently reverse the turning sense on the third
            # edge, replicating the first edge vector.
            d=sub(y,x)
            final=z[0]+d[0],z[1]+d[1]
            assert R2*norm(sub(final,x))==D**2*(5-4*c)>D**2
            switched+=1
        for h in (0,1,2):
            targets=[j for j in range(len(V)) if abs(j-9)==2*h+1]
            radius=R2*norm(sub(V[9],V[targets[0]]))
            same=[j for j in range(len(V)) if R2*norm(sub(V[9],V[j]))==radius]
            assert same==targets
            paths+=1
    return paths,switched


def rings():
    # Enclose pi via Machin and alternating partial sums.
    def arctan(q):
        s=sum(F((-1)**j,(2*j+1)*q**(2*j+1)) for j in range(16))
        return s,s+F(1,33*q**33)
    a,b=arctan(5); c,d=arctan(239)
    pl=F(3141592653589793,10**15)
    ph=pl+F(1,10**15)
    assert pl<16*a-4*d<16*b-4*c<ph
    count=0
    for k in list(range(101,501,2))+[1001,10001,100001,1000001]:
        # x=sin^2(pi/(2k)); lambda=r/R; R^{-2}=(4-4x)(1-4x)^2.
        t=pl/(2*k)
        x0=(t-t**3/6)**2
        x1=(ph/(2*k))**2
        c0=1-2*x1
        c1=1-2*x0
        inv=lambda x:4*(1-x)*(1-4*x)**2
        l0=1-8*x1-100*x1*x1
        l1=1-8*x0+100*x1*x1
        assert 0<l0<l1<1
        assert 1+l0*l0+2*l0*c1<inv(x1)
        assert 1+l1*l1+2*l1*c0>inv(x0)
        assert 4>inv(x0)>inv(x1)>F(10000,51**2)
        assert l0/2>F(48,100)
        # Exact signed comparisons (6)-(7), including B(0)^2
        # <= 1-p+2m^2 since their difference is 2m^2(1-cos omega).
        assert 2*(2*c0*c0-1)>l1
        assert 2*c0>1-l0
        p1=(1-4*x1)**(-2)-1
        assert 1-l1*p1>F(95,100)**2
        # For any d' strictly between s and 1 the inserted radius
        # lies in (0.44,0.5). Every ring separation is at least
        # 2 sqrt(0.44*0.48*x0), greater than m.
        m1=F(51,100)*(1-l0)
        assert 4*F(44,100)*F(48,100)*x0>m1*m1
        for n in range(8*k//3-4,8*k//3+5):
            if abs(3*n-8*k)>8: continue
            u=n-2*k
            patch_radius=2*isqrt(u)*m1
            assert patch_radius<F(1,10)
            assert F(51,100)+patch_radius<F(95,100)
            assert F(44,100)-patch_radius>m1
            assert abs(8*(2*k)-6*n)<=16
            count+=1
    return count


def lattice():
    # Integer coordinates on the triangular lattice. External pins are
    # also included in the actual distinct-distance ranking.
    def q(v):
        i,j=v
        return i*i+i*j+j*j
    def add(x,y):
        return x[0]+y[0],x[1]+y[1]
    def values(Y,w,t):
        return Y[0]+t*w[0],Y[1]+t*w[1]
    V=[x for x in product(range(-1,2),repeat=2) if q(x)==1]
    assert len(V)==6
    tests=steps=0
    for h in (7,10,15):
        for mode in range(3):
            U={(i,j) for i,j in product(range(h),repeat=2)
               if mode==0 or (mode==1 and i+j<h) or
               (mode==2 and (i+3*j)%13!=5)}
            S=U|{(-40,11),(7,80),(50,-49)}
            defects={x for x in U if any(add(x,w) not in U for w in V)}
            L=sorted({q(sub(x,z)) for x in S for z in S if x!=z},reverse=True)
            rank={d:j+1 for j,d in enumerate(L)}
            starts={}
            for x in U-defects:
                for z in S-{x}:
                    r=q(sub(x,z))
                    w=max(V,key=lambda w:q(sub(add(x,w),z)))
                    assert q(sub(add(x,w),z))>r+1
                    t=0
                    last=r
                    while values(x,w,t) not in defects:
                        t+=1
                        y=values(x,w,t)
                        assert y in U
                        dist=q(sub(y,z))
                        assert dist>last
                        last=dist
                        steps+=1
                    assert t<rank[r]
                    key=y,w,t
                    assert starts.setdefault(key,x)==x
                    tests+=1
    return tests,steps


if __name__=="__main__":
    if not __debug__: raise RuntimeError("assertions required")
    print("local chord profiles / rejected turn switches:",walks())
    print("odd-ring insertion bounds:",rings())
    print("degree-six walks / strictly increasing steps:",lattice())
    print("Finite rational and integer diagnostics: PASS")
