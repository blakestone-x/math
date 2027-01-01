# Exact non-proof diagnostic for the pendant gadget and negative-pole formula.
from fractions import Fraction as F
from functools import lru_cache
from itertools import permutations, combinations
from math import factorial
import random

def exact_cover(S,m):
    return sum(len(set().union(*X))==m for X in combinations(S,m//3))

def oracle(S,m,q):
    n=len(S);N=n+m*(q+1);pred=[0]*N
    for u in range(m):
        i=n+u*(q+1); x=i+1
        pred[i]=(1<<x)|sum(1<<j for j,s in enumerate(S) if u in s)
        for k in range(q-1): pred[x+1+k]=1<<x
    full=(1<<N)-1
    @lru_cache(None)
    def count(mask):
        if mask==full:return 1
        return sum(count(mask|(1<<i)) for i in range(N)
                   if not (mask>>i)&1 and pred[i]&mask==pred[i])
    return count(0),N

def terms(S,m,t=None):
    h=m//3;res=F(0);n=len(S)
    for perm in permutations(S):
        union=0;prefix=[]
        for s in perm:
            union|=sum(1<<u for u in s);prefix.append(union)
        for J in range(1<<m):
            c=[(v&J).bit_count() for v in prefix]
            d=[v.bit_count()-c[i] for i,v in enumerate(prefix)]
            if t is not None:
                val=(-F(1,t))**J.bit_count()
                for i in range(n):val/=i+1+t*c[i]+d[i]
                res+=val
            else:
                den=[F(i+1)+F(-1,3)*c[i]+d[i] for i in range(n)]
                if sum(x==0 for x in den)!=h:continue
                val=F(3)**(h+J.bit_count()-m)
                for i,x in enumerate(den):val/=c[i] if x==0 else x
                res+=val
    return res

rng=random.Random(20270101)
cases=[([{0,1,2}],3),([{0,1,2},{3,4,5}],6),
       ([{0,1,2},{0,3,4},{1,3,5}],6),
       ([{0,1,2},{0,1,3},{2,4,5},{3,4,5}],6)]
all6=list(map(set,combinations(range(6),3)))
for _ in range(36):
    S=rng.sample(all6,rng.randrange(3,6))
    if set().union(*S)==set(range(6)):cases.append((S,6))
# Pole algebra holds for arbitrary triple systems; planar restriction is only
# needed in the complexity reduction, not in the identities tested here.
for S,m in cases:
    expected=exact_cover(S,m)
    assert terms(S,m)==expected,(S,m,terms(S,m),expected)
for S,m in cases[:6]:
    for q in (1,2):
        e,N=oracle(S,m,q)
        assert terms(S,m,q+1)==F(e*q**m,factorial(N)),(S,m,q,e)
print({'pole_cases':len(cases),'direct_oracle_queries':12,'result':'PASS'})
# Expected: {'pole_cases': 25, 'direct_oracle_queries': 12, 'result': 'PASS'}
