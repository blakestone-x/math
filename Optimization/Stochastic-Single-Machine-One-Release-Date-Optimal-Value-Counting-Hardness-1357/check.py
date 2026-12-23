from functools import lru_cache
from itertools import product
seed=0x1357abcd
def rng(k):
    global seed
    seed=(1664525*seed+1013904223)%(2**32)
    return seed%k

def check(a,R,B):
    n=len(a)
    @lru_cache(None)
    def V(M,L,t):
        b=M.bit_count(); h=b+L
        if h==0:return 0
        C=[]
        for i,ai in enumerate(a):
            if M>>i&1:
                N=M^(1<<i); p,q=1,1+ai
                C.append(h*(p+q)*(1<<(b-1))+V(N,L,t+p)+V(N,L,t+q))
        if L:
            if t>=R:C.append(h*B*(1<<b)+V(M,0,t+B))
            else:C.append(h*(R-t)*(1<<b)+V(M,1,R))
        return min(C)
    explicit=0
    order=sorted(range(n),key=lambda i:a[i])
    for z in product((0,1),repeat=n):
        t=0; cost=0
        for i in order:
            t+=1+a[i]*z[i]
            cost+=t
        explicit+=cost+max(R,t)+B
    assert V((1<<n)-1,1,0)==explicit,(a,R,B)
    return V.cache_info().currsize

states=0
for n in range(1,7):
    for _ in range(120):
        a=[1+rng(9) for _ in range(n)]
        B=1+n+sum(a)
        R=rng(2*B+1)
        states+=check(a,R,B)
print('PASS: 720 exact comparisons;',states,'cached Bellman states')
