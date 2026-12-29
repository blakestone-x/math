from fractions import Fraction as F
from math import isqrt
def ceil_sqrt(x):
    t=isqrt(x.numerator//x.denominator)
    return t+(t*t<x)
def root16(x):
    for _ in range(4):x=isqrt(x)
    return x
for d in (1,2,3):
    z=4**(8*d)+1; n=3*z*z; mu=3*z; B=4**d
    assert B**16<=n<(4*B)**16
    raws=[]; Q=[[0]*B for _ in range(B)]
    for e in range(1,d+1):
        s=4**e
        for l in range(0,B,s):
            a,b,c=[[0]*l+[v[(i*4)//s] for i in range(s)]+[0]*(B-l-s) for v in ([1,-1,-1,1],[1,-3,3,-1],[3,1,-1,-3])]
            raws.extend(((a,s,1),(b,5*s,1),(c,5*s,0)))
            for j in range(l,l+s):
                for i in range(l,l+s):Q[j][i]+=(B//s)*(a[j]*b[i]-b[j]*a[i])
    assert all(sum(row)==0 and sum(i*x for i,x in enumerate(row))==0 and row[j]==0 for j,row in enumerate(Q))
    assert all(Q[j][i]==-Q[i][j] for j in range(B) for i in range(B))
    assert sum(Q[j][i] for j in range(B) for i in range(j))==B*B*d//4
    for m in (mu-root16(n**5),mu-2,mu-1,mu,mu+1,mu+2,mu+root16(n**5)):
        k,r=divmod(m,B); amp=isqrt(k//(5*B)); eta=5*B*amp*amp; assert eta<=k
        Y=[[amp*x for x in row] for row in Q]; vs=[F(k-eta if selected else k,norm) for _,norm,selected in raws]; T=[ceil_sqrt(x) for x in vs]
        for i in range(B):
            assert sum(Y[j][i] for j in range(B))==sum(j*Y[j][i] for j in range(B))==0
            for l in range(B):
                cov=F(sum(Y[j][i]*Y[j][l] for j in range(B)),B)+sum(v*a[i]*a[l] for (a,_,_),v in zip(raws,vs))+F(r,B)*(int(i==l)-F(1,B))
                assert cov==F(m,B)*(int(i==l)-F(1,B))
        lo=[k+min(row[i] for row in Y)-sum(t*abs(a[i]) for (a,_,_),t in zip(raws,T)) for i in range(B)]
        assert min(lo)>0
        t=isqrt((3*(n-m-1))//(B*B-1))//2*2; V=F(n-m)-F(t*t*(B*B-1),3); assert V>=1
        p=(n-m)%2; W=ceil_sqrt(V); W+=(W-p)%2
        assert W>=p and W*W>=V and t*(B-1)+W<=n-m
        assert F(t*t*(B*B-1),3)+V==n-m
        for j in range(B):
            x=t*(B-1-2*j); rank_min=F(m-x-W+1,2); rank_max=F(m-x+W+1,2); assert rank_min.denominator==rank_max.denominator==1
            def bounds(h):
                hp=sum(t*abs(sum(a[:h])) for (a,_,_),t in zip(raws,T)); base=k*h+sum(Y[j][:h]); return base-hp+(r if h==B else 0),base+hp+(r if h>0 else 0)
            assert rank_min>bounds(j)[1] and rank_max<=bounds(j+1)[0],(d,m,j,rank_min,rank_max,bounds(j),bounds(j+1))
    print('PASS',d,'B',B,'n',n,'7 typical counts','all covariance entries',7*B*B,'all target bins',7*B,flush=True)


