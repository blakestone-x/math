from fractions import Fraction as F
from functools import lru_cache
from itertools import product
from math import floor,ceil

def parts(B,q,m=1):
    if q==0:
        if B==0: yield ()
        return
    for a in range(m,B//q+1,2):
        for v in parts(B-a,q-1,a):yield (a,)+v

def formbind(s,v):
    B=sum(v);n=s+B;t=v.count(1)
    if t:return min(F(s,t),F(n-t,B))
    return 1+F(s,B-v[0])

def realbind(s,v):
    # Direct per-block counts of selected vertices. This computes the
    # literal open-neighborhood size for every possible cardinal pattern.
    B=sum(v);N=s+B
    out=F(N-1)
    for ks in product(*(range(a+1) for a in v)):
        k=sum(ks)
        if not k:continue
        size=s+sum((a if j>=2 else a-1 if j==1 else 0)
                   for a,j in zip(v,ks))
        if size<N:out=min(out,F(size,k))
    return out

def catalogue(s,B,q,b):
    if B<q:return []
    if B==q:return [(1,)*q] if F(s,q)>=b else []
    out=[]
    t=min(q-1,floor(F(s)/b) if b<=1 else floor(s+B-b*B))
    if t>=1 and B>=3*q-2*t:
        out.append((1,)*t+(3,)*(q-t-1)+(B-t-3*(q-t-1),))
    m=3
    if b>1:
        m=max(m,ceil(B-F(s)/(b-1)))
        if m%2==0:m+=1
    if B>=q*m:out.append((m,)*(q-1)+(B-(q-1)*m,))
    return out

def edge(s,v):
    B=sum(v)
    return s*(s-1)//2+s*B+sum(a*(a-1)//2 for a in v)

@lru_cache(None)
def root(s,v,alpha):
    # Exact rational isolating interval for Perron root: strictly monotone
    # secular function on interval above all poles. All comparisons integer/rational.
    B=sum(v);n=s+B;beta=1-alpha
    poles=[alpha*s+a-1 for a in v]
    low=max(poles);high=F(n-1)
    def sign(z):
        return z-alpha*(n-1)-beta*(s-1)-beta*beta*s*sum(F(a)/(z-p) for a,p in zip(v,poles))
    assert high>low and sign(high)>=0
    for k in range(38):
        mid=(low+high)/2
        if sign(mid)>0: high=mid
        else: low=mid
    return low,high

alphas=[F(0),F(1,4),F(1,2),F(3,4),F(9,10)]
cntB=cntP=cntE=cntR=0
for n in range(4,19):
    for s in range(1,n):
        B=n-s
        for q in range(s+2,B+1):
            if (B-q)%2:continue
            vs=list(parts(B,q))
            assert vs
            rates=set([F(1,4),F(1,2),F(1),F(6,5),F(4,3)])|{formbind(s,v) for v in vs}
            for v in vs:
                assert formbind(s,v)==realbind(s,v),(s,v)
                cntB+=1
            for b in sorted(rates):
                good=[v for v in vs if formbind(s,v)>=b]
                cs=catalogue(s,B,q,b)
                assert bool(good)==bool(cs)
                assert all(v in good for v in cs)
                cntP+=1
                if not good:continue
                maxe=max(edge(s,v) for v in good)
                assert maxe==max(edge(s,v) for v in cs)
                assert all(v in cs for v in good if edge(s,v)==maxe)
                cntE+=1
                for alpha in alphas:
                    best_lower=max(root(s,v,alpha)[0] for v in cs)
                    for v in good:
                        if v in cs:continue
                        assert root(s,v,alpha)[1] < best_lower,(s,v,b,alpha,cs)
                        cntR+=1
print('literal binding cardinal patterns',cntB,'threshold catalogues',cntP,'edge maxima',cntE,'strict rational spectral compressions',cntR)
cntEnd=cntPhase=0
for n in range(8,53):
    for d in range(n%2,n,2):
        if n<3*d+8:continue
        N=n-3*d-3;S=(N-3)//2
        def g(s):return (1,)*s+(3,)*(d+1)+(N-2*s,)
        e1,eS=edge(1,g(1)),edge(S,g(S))
        assert 4*(eS-e1)==(S-1)*(15*d+14-n)
        cntPhase+=1
        if S<=2:continue
        for alpha in alphas:
            lower=max(root(1,g(1),alpha)[0],root(S,g(S),alpha)[0])
            for s in range(2,S):
                assert root(s,g(s),alpha)[1]<lower,(n,d,s,alpha)
                cntEnd+=1
print('edge phase checks',cntPhase,'strict exact endpoint spectral checks',cntEnd)
print('PASS')
