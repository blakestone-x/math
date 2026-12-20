"""Exact identities and synthetic intervals for the minimax result in scan.md."""
from math import factorial as f, comb, gamma, pi
from fractions import Fraction as F
from itertools import combinations
import numpy as np
def conv(k,r):
    return F(f(2*k),f(k)**4)*sum(comb(k,j)*r**(k-j)*(1-r)**(2*k+j)*F(f(k+j),2**j*f(2*k+j)) for j in range(k+1))
def square(k,r):
    return f(k)*conv(k,r)/conv(1,r)**k
def b(D,k):
    d=D-1
    return (2.**(-d*k)/(k+1))*gamma(d/2+1)*gamma(k*D/2+1)/gamma(d/2+k*D/2+1)
def lor(D,k):
    d=D-1
    def C(j):return gamma(D*(j+1))*pi**(d/2)*gamma(D*j/2+1)/gamma(D*j/2+1+d/2)
    return f(k)*C(1)**k/C(k)/C(0)**(k-1)
assert square(2,F(0))==F(9,40)<F(8,35)<F(153,640)==square(2,F(1,2))
for D in range(2,10):
    for k in range(1,10):
        front=F(f(k)*f(D)**(k+1),f((k+1)*D))
        a=lor(D,k)
        assert abs(float(front)/b(D,k)/a-1)<1.e-12
        assert a<=(1+1.e-12)/f(k)**(D-1)
        if D>=3 and k>=2:assert a<1/f(k)**(D-1)
        assert front/F(f(D)**(k+1)*f(k)**D,f((k+1)*D))==F(1,f(k)**(D-1))
print('72 cap-window identities matched for each of the Lorentz cone and orthant')
print('D=3 square cone pair example:',square(2,F(0)),'< 8/35 <',square(2,F(1,2)))
# Generate orders and scan every sampled pair. The empirical maximum is biased
# upward by selection and does not obey the limiting population bound exactly.
def scan(before,m):
    u,v=np.where(before)
    best=0;count=0;mn=0
    for a,b0 in zip(u,v):
        idx=np.flatnonzero(before[a]&before[:,b0])
        n=len(idx)
        if n<m:continue
        p=before[np.ix_(idx,idx)].sum()/comb(n,2)
        if not count:
            assert sum(bool(before[i,j] or before[j,i]) for i,j in combinations(idx,2))==round(p*comb(n,2))
        count+=1
        if p>best:best=p;mn=n
    return count,best,mn
rng=np.random.default_rng(73417)
for model in ('Lorentz','orthant'):
    N=768
    if model=='Lorentz':
        t=rng.random((N*12,4))
        t[:,1:]-=.5
        x=t[np.sum(t[:,1:]**2,axis=1)<np.minimum(t[:,0],1-t[:,0])**2][:N]
        assert len(x)==N
        dt=x[None,:,0]-x[:,None,0]
        before=(dt>0)&(dt**2>np.sum((x[None,:,1:]-x[:,None,1:])**2,axis=2))
    else:
        x=rng.random((N,4))
        before=np.all(x[None,:,:]>x[:,None,:],axis=2)
    n,p,m=scan(before,40)
    assert n>0 and 0<p<=1
    print(model,'N',N,'full pair fraction',round(before.sum()/comb(N,2),6),'intervals with >=40',n,'raw maximum',round(p,6),'attained at count',m)
