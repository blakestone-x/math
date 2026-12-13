#!/usr/bin/env python3
"""Exact finite diagnostics. Python 3.9+; standard library only.
No finite cutoff or numerical assumption enters the proof.
"""
from fractions import Fraction as F
from itertools import product
from math import isqrt


def dot(x,y):
    return x[0]*y[0]+x[1]*y[1]


def sub(x,y):
    return x[0]-y[0],x[1]-y[1]


def sq(x,y=(0,0)):
    d=sub(x,y)
    return dot(d,d)


def circle(t):
    return 2*t/(1+t*t),(1-t*t)/(1+t*t)


def squeeze():
    # Use X=(0,0), Y=(rho,0), three support points P,Q,S0 and a
    # trial mate i of Q. Do NOT pre-impose the forbidden distance gap.
    trials=local=thin=0
    for exponent in (16,30,60):
        rho=F(1,2**exponent)
        Y=rho,0
        for b,c,d in product(range(2,6),range(1,5),range(1,5)):
            if b<=c: continue
            P,Q=circle(b*rho),circle(c*rho)
            s,t=circle(d*rho)
            S=rho-s,t
            assert sq(P)==sq(Q)==sq(S,Y)==1
            assert sq(P,Y)<1 and sq(Q,Y)<1 and sq(S)<1
            assert P[0]>Q[0]>rho/2>S[0]
            for j,h in product(range(-3,14),(1,4,10,20,25)):
                trials+=1
                i=rho*j/10,-rho*h/20
                D2=sq(i,Q)
                p=D2-1
                if p<=0 or max(sq(i,P),sq(i,S))>D2: continue
                local+=1
                assert dot(sub(P,Q),i)>=0
                assert dot(sub(S,Q),sub(i,Y))>=0
                assert 2*dot(Q,i)==sq(i)-p
                assert sq(i)<=(F(5,2)*rho+F(51,40)*p)**2
                # Here R=1, m=rho and W=rho. This is the local
                # squeeze, not a claim of global point realizability.
                delta=p/(100*rho)
                if not (rho<delta<=F(3,100)): continue
                if max(sq(P,Q),sq(P,sub(S,Y)),sq(Q,sub(S,Y)))>delta**2:
                    continue
                thin+=1
                assert abs(P[1]-Q[1])<=2*delta*abs(P[0]-Q[0])
                assert abs(S[1]-Q[1])<=2*delta*abs(S[0]-Q[0])
                assert sq(i)<(8*rho)**2 and sq(i,Y)<(10*rho)**2
                assert 4*sq(P,Q)*sq(i)<p*p
                assert 4*sq(S,Q)*sq(i,Y)<p*p
                # Both must be above one, so both are mates if the
                # distance spectrum has nothing between 1 and D.
                assert sq(i,P)>1 and sq(i,S)>1
    assert local and thin
    return trials,local,thin


def groups():
    low=cost=high=words=0
    for k in range(1,34):
        for e in range(k):
            # Relaxed local profiles: the two angular cases from sec.5.
            for d in range(max(k,2*k-2*e)+1):
                for s in range(max((d+1)//2,d-k+1),d+1):
                    low+=1
                    need=2*(e+d)>4*(k-1)+min(2,s)
                    if need:
                        assert d>0
                        assert (k==1 or (e==0 and d==2*k)
                                or (k,e,d,s)==(2,1,2,1))
                        cost+=1
                    assert 2*(e+d-need)<=4*(k-1)+min(2,s)
                    # If there is no mixed edge, a nonsingleton group
                    # also pays for a double even without sink savings.
                    if d==0 and k>=2: assert e+1<=2*(k-1)
    # All path / contacted-word profiles with no contacted triple on
    # a component, retaining their exact multiplicities by recurrence.
    table={(0,0,0):1,(0,1,1):1}
    for k in range(1,42):
        nxt={}
        for (e,d,run),num in table.items():
            high+=1
            words+=num
            c=k-1-e
            assert 3*d<=2*k+2*c+2
            assert e+d-(d>0)<=2*(k-1)
            assert 9*(e+d-(d>0))<=13*(k-1)+3*d
            for link,marked in product((0,1),repeat=2):
                nr=marked*(1+run*link)
                if nr>=3: continue
                key=e+link,d+marked,nr
                nxt[key]=nxt.get(key,0)+num
        table=nxt
    return low,cost,high,words


def certificates():
    # Linear forms checked on a basis; no enumeration of actual sites.
    for i in range(9):
        a,b,u,L,l,q,v,N,M=[int(j==i) for j in range(9)]
        n=a+b+u
        A=a+b-L+q+v-N
        P=a-2*q-v
        Q=b-l-2*q-v
        R=b+3*u+2*L+F(l,2)-v-M
        S=b+3*u+a+L-v-M
        assert 16*A+6*P+2*Q+4*R+5*S==27*n-3*L-v-16*N-9*M
        H=9*(b+3*u-M)+13*L+3*l
        assert 12*(A+P)+3*(A+Q)+H==3*(9*n-5*q-5*N-3*M)-2*L
    return 9


def rings():
    # Odd k, x=sin^2(pi/(2k)); bound x by elementary rational
    # estimates for pi and z-z^3/6 <= sin(z) <= z.
    # D=1/(1-4x), R^2=1/[4(1-x)(1-4x)^2].
    # h=r/R is the positive root of
    # h^2+2(1-2x)h+1-4(1-x)(1-4x)^2=0.
    # Certify the rational pi brackets by Machin and alternating sums.
    def atan_bounds(q):
        s=sum(F((-1)**j,(2*j+1)*q**(2*j+1)) for j in range(16))
        return s,s+F(1,33*q**33)
    a,b=atan_bounds(5); c,d=atan_bounds(239)
    assert F(3141592653589793,10**15)<16*a-4*d<16*b-4*c<F(3141592653589794,10**15)
    rows=0
    for k in list(range(101,1001,2))+[10001,100001,1000001]:
        z=F(3141592653589793,2*k*10**15)
        lo=(z-z**3/6)**2
        hi=(z+F(1,2*k*10**15))**2
        def invR2(x):
            return 4*(1-x)*(1-4*x)**2
        h0=1-8*hi-100*hi**2
        h1=1-8*lo+100*hi**2
        assert 0<h0<h1<1
        assert h0*h0+2*(1-2*lo)*h0+1-invR2(hi)<0
        assert h1*h1+2*(1-2*hi)*h1+1-invR2(lo)>0
        # r<1/2<R, m < 2r sin(theta), D>1.
        assert 4*h1*h1<invR2(hi)<invR2(lo)<4
        assert (1-h0)**2 < 16*h0*h0*lo*(1-hi)
        p0,p1=[(1-4*x)**(-2)-1 for x in (lo,hi)]
        assert 0<p0<p1
        assert (2-100*hi)**2*(1-h0)**2 < p0*p0*invR2(hi)
        assert p1*p1*invR2(lo)<(2+100*hi)**2*(1-h1)**2
        # Check all n with k a nearest odd integer to 3n/8.
        for n in range(8*k//3-4,8*k//3+5):
            if abs(3*n-8*k)>8: continue
            u=n-2*k
            h=isqrt(u)
            assert 0<=u-h*h<2*h+1
            assert 2*h*(1-h0)<F(1,10)
            assert (h0-2*h*(1-h0))>1-h0
            assert (1+2*h*(1-h0))**2<invR2(hi)
            assert 8*(3*k)>=9*n-24
            M0=k+2*h*(h-1)+(h-1)**2
            assert 8*M0>=9*n-100*(isqrt(n)+1)
            rows+=1
    return rows


if __name__=="__main__":
    if not __debug__: raise RuntimeError("enable assertions")
    print("local squeeze (trials, admissible projections, thin):",squeeze())
    print("group profiles (low, correction, high, path words):",groups())
    print("weighted identities, basis vectors:",certificates())
    print("odd-ring and triangular-patch size checks:",rings())
    print("Finite exact diagnostics only: PASS")
