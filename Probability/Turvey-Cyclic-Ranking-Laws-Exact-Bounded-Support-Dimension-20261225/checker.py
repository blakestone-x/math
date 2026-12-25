from itertools import permutations
from math import factorial,comb
from random import Random
PRIME=1000000007
def verify(n):
    words=[w for k in range(1,n+1) for w in permutations(range(n),k)]
    idx={w:j for j,w in enumerate(words)}
    size=len(words)
    D=n+sum(comb(n,k)*factorial(k-1) for k in range(2,n+1))
    prepend={i:[(j,idx[(i,)+w],idx[w+(i,)]) for j,w in enumerate(words) if i not in w] for i in range(n)}
    def col(prefix,weights,i):
        v=[0]*size;v[idx[i,]]=1
        for a,t in zip(reversed(prefix),reversed(weights)):
            # entries not containing a unchanged, so in-place valid
            for p,l,r in prepend[a]:
                if v[p]:
                    v[l]=(v[l]+t*v[p])%PRIME
                    v[r]=(v[r]-t*v[p])%PRIME
        return v
    def insert(v,B):
        for p,u in B.items():
            if v[p]:
                c=v[p]
                for j in range(p,size): v[j]=(v[j]-c*u[j])%PRIME
        for p,c in enumerate(v):
            if c:
                inv=pow(c,PRIME-2,PRIME)
                B[p]=[(a*inv)%PRIME for a in v]
                return True
        return False
    rng=Random(20261225+n)
    W=[j%n for j in range(D)]
    t=[rng.randrange(1,PRIME) for _ in W]
    B={}
    for j,i in enumerate(W):
        assert insert(col(W[:j],t[:j],i),B), (n,j+1)
    assert len(B)==D
    print("n=%d: every cyclic prefix 1..%d has full exact modular rank; counts=%s"%(n,D,[W.count(i) for i in range(n)]),flush=True)
for n in range(2,7):verify(n)
