from pinskyup_state_r4 import merge,state,transition
from itertools import product
from functools import lru_cache
@lru_cache(None)
def perms(n):
    if n==0:return ((),)
    return tuple(tuple(v+len(R) for v in L)+(n,)+R for k in range(n) for L in perms(k) for R in perms(n-1-k))
def brute(w,p):
    if not p:return ()
    l=len(w);ans=[]
    for a in range(l):
        # All possible lengths at each final index; independent from Catalan split.
        dp=[{0} for _ in p]
        for j in range(len(p)):
            for i in range(j):
                sign='U' if p[i]<p[j] else 'D'
                for k in dp[i]:
                    if w[(a+k)%l]==sign:dp[j].add(k+1)
        ans.append(max(map(max,dp)))
    return tuple(ans)
tests=0
for l in range(2,6):
    for w in map(''.join,product('UD',repeat=l)):
        if len(set(w))==1:continue
        for n in range(1,8):
            for P in perms(n):
                L=P[:P.index(n)];R=P[P.index(n)+1:]
                X,Y=brute(w,L),brute(w,R)
                Z=brute(w,P);assert merge(w,X,Y)==Z
                s,d=transition(w,state(w,X),state(w,Y))
                assert s==state(w,Z) and d==max(Z)-max(X,default=0)-max(Y,default=0)
                tests+=1
print('Independent subsequence DP vs exact Catalan state recurrence:',tests,'PASS')
