from fractions import Fraction as F
from random import Random
from math import comb,isqrt,prod
from collections import defaultdict
rng=Random(1063)
S=10**12
Dsum=F(0)
for m in range(2,101):
    il=sum(S//((j+1)*(m*(j+1)-1)) for j in range(1,1001))
    ell=sum((F(2,(2*a+1)*(2*m-1)**(2*a+1)) for a in range(8)),F(0))
    Dsum+=F(il,S)*ell
z=F(1,3)
up=sum((2*z**(2*a+1)/(2*a+1) for a in range(8)),F(0))
up+=2*z**17/(17*(1-z*z))
assert up-Dsum<F(13,100)
def primes(k):
    return [p for p in range(2,k+1) if all(p%d for d in range(2,isqrt(p)+1))]
def val(a,p):
    v=0
    while a%p==0: a//=p;v+=1
    return v
def depth(k,p):
    a=0;q=1
    while q*p<=k:q*=p;a+=1
    return a
def vchoose(n,k,p):
    q=p;v=0
    while q<=n:
        v+=n//q-k//q-(n-k)//q;q*=p
    return v
def boxspec(k,r,p,M):
    s=k%p
    if s<=r:return None
    if s<=2*r:m,w=1,s-r
    else:
        w=r+1
        m=max([1]+[a for a in range(2,M+1) if p>=a*(p-s+2*r+2)])
    B=(p+m*w-1)//(m*w)
    return s,m,B
pairs=folds=rows=0
for k in [80,100,140,200,250,301,400,509,600,701,1000,1300]:
    ps=primes(k)
    for r in sorted({isqrt(k)+1,isqrt(k)+2,k//5}):
        if r>=k//2:continue
        D=k*comb(k-1,r)
        G=D**2*prod(p**depth(k,p) for p in ps if p<=r)
        ass=[]
        for p in ps:
            if p<=r:continue
            spec=boxspec(k,r,p,100)
            if spec is None:continue
            s,m,B=spec
            groups=defaultdict(list)
            for a in range(p):groups[B*((m*a)%p)//p].append(a)
            for xs in groups.values():
                for a in xs:
                    for b in xs:
                        assert (r+a-b)%p<s
                        pairs+=1
                        folds+=m>1
            xs=rng.choice(list(groups.values()))
            a,b=rng.choice(xs),rng.choice(xs)
            ass.append((p,(a-b)*pow(G,-1,p)%p))
        u=0;P=1
        for p,a in ass:
            u+=P*((a-u)*pow(P,-1,p)%p);P*=p
        if not u:u=P
        n=r+G*u
        assert n>=2*k
        # Exact Legendre; primes above k cancel no denominator factors.
        bad=set()
        for p in ps:
            v=vchoose(n,k,p)
            bad.update(i for i in range(k) if val(n-i,p)>v)
        assert bad=={r}, (k,r,bad)
        rows+=1
print("PASS rational .13",pairs,"same-box ordered pairs,",folds,"multi-fold,",rows,"exact rows")
