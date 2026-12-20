"""Finite checks for audit.md. Standard library only. No large-N assertions."""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations
from math import comb, prod, isclose

def weights(k):
    ns = list(range(k,2*k+1)) + [4*k]
    ls = {n:F(1,prod(n-m for m in ns if m!=n)) for n in ns}
    z = sum(v for v in ls.values() if v>0)
    return tuple({j:s*v/z for j,v in ls.items() if s*v>0} for s in (1,-1))

def falling(j,b):
    return prod(range(j-b+1,j+1))

def checks(k):
    a,b=weights(k); M=4*k
    assert max(a)==M and max(b)==2*k
    assert sum(a.values())==sum(b.values())==1
    for l in range(k+1):
        for t in range(l+1):
            vals=[sum(v*falling(j,t)*falling(M-j,l-t)/falling(M,l) for j,v in law.items()) for law in (a,b)]
            assert vals[0]==vals[1]
    p=sum(j*v for j,v in a.items())/M
    assert p>=F(1,4)
    least=min(v/comb(M,j) for law in (a,b) for j,v in law.items())
    for eps in (F(0),F(1,200),F(1,2),F(999,1000)):
        s=max(F(0),eps-(1-eps)*least/2)
        assert s<=eps<s+(1-s)*least
    if k==2:
        assert a=={3:F(24,25),8:F(1,25)}
        assert b=={2:F(2,5),4:F(3,5)}
        assert p==F(2,5) and least>F(1,200)
    return p,least

def marginal(law,k,colors):
    result=Counter()
    for j,v in law.items():
        subsets=comb(4*k,j)
        for chosen in combinations(range(4*k),j):
            result[tuple(c in chosen for c in colors)]+=v/subsets
    return result

if __name__=='__main__':
    for k in range(2,25):
        p,least=checks(k)
        if k in (2,4,8,16,24):
            print('probe budget',k,'pair strength',float(p),'smallest base branch mass',float(least))
    for k in (2,3,4):
        a,b=weights(k)
        for colors in (range(k), [0]*k, [0]+list(range(k-1))):
            assert marginal(a,k,colors)==marginal(b,k,colors)
        assert marginal(a,k,range(k+1))!=marginal(b,k,range(k+1))
    print('Direct subset enumeration passed including repeated colors.')
    for d in (3,4,8):
        alpha=.75
        m=4096
        def duration(beta,lo,hi):
            return (hi-lo)*sum((1+beta*alpha*(1-2*(lo+(hi-lo)*(i+.5)/m)))**(1/d)
                                 for i in range(m))/m
        def longest(lo,hi):
            return max(duration(j/4,lo,hi) for j in range(-4,5))
        ratio=(longest(0,.5)+longest(.5,1))/longest(0,1)
        exact=((1+alpha)**(1+1/d)-1)/(alpha*(1+1/d))
        assert ratio>1 and isclose(ratio,exact,rel_tol=1e-9)
        print('D',d,'sum of halves / whole, integrated and exact',round(ratio,10),round(exact,10))
    print('All finite obstruction checks passed.')
