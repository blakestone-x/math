"""Finite consistency checks only; no packages or network needed."""
from fractions import Fraction as F
from functools import cache
from itertools import product
from math import comb, factorial as fac, prod

# Initial data including empty words from A147681, A147682, A147684.
known = {
    1: [1,1,1,3,7,35,139,1001,5701,53109,402985,4605271,43665667,589809987,6735960079],
    2: [1,1,2,30,403,18720,746192,71892912,5873837638,951265850580],
    3: [1,1,5,420,40350,19369350,9212531290,13126885205000],
}

def check(r, b, do_cycles):
    N = r*b
    def weight(v):
        return sum((2*i+1-r)*x for i,x in enumerate(v))

    @cache
    def weak(v):  # remove last letter
        if not any(v):
            return 1
        if weight(v)>0:
            return 0
        return sum(weak(v[:i]+(x-1,)+v[i+1:]) for i,x in enumerate(v) if x)

    @cache
    def cycles(v): # classify cycle containing first live label
        if not any(v):
            return (1,)
        i = next(i for i,x in enumerate(v) if x)
        ways = [0]*(sum(v)+1)
        for w in product(*(range(int(h==i),x+1) for h,x in enumerate(v))):
            if weight(w):
                continue
            coeff = fac(sum(w)-1)*prod(comb(x-(h==i),y-(h==i)) for h,(x,y) in enumerate(zip(v,w)))
            for j,c in enumerate(cycles(tuple(x-y for x,y in zip(v,w)))):
                ways[j+1] += c*coeff
        return tuple(ways)

    deck=(b,)*r
    a=weak(deck)
    if b in known and r<len(known[b]):
        assert a==known[b][r]
    if not do_cycles:
        return
    C=cycles(deck)
    assert sum(C)==a*fac(b)**r and C[1]==fac(N-1)
    # Independent subset-sum DP for R2, treating copies as distinct
    counts={(0,0):1}
    for x in range(1-r,r,2):
        for _ in range(b):
            for (k,s),num in list(counts.items()):
                counts[k+1,s+x]=counts.get((k+1,s+x),0)+num
    R2=sum(F(counts.get((k,0),0),comb(N,k)*k) for k in range(1,N))
    assert R2==F(C[2],fac(N-1))

for b,limit in [(1,14),(2,9),(3,7),(4,5),(5,4)]:
    for r in range(2,limit+1):
        check(r,b,(b+1)**r<=4096)
print('Exact weak-word DP: 34 decks, including 27 published values; cycle/R2 checks on decks with <=4096 submultisets: PASS')

def d(k):
    if k==1:
        return F(1)
    return F(sum((-1)**i*comb(k,i)*(k-2*i)**(k-1) for i in range(k//2+1)),
             2**(k-1)*fac(k-1))

assert [d(k) for k in range(1,5)]==[1,1,F(3,4),F(2,3)]
for k in range(2,11):
    for r in range(2,30):
        if k*(r+1)%2:
            continue
        # iid exact central coefficient by direct convolution
        p=[1]
        for _ in range(k):
            out=[0]*(len(p)+r-1)
            for i,x in enumerate(p):
                for j in range(r):
                    out[i+j]+=x
            p=out
        assert abs(F(p[len(p)//2],r**(k-1))-d(k))<=F(2*k,r)
print('Midpoint local estimate, k=2..10, r=2..29, admissible parities: PASS')
C1=C0=F(0)
for k in range(1,257):
    x=d(k)/k
    assert x>0
    C1+=x
    if k%2==0:
        C0+=x
assert C1-C0>1
print('Partial sums ONLY through k=256: odd %.9f, even %.9f, gap %.9f'%(C1,C0,C1-C0))
