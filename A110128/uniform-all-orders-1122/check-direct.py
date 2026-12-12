"""Direct disjoint rod DP versus literal permutations, and a second-order smoke check."""
from itertools import permutations
from collections import defaultdict, Counter
from functools import lru_cache
from fractions import Fraction as F
from math import prod, factorial
from importlib.machinery import SourceFileLoader
import math
P=SourceFileLoader('order2','second-order.py').load_module()

@lru_cache(None)
def path(N,K):
    if N<=1:return {():1}
    ret=Counter(path(N-1,K))
    for l in range(1,min(N-1,K)+1):
        for p,v in path(N-l-1,K-l).items():ret[tuple(sorted(p+(l,)))]+=v
    return ret
def placements(n,r,K):
    ret={():1}
    for j in range(r):
        d=defaultdict(int)
        for p,v in ret.items():
            for q,w in path((n-1-j)//r+1,K).items():
                if sum(p)+sum(q)<=K:d[tuple(sorted(p+q))]+=v*w
        ret=d
    return ret
def exact(n,r,s,u,v,K):
    A,B=placements(n,r,K), placements(n,s,K)
    res=F(0)
    for p,W in A.items():
        X=B.get(p,0)
        if X:
            assert sum(p)+len(p)<=n
            res+=F(W*X*prod(factorial(val) for val in Counter(p).values()),
                   prod(n-j for j in range(sum(p)+len(p))))*prod(u**l+v**l for l in p)
    return res

def literals():
    N=0
    for n in range(2,8):
        T={(r,s):Counter() for r in range(1,n) for s in range(1,n)}
        for z in permutations(range(n)):
            for r in range(1,n):
                C=Counter(z[i+r]-z[i] for i in range(n-r))
                for s in range(1,n):T[r,s][C[s],C[-s]]+=1
        for (r,s),C in T.items():
            for u,v in [(F(1,3),F(-1,4)),(F(-1),F(0)),(F(0),F(-1)),(F(-1),F(-1))]:
                res=sum(w*(1+u)**p*(1+v)**q for (p,q),w in C.items())/factorial(n)
                assert exact(n,r,s,u,v,n-1)==res
                N+=1
    print('PASS',N,'exact signed PGF evaluations against full permutation enumeration')

def numerical():
    u,v=F(3,25),F(-2,25)
    # This is a numerical smoke test, not the uniform remainder proof.
    for rat,sat in [(F(1,3),F(1,3)),(F(1,2),F(1,2)),(F(17,50),F(6,25)),(F(1,4),F(69,100)),(F(97,100),F(11,25))]:
        errs=[]
        for n in [60,120,240]:
            r,s=round(n*rat),round(n*sat)
            ab=[max(F(0),1-F(j*z,n)) for z,j in [(r,1),(s,1),(r,2),(s,2),(r,3),(s,3)]]
            ev=dict(zip([P.a,P.b,P.c,P.d,P.e,P.g,P.f,P.p,P.q],ab+[u+v,u*u+v*v,u**3+v**3]))
            x=math.exp(float(ab[0]*ab[1]*(u+v)*F(n,n-1)))
            t1,t2=float(P.J1.subs(ev)),float(P.J2.subs(ev))
            app=x*(1+t1/n+t2/n**2)
            val=exact(n,r,s,u,v,14)
            assert abs(val-exact(n,r,s,u,v,12))<F(1,10**15)
            errs.append((n,round(n**3*(float(val)-app),8)))
        print('gap ratios',rat,sat,'scaled numerical errors',errs)
        assert max(abs(e) for _,e in errs)<1

literals()
numerical()
