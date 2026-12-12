"""Arithmetic and integer ledger for the nine-center unsupported-site proof."""
from fractions import Fraction as F

D, m = F(59,50), F(21,100)
# 2 cos(pi/8) = sqrt(2+sqrt(2)).
assert 0 < (1+1/D)**2 - 2 and ((1+1/D)**2 - 2)**2 < 2
assert D**2 > F(4,3)
assert 4*(D-1)**2 < 3*m*m
assert (D+m)**2 < 3 and D*(D-1) < 1
assert F(101,100)**2 * (1-m*m/4) > 1
q=F(4,3)*(D-1)*(F(101,100)**2*D+F(202,100)+1/D)
assert q<1
assert m/2 < F(1,9) and 1-m*m/4>F(99,100)**2
assert F(7,10)**2<F(1,2)
x=F(7,10)*(1-m*m/2+F(99,100)*m)-m
assert 2*x > F(122,100) > D
print("short-turn squared quotient bound",q,"flank lower bound",x)

def parts(n, low=2):
    if not n:
        yield ()
    for k in range(low,n+1):
        for tail in parts(n-k,k):
            yield (k,)+tail

def ledger(p,cycle=False):
    k=0 if cycle else len(p)
    s=9-2*k
    if k<=2:
        assert sum(n//2 for n in p)==4
    loss=2*k-p.count(3)
    assert sum(p)==9
    best=-1
    for h in range(p.count(3)+1):
        for u in range(s+1):
            for r in range(min(2,9-s)+1):
                if r==2 and 4 not in p:
                    continue
                if not h:
                    a=min(9,13-u)
                    if r==2 and k<=2:
                        assert p==(4,5)
                        a=min(a,7 if u==5 else 8)
                    best=max(best,h+u+r+a)
                    continue
                # No hull minimum flank occupied.
                if h==1:
                    assert loss>=3
                    best=max(best,h+u+r+7)
                # Some hull minimum flank occupied.
                if u<=h:
                    a=6 if h==3 and u else 9
                    best=max(best,h+u+r+a)
    assert best<=14
    print("cycle" if cycle else "paths",p,"H and Y upper",best)
for p in parts(9):
    ledger(p)
ledger((9,),True)
