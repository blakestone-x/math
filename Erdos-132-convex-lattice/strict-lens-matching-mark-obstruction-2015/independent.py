"""Independent algebraic local lens exercise, not a global matching realization.
Run python3 -IB independent.py. All dist/norm values are squared distances.
"""
from fractions import Fraction as F
from math import isqrt
from random import Random
from collections import Counter

def mul(k,p):return (k*p[0],k*p[1])
def sub(p,q):return (p[0]-q[0],p[1]-q[1])
def dot(p,q):return p[0]*q[0]+p[1]*q[1]
def det(p,q):return p[0]*q[1]-p[1]*q[0]
def norm(p):return dot(p,p)
def dist(p,q):return norm(sub(p,q))
def unit(t):return (1-t*t)/(1+t*t),2*t/(1+t*t)
def bounds(z):
    L=10**24
    m=isqrt(z.numerator*L*L//z.denominator)
    return F(m,L),F(m+1,L)
def on_side(A,h,b):
    # sign of |A-(b/2,sqrt(h)/2)|^2 - d^2
    c=norm(A)-b*A[0]
    y=A[1]
    if c==0 and y==0:return 0
    if c>=0 and y<=0:return 1
    if c<=0 and y>=0:return -1
    out=c*c-y*y*h
    return ((out>0)-(out<0))*(1 if c>0 else -1)
def run():
    rng=Random(2015)
    K=Counter()
    for i in range(12001):
        D=1+F(rng.randint(1,50),1000)
        b=F(rng.randint(10,99),100)
        a=F(rng.randint(10,90),100)
        g=a+F(rng.randint(1,40),100)
        l=F(rng.randint(5,95),100)
        if i==12000:
            D,b,a,g,l=F(1047,1000),F(97,100),F(11,20),F(69,100),F(23,50)
        V=(b,F(0))
        T=mul(D,unit(a)); P=sub(V,mul(D,unit(-l)))
        X=sub(T,unit(g))
        if X[1]>=0 or max(dist(T,P),norm(P),dist(T,V),dist(X,P))>=1:continue
        if det(T,P)<=0 or det(sub(T,V),sub(P,V))<=0: continue
        assert dist(T,X)==1 and norm(T)==dist(V,P)==D*D
        assert det(T,X)<0 and norm(X)<b*b and dist(X,V)<b*b
        assert 0<X[0]<b
        assert dot(T,X)>0 and dot(T,P)>0
        d2=max(norm(X),dist(X,P),dist(X,V),b*b,dist(T,P),norm(P),dist(T,V),D*D/2)
        tests=[d2]
        w=norm(X)
        if dot(P,X)>0:
            eq=norm(P)*w*w/(4*dot(P,X)**2)
            if d2<eq<1:tests.append(eq)
        for d in tests:
            H=4*d-b*b
            assert H>0
            assert P[0]<=0 or 4*d*P[0]**2<norm(P)*b*b
            e=dot(P,X)
            S=4*d*e*e-norm(P)*w*w
            strong=e>0 and S>=0
            far=on_side(X,H,b)>=0
            K['local']+=1
            if strong:
                assert not far
                K['cover']+=1
                K['equality']+=int(S==0)
            if far:
                assert dist(X,P)>norm(P)
                assert on_side(X,4-b*b,b)>0
                K['far']+=1
                if on_side(T,H,b)>0 or on_side(P,H,b)>0:continue
                K['virtual']+=1
                # Lower bound on vertical separation from the upper corner
                # to J(P,T), then horizontal endpoint interval as necessary.
                v=sub(T,P)
                z=F(1)/norm(v)-F(1,4)
                L,U=bounds(z)
                horizontal=[(P[0]+T[0]-b)/2+v[1]*s for s in (L,U)]
                lo,hi=min(horizontal),max(horizontal)
                dx=max(F(0),lo,-hi)
                top=max((P[1]+T[1])/2-v[0]*s for s in (L,U))
                dy=max(F(0),bounds(d-b*b/4)[0]-top)
                assert dx*dx+dy*dy>d
    print(sorted(K.items()))
    assert all(K[x]>0 for x in ('equality','cover','far','virtual'))
run()
