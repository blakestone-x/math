#!/usr/bin/env python3
from functools import cache

def mex(*values):
    return next(k for k in range(3) if k not in values)

G = (1,1,2,0,1,2,1,0,0,2)
T = (2,2,0,1,2,1,0,2,2,1)
S = (0,0,1,1,0,0,0,1,1,0)
states=0
for n in range(3,31):
    @cache
    def brute(x,used):
        return mex(*(brute(y,used | (1<<y))
                     for y in ((x+1)%n,(x-2)%n) if not used & (1<<y)))
    assert brute(0,1)==G[n%10], (n,brute(0,1))
    if n>=5:
        assert brute(1, 1|2)==T[n%10],n
        z=n-2
        assert brute(z,1|(1<<z))==S[n%10],n
    states+=brute.cache_info().currsize
print('Direct original circular recurrence: n=3..30,',states,'distinct states; all start and n>=5 initial option values PASS')

for q in range(20):
    A=[0]*101;B=[0]*101
    A[1]=q%2
    B[1]=mex(0,*(((q-1)%2,) if q else ()))
    B[2]=mex(mex(A[1]))
    for m in range(3,101):
        A[m]=mex(B[m-2]); B[m]=mex(mex(A[m-1]),B[m-2])
    pa=(1,0,0,0,1) if q%2 else (0,0,0,1,1)
    pb=(1,1,0,0,2) if q%2 else (1,0,0,2,1)
    for m in range(1,101):
        assert A[m]==pa[(m-1)%5]
        want=2 if m==1 and q>0 and q%2==0 else pb[(m-1)%5]
        assert B[m]==want
print('Portal recurrences: q=0..19,m=1..100, 4000 values PASS')

prefixes=((1,0),(1,0),(0,1),(0,1),(1,1,1,0))
for r,prefix in enumerate(prefixes):
    for k,c in enumerate(prefix,1):
        targets=(0,1) if (k-1)%2 else (0,4)
        assert c==1-int((r-2*k-1)%5 in targets)
    for z in range(3):
        for c in reversed(prefix):
            z=mex(c,z)
        assert z==int(r in (2,3))
print('Ten-step exact residue tables and all 15 composition inputs PASS')
