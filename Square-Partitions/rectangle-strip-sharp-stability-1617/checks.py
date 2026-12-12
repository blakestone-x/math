"""Independent exact checks: weighted three-valued tents, scalar reductions,
and a finer-grid reconstruction of the imported .63 core charge."""
from fractions import Fraction as F
from itertools import product
from math import gcd,isqrt

def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): c[i+j]+=x*y
    return c

def constants():
    # 32-27(1-a)(1+a)^2 = (3a-1)^2(3a+5)
    assert mul(mul([-1,3],[-1,3]),[5,3])==[5,-27,27,27]
    assert F(32,27)<F(6,5)
    # a^2+2(1-a)/5-1/3=(a-1/5)^2+2/75
    assert F(2,5)-F(1,3)==F(1,25)+F(2,75)
    eps=F(1,10000);la=F(1,20)
    assert eps*24<la*la
    assert (F(1,50)-2*eps)**2>3*eps
    assert F(3,4)/la>4+10*eps
    assert F(10)-9-12*la==F(2,5)
    # Lower and upper bounds from elementary pi, sqrt-three bounds.
    lo=4*F(314,100)/3-F(1733,1000)
    hi=4*F(22,7)/3-F(1732,1000)
    assert 1<lo<hi<F(314,100) and 1/lo<F(408,1000)
    assert (1/lo+50*F(1,10**6))**2<F(1,6)
    assert F(1732,1000)**2<3<F(1733,1000)**2
    print('scalar reduction and exact dominance guards PASS')

def tents():
    ncase=nlevel=balanced=0
    for n in range(1,8):
        for signs in product((-1,0,1),repeat=n):
            lens=([1,4,3,2]*2)[:n]
            L=sum(lens)
            mu=F(sum(s*b for s,b in zip(signs,lens)),L)
            beta=1-mu*mu
            z=[F(0)]
            for s,b in zip(signs,lens):
                z.append(z[-1]+F(b,L)*(s-mu))
            assert not z[-1] and max(map(abs,z))<=beta/2
            ncase+=1
            if beta==0:continue
            balanced+=mu==0
            for h in set(map(abs,z))|{beta/2}:
                # Include plateau mass at positive breakpoints: left limits.
                mass=0
                for d,u,v in zip(lens,z,z[1:]):
                    x,y=sorted([u,v])
                    if x==y:frac=int(abs(x)>=h)
                    else:
                        bound=max(0,min(y,h)-max(x,-h))
                        frac=1-bound/(y-x)
                    mass+=d*frac
                assert mass<=L*(1-2*h/beta)
                nlevel+=1
    print('nonuniform weighted tent tests',ncase,nlevel,balanced)

def charge():
    # step 1/2000; q by rational interpolation, sqrt rounded down onto dyadic grid.
    n=2000; scale=2**37
    knots=[(0,0),(490,240),(550,140),(600,80),(650,32),(700,0),(1000,0)]
    q=[None]*(n+1)
    for (u,x),(v,y) in zip(knots,knots[1:]):
        for j in range(u,v+1):
            z=F((v-j)*x+(j-u)*y,n*(v-u))
            q[j],q[n-j]=z,-z
    common=1
    for z in q:common=common*z.denominator//gcd(common,z.denominator)
    Q=[int(z*common) for z in q]
    best=None; grid=0
    for t in range(600,n):
        for b in (t,t+1):
            lam=F(n,b)*(1+min(0,q[b]))
            A=lam.numerator*common
            B=lam.denominator*n
            den=B*common
            D=den*den
            total=0
            for j in range(t+1):
                y=A*j
                x=y-B*Q[j]
                assert 0<=x<=den and 0<=y<=den
                a=isqrt((D-x*x)*scale**2)//den
                c=isqrt((4*D-y*y)*scale**2)//den-scale
                total+=min(a,c)*(1 if j in (0,t) else 2)
            candidate=F(63,100)*lam+F(total,n*scale)
            if best is None or candidate<best[0]:best=candidate,t,b
            grid+=1
    assert best[0]>F(10001,5000)
    print('new .63 grid',grid,'minimum scaled floor 1e9',int(best[0]*10**9),'at',best[1:])

if __name__=='__main__':
    assert __debug__
    constants()
    tents()
    charge()
