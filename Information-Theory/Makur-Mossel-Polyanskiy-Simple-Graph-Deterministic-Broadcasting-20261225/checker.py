from itertools import permutations,product
from functools import lru_cache
from fractions import Fraction as Q
from random import Random
rng=Random(112625)
def gp(bits,y,num=1,den=7):
    d=len(bits); ans=0
    for fs in product((0,1),repeat=d):
        b=[x^e for x,e in zip(bits,fs)]
        # OR/AND variants at d=2, majority tie-to-first otherwise
        z=(any(b) if mode==0 else all(b)) if d==2 else (sum(b)*2>d or (sum(b)*2==d and b[0]))
        if z==y:ans+=num**sum(fs)*(den-num)**(d-sum(fs))
    return ans
def dp(n,d,fixed,x,y):
    full=(1<<n)-1
    @lru_cache(None)
    def rec(i,masks):
        if i==n:return (1,1)
        choices=[([fixed[i,j]] if (i,j) in fixed else range(n)) for j in range(d)]
        C=W=0
        for vs in product(*choices):
            if len(set(vs))<d or any(masks[j]>>v&1 for j,v in enumerate(vs)):continue
            c,w=rec(i+1,tuple(masks[j]|1<<v for j,v in enumerate(vs)))
            C+=c;W+=w*gp([x[v] for v in vs],y[i])
        return C,W
    return rec(0,(0,)*d)
def exhaustive(n,d,fixed,x,y):
    C=W=0
    for ps in product(tuple(permutations(range(n))),repeat=d):
        if any(ps[j][i]!=v for (i,j),v in fixed.items()):continue
        if any(len(set(ps[j][i] for j in range(d)))<d for i in range(n)):continue
        C+=1; w=1
        for i in range(n):w*=gp([x[ps[j][i]] for j in range(d)],y[i])
        W+=w
    return C,W
checks=0
for n,d in [(2,2),(3,2),(3,3),(4,2),(4,3)]:
    for _ in range(20):
        mode=rng.randrange(2); x=[rng.randrange(2) for _ in range(n)]; y=[rng.randrange(2) for _ in range(n)]
        # Some infeasible prefixes intentionally included
        fixed={(rng.randrange(n),rng.randrange(d)):rng.randrange(n) for k in range(rng.randrange(5))}
        a,b=dp(n,d,fixed,x,y),exhaustive(n,d,fixed,x,y)
        assert a==b,(n,d,fixed,a,b)
        # independently verify conditional expectation weighted average over one extra entry
        pos=next(((i,j) for i in range(n) for j in range(d) if (i,j) not in fixed),None)
        if pos:
            cc=ww=0
            for v in range(n):
                c,w=dp(n,d,dict(fixed)|{pos:v},x,y);cc+=c;ww+=w
            assert (cc,ww)==a
        checks+=1
print('PASS',checks,'exact count+weighted output DP cases and prefix conditional mean identities')
