#!/usr/bin/env python3
from fractions import Fraction as F
from itertools import combinations
from math import gcd
def parts(n,m=None):
    if n==0:yield ();return
    m=min(n,m or n)
    for x in range(m,0,-1):
        for t in parts(n-x,x):yield (x,)+t
def ranks(part):
    return tuple(sum(j>=i for j in part) for i in range(1,max(part,default=0)+1))
def cumul(rank,n=None):
    a=[0]
    for x in rank:a.append(a[-1]+x)
    return tuple(a+[a[-1]]*max(0,(n or len(rank))-len(rank)))
def poly(R,q):
    A=cumul(R)
    return [1]+[q**A[i]-q**A[i-1] for i in range(1,len(A))]
def power(p,e):
    return F(p**e) if e>=0 else F(1,p**(-e))
def vec(P,p,a,b,f=1):
    V=[F(0)]*b
    for i,z in enumerate(P):
        j,r=divmod(-a*f*i,b);V[r]+=z*power(p,j)
    return tuple(V)
def vp(x,p):
    assert x
    n,d=abs(x.numerator),x.denominator;v=0
    while n%p==0:n//=p;v+=1
    while d%p==0:d//=p;v-=1
    return v
def val(V,p):
    b=len(V)
    return min(F(vp(z,p))+F(i,b) for i,z in enumerate(V) if z)
def sub(V,W):return tuple(x-y for x,y in zip(V,W))
RR=[ranks(P) for n in range(10) for P in parts(n)]
ss=[(a,b) for b in range(2,7) for a in range(1,b) if gcd(a,b)==1]
pairs=vals=rec=ends=coll=0
for p in (2,3,5):
    for f in (1,2,3):
        q=p**f
        for a,b in ss:
            s=F(-a,b)
            V=[vec(poly(R,q),p,a,b,f) for R in RR]
            assert len(set(V))==len(RR)
            for R,v in zip(RR,V):
                if R:
                    assert val(v,p)==f*s;vals+=1
                    # Direct recurrence at every pi^i M, checking recovered valuations.
                    for i,r in enumerate(R):
                        cur=vec(poly(R[i:],q),p,a,b,f)
                        nxt=vec(poly(R[i+1:],q),p,a,b,f)
                        T=vec([0,1],p,a,b,f)
                        lhs=list(cur);lhs[0]-=1;lhs=[x+y for x,y in zip(lhs,T)]
                        rhs=list(vec([0]+[q**r*z for z in poly(R[i+1:],q)],p,a,b,f))
                        assert lhs==rhs
                        assert val(lhs,p)==f*(r+s+(s if i+1<len(R) else 0))
                        rec+=1
            for i,j in combinations(range(len(RR)),2):
                X,Y=RR[i],RR[j];n=max(len(X),len(Y))
                A,B=cumul(X,n),cumul(Y,n)
                t=next(k for k in range(1,n+1) if A[k]!=B[k])
                lo=X if A[t]<B[t] else Y;h=min(A[t],B[t])
                expected=f*(h+(t+1 if len(lo)>t else t)*s)
                assert val(sub(V[i],V[j]),p)==expected
                pairs+=1
        for R in RR:
            m=poly(R,q)
            z=sum(F(m[i],q**i) for i in range(len(m)))
            k=sum(m[i]//(q**i-q**(i-1)) for i in range(1,len(m)))
            assert all(m[i]%(q**i-q**(i-1))==0 for i in range(1,len(m)))
            assert z==1+F(q-1,q)*k
            ends+=1
        for b in range(1,9):
            for a in range(2*b,21):
                if gcd(a,b)!=1:continue
                for extra in range(3):
                    if b==1:
                        u=a+1+extra;X=(u+1,a-1,1);Y=(u,a+1)
                    else:
                        v=a-2*b+3;u=v+extra;X=(u+1,v-1)+(2,)*(b-2)+(1,1);Y=(u,v)+(2,)*(b-1)
                    assert sum(X)==sum(Y) and X!=Y
                    assert all(x>=y for x,y in zip(X,X[1:]))
                    assert all(x>=y for x,y in zip(Y,Y[1:]))
                    assert vec(poly(X,q),p,a,b,f)==vec(poly(Y,q),p,a,b,f)
                    coll+=1
print('types',len(RR),'exponents',len(ss),'moment valuations',vals,'distinct type valuation pairs',pairs,'DVR recurrence',rec,'endpoint',ends,'collision',coll)
