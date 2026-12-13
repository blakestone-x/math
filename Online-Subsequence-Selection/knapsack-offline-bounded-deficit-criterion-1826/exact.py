"""Independent 1826 checks: iid packet-count compositions, exact atom Q as
a diagonal plus ordered within-packet pairs, primal fractional rewards by size DP.
Some grids intentionally use atoms of total ratio reward tied in one packet.
Finite laws here check identities, not asymptotic hypotheses.
"""
from fractions import Fraction as F
from itertools import product, combinations
from math import comb
from collections import Counter
from functools import lru_cache
C=Counter()
ratios=[F(1,8),F(1,2),F(3,4),F(1),F(3,2)]
# total packet reward one; the three offers have different reward weights.
rw=[F(1,6),F(1,3),F(1,2)]
p=[F(1,5),F(1,3),F(7,15)]
assert sum(p)==1
def bag(t):
    return tuple((r*ratios[i],r) for i,r in zip(t,rw))

@lru_cache(None)
def primal(offers):
    # Enumerate a candidate split item or no split. For the remainder,
    # use a direct attainable-size/reward DP with integer units 1/48 and 1/6.
    pairs=[(int(48*w),int(6*r)) for w,r in offers]
    assert all(w==F(x,48) and r==F(y,6) for (w,r),(x,y) in zip(offers,pairs))
    def dp(omit):
        a={0:0}
        for j,(x,y) in enumerate(pairs):
            if omit==j: continue
            for W,R in list(a.items()):
                v=W+x
                if v<=48 and a.get(v,-1)<R+y:a[v]=R+y
        return a
    ip=max(dp(None).values())
    pf=F(ip)
    for val in set(pairs):
        j=pairs.index(val);x,y=val
        for W,R in dp(j).items():
            if W+x>48:pf=max(pf,R+F((48-W)*y,x))
    C["primal offline cases"]+=1
    assert 0<=pf-ip<=6
    return F(ip,6),pf/6

def run(bags):
    C["packet laws"]+=1
    T=sorted({w/r for items in bags for w,r in items})
    def prefix(A,t):return sum((w for w,r in A if w/r<=t),F(0))
    def m(t):return sum((z*prefix(A,t) for z,A in zip(p,bags)),F(0))
    def y(v):return next(t for t in T if m(t)>=v)
    def tie(v,t):
        if v==0:return F(0)
        return min(F(1),max(F(0),(v-mprev[t])/(m(t)-mprev[t])))
    def Q(v):
        return sum((z*w*ww*tie(v,max(w/r,ww/rr)) for z,A in zip(p,bags)
                    for (w,r),(ww,rr) in product(A,A)),F(0))
    mprev={t:(m(T[i-1]) if i else F(0)) for i,t in enumerate(T)}
    ranks=[F(0)]
    for t in T:
        if t>1:continue
        lo,hi=mprev[t],m(t)
        ranks.extend([lo+(hi-lo)*x for x in (F(1,7),F(1,2),F(6,7),F(1))])
    if len(ranks)==1:return
    vals={}
    for v in ranks:
        Qv=Q(v); vals[v]=Qv
        Y=lambda A,k: sum((w for w,r in A if tie(v,w/r)>=k),F(0))
        marked=[(z/14,Y(A,F(j,14)))for z,A in zip(p,bags)for j in range(1,15)]
        assert sum(z*x for z,x in marked)==v
        assert sum(z*x*x for z,x in marked)==Qv
        assert Qv<=v*y(v)
        wrong=sum(z*sum((w*ww*(tie(v,max(w/r,ww/rr)) if i==j else tie(v,w/r)*tie(v,ww/rr))
                for i,(w,r) in enumerate(A)for j,(ww,rr) in enumerate(A)),F(0))for z,A in zip(p,bags))
        C["strict common-mark cross terms"]+=int(wrong<Qv)
        assert wrong<=Qv
    prices=sorted(set([F(0),F(1)]+[1/t for t in T]))
    bands=[(b-a,m(1/b),1/b) for a,b in zip(prices,prices[1:])]
    for v,w in combinations(ranks,2):
        assert 0<=vals[w]-vals[v]<=2*y(w)*(w-v)
        if v:
            assert sum(d for d,k,t in bands if t<1 and v<=k<w)==1/y(v)-1/y(w)
            C["inverse pair checks"]+=1
            C["decreasing A"]+=int(vals[w]*v<vals[v]*w)
    for n in (2,3,5):
        u=F(1,n)
        H=sum(d*min(1,n*k) for d,k,t in bands)
        if u<=m(1):
            assert H==n*sum(z*r*tie(u,w/r) for z,A in zip(p,bags) for w,r in A)
        ep=ef=F(0); dsum=F(0)
        for i in range(n+1):
            for j in range(n-i+1):
                k=n-i-j; wt=comb(n,i)*comb(n-i,j)*p[0]**i*p[1]**j*p[2]**k
                A=bags[0]*i+bags[1]*j+bags[2]*k
                ip,pf=primal(tuple(sorted(A)))
                ep+=wt*ip;ef+=wt*pf
                assert pf==sum(d*min(1,prefix(A,t)) for d,v,t in bands)
                dsum+=wt*sum(d*max(0,(prefix(A,t)-1)*(1 if v<=u else -1)) for d,v,t in bands)
        assert dsum==H-ef and 0<=ef-ep<=1
        C["price deficit identities"]+=1

for i,j in product(range(5),repeat=2):
    run((bag((i,i,j)),bag(((j+2)%5,i,(j+1)%5)),bag((j,j,j)) if i%2 else ()))
for a,b in sorted(C.items()):print(a,b)
assert min(C.values())>0
