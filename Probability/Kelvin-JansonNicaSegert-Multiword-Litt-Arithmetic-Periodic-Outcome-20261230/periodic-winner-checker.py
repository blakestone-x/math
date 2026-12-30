from math import comb
from collections import defaultdict
g=(-1,-1,1,-1,1,1,1,-1)
dp={(v,0):1 for v in range(4)}
checks=0
for N in range(1,121):
    out=defaultdict(int)
    for (v,s),cnt in dp.items():
        for a in (0,1):
            out[(2*v+a)%4,s+g[2*v+a]]+=cnt
    dp=out
    hist=defaultdict(int)
    for (v,s),cnt in dp.items(): hist[s]+=cnt
    assert sum(hist.values())==2**(N+2)
    # twice signed polynomial: A^(N+1)/z - B^(N+1)/z + 4 A^N + 4 z A^(N-1)
    rhs=defaultdict(int)
    for j in range(N+2):
        rhs[2*j-N-2]+=(1-(-1)**j)*comb(N+1,j)
    for j in range(N+1): rhs[2*j-N]+=4*comb(N,j)
    for j in range(N): rhs[2*j-N+2]+=4*comb(N-1,j)
    for s in set(hist)|set(rhs):
        assert 2*hist[s]==rhs[s]; checks+=1
    delta=sum(cnt*((s>0)-(s<0)) for s,cnt in hist.items())
    m=N//2
    if N%2:
        expected=2*comb(2*m,m) if m%2 else -2*m*comb(2*m,m)//(m+1)
    else:
        expected=(1+(-1)**m)*comb(2*m,m)//(2*(m+1))
    assert delta==expected
print(dict(horizons=120, coefficient_checks=checks, final_total=sum(hist.values())))
