"""Independent integer/rational diagnostics for regular-even gap geometry and counts."""
from fractions import Fraction as F
from itertools import combinations,product
from math import isqrt

def compatible(e,f):
    # Disjoint chords of a convex polygon must alternate.
    if set(e)&set(f):return True
    i,j=sorted(e)
    return (i<f[0]<j)!=(i<f[1]<j)

def cuts():
    n_chains=n_contacts=0
    for s,t in product(range(1,7),repeat=2):
        L=list(range(1,s+1))
        B,C=s+1,s+2
        M=list(range(C+1,C+t+1))
        D=C+t+1
        possible=[(x,w) for x in L for w in (C,D)]+[(w,y) for w in (0,B) for y in M]
        def step(i,j,z):
            nonlocal n_chains,n_contacts
            z=z+[(L[i],M[j])]
            if i<s-1:step(i+1,j,z)
            if j<t-1:step(i,j+1,z)
            if i<s-1 and j<t-1:step(i+1,j+1,z)
            if i<s-1 or j<t-1:return
            assert len(z)<=s+t-1
            assert all(compatible(e,f) for e,f in combinations(z,2))
            n_chains+=1
            valid=[e for e in possible if all(compatible(e,f) for f in z)]
            assert set(valid)=={(L[0],C),(L[-1],D),(0,M[0]),(B,M[-1])}
            for e in combinations(valid,3):
                assert {(L[0],C),(0,M[0])}<=set(e) or {(L[-1],D),(B,M[-1])}<=set(e)
                n_contacts+=1
            for y in L+M:
                e=(y+F(1,2),C) if y in L else (0,y+F(1,2))
                f=(y+F(1,2),D) if y in L else (B,y+F(1,2))
                assert not all(compatible(e,g) and compatible(f,g) for g in z)
        step(0,0,[])
    print("cut-chain orientations",n_chains,"three-contact choices",n_contacts)

def ph(u):
    # Rational point on unit circle: argument 2 atan(u).
    return ((1-u*u)/(1+u*u),2*u/(1+u*u))
def prod(x,y):
    a,b=x;c,d=y
    return (a*c-b*d,a*d+b*c)
def conj(x):
    return x[0],-x[1]
def power(x,k):
    y=F(1),F(0)
    for _ in range(k):y=prod(x,y)
    return y
def root(a):
    if a==1:return F(1),F(1)
    den=10**25
    m=isqrt(a.numerator*den*den//a.denominator)
    assert m*m<=a*den*den<(m+1)**2
    return F(m,den),F(m+1,den)
def boundary(R,c):
    a,b=root(1-R*R*(1-c*c))
    return (a-R*c,b-R*c)
def bins():
    # Exact local sector samples; not assertions of integer k.
    nbin=nmono=0
    for d in (250,1000,5000,10000):
        t=F(1,d); p=ph(t); c=p[0]
        v=[ph(t*F(i,4)) for i in range(5)]
        v+= [prod(power(p,2),conj(x)) for x in v[-2::-1]]
        for z in (1,3,5,7):
            R=F(1,2)+z*t*t/16
            assert R*R+R*c<F(3,4)
            lo=1-R
            radii=[boundary(R,max(x[0],prod(x,conj(v[-1]))[0])) for x in v]
            assert radii[0]==radii[-1]==(lo,lo)
            for j in (4,5,6,7):
                for high in (False,True):
                    # u = (separation of nearer rays)/2
                    w=power(p,j if not high else j+2)
                    u=w if not high else (w[1],w[0])
                    L2=(2*lo*u[1])**2
                    U2=(2*lo*prod(u,power(p,2))[1])**2
                    for x in v:
                        A=prod(u,x)[1]
                        # Radius lower bound for cut sites from edge line.
                        assert R*c*A>lo*u[1]*prod(x,conj(p))[0]
                    def d2(r,s,g):
                        return r*r+s*s-2*r*s*g
                    for A,B in product((False,True),repeat=2):
                        l=[(R,R)] if A else radii
                        m=[(R,R)] if B else radii
                        dist={}
                        for i,a in enumerate(l):
                            for k,b in enumerate(m):
                                g=prod(prod(power(u,2),v[i]),v[k])[0]
                                assert min(a[0],b[0])>max(a[1],b[1])*g
                                left,right=d2(a[0],b[0],g),d2(a[1],b[1],g)
                                if A or B or i+k>0:assert L2<left
                                else:assert L2==left
                                if A or B or i+k<2*(len(v)-1):assert right<U2
                                else:assert right==U2
                                nbin+=1
                                if i:assert dist[i-1,k]<left;nmono+=1
                                if k:assert dist[i,k-1]<left;nmono+=1
                                dist[i,k]=right
    print("rational closed-bin endpoint tests",nbin,"adjacent monotone comparisons",nmono)

def budgets():
    for k,q in [(12000,12000),(100000,2000)]:
        F0=4*k+36*q
        loses=F(20)+F(28*F0,q)
        residual=F(20)+F(63*F0,q)
        assert 5*loses<k-10 and 4*residual<k
        assert 5*28*F0<4*k*q
        margin=F(5*q,28)-141
        assert margin>0
        print('thresholds',k,q,'available starts >',F(k,5)-loses,
              'quarter gap slack',F(k,4)-residual,'dimension slack',margin)
    assert F(20,12000)+F(28,300)==F(95,1000)
    assert F(20,12000)+F(63,300)==F(127,600)<F(212,1000)

if __name__=='__main__':
    cuts()
    bins()
    budgets()
