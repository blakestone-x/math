"""Exact small checks independent of the limiting argument."""
from math import factorial as fac, comb
from fractions import Fraction as F
from itertools import permutations
from collections import Counter
from functools import cache

@cache
def S(j,t):
    if j==0 or t==0:
        return int(j==t)
    return t*S(j-1,t)+S(j-1,t-1)

def check(r,b):
    n=r*b
    v=[2*(i//b)+1-r for i in range(n)]
    T=Counter()
    C=Counter()
    for order in permutations(range(n)):
        h=0
        history=[]
        for a in order:
            history.append(h)
            h+=v[a]
        assert h==0
        T[history.count(max(history))]+=1
        seen=set()
        j=0
        for i in range(n):
            if i not in seen:
                j+=1
                h=0
                while i not in seen:
                    seen.add(i)
                    h+=v[i]
                    i=order[i]
                if h!=0:
                    break
        else:
            C[j]+=1
    for t in range(1,n+1):
        assert T[t]==n*fac(t-1)*sum((-1)**(j-t)*S(j,t)*C[j] for j in range(t,n+1))
    assert sum(t*T[t] for t in T)==n*sum(C.values())
    return fac(n)

cases=[(r,b) for r in range(2,9) for b in range(1,9//r+1) if r*b<=8]
print('Cycle inversion and mean by literal labeled permutations:',len(cases),'decks,',sum(check(r,b) for r,b in cases),'orders: PASS')

# Independent exact occupancy check: sample a distinct subset of zero letters
# among singleton requests by counting ordered injections.
trials=0
for b in range(1,13):
    for eps in (0,1):
        C=F(7,3) # symbolic identity tested at a rational input, NOT a limiting value
        for m in range(1,9):
            coef=sum(F(comb(b,a)*eps**a,b**a*fac(m-a))*(C-eps)**(m-a) for a in range(m+1))
            direct=sum(comb(m,a)*F(len(list(permutations(range(b*eps),a))),b**a)*(C-eps)**(m-a)
                       for a in range(min(m,3)+1)) if m<=3 else sum(
                       comb(m,a)*F(fac(b*eps)//fac(b*eps-a),b**a)*(C-eps)**(m-a)
                       for a in range(min(m,b*eps)+1))
            assert coef*fac(m)==direct
            if m==2:
                assert direct==C**2-F(eps,b)
            trials+=1
print('Singleton occupancy factors and triple-tie correction:',trials,'coefficient checks: PASS')
