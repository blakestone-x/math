"""Exact finite diagnostics for acceptable pairs. Run: python3 verify.py."""
from fractions import Fraction as F
from functools import lru_cache
from itertools import product


@lru_cache(None)
def shapes(m):
    """All symmetric lower subsets of an m*m grid, by row lengths.
    With first row k>0 symmetry forces first column k. Delete row and
    column 1, leaving an arbitrary symmetric lower set of size k-1.
    """
    out = [(0,)*m]
    for k in range(1,m+1):
        out.extend((k,)+tuple(t+1 for t in sub)+(0,)*(m-k)
                   for sub in shapes(k-1))
    assert len(set(out)) == len(out) == 2**m
    return out


def check(row,verbose=False):
    m = len(row)
    assert all((j<row[i])==(i<row[j]) for i,j in product(range(m),repeat=2))
    # Online: try taking the first member from each viable rank prefix.
    cost = [F(m,r) for r in row if r]
    V = min((m+sum(cost[:i]))/i for i in range(1,len(cost)+1))
    assert sum(max(0,V-z) for z in cost) == m
    if verbose:
        # Independently allow every nonempty viable acceptance subset.
        assert V == min((m+sum(y for y,a in zip(cost,mask) if a))/sum(mask)
                        for mask in product((0,1),repeat=len(cost)) if any(mask))
    # Recall: state is smallest rank so far. Success absorbs immediately;
    # a better but noncompleting rank takes the chain to an earlier state.
    waiting = []
    for i,partners in enumerate(row):
        waiting.append((m+sum(waiting[partners:],F(0)))/max(i,partners))
    M = 1+sum(waiting)/m
    assert M<=V
    k = sum(i<r for i,r in enumerate(row))
    assert M == F(m,k)+sum(F(m,r*r) for r in row[:k])
    assert (22*V-13*M)**2 < 125*M**2   # strict since rational
    # Integrate the two constant-average pieces after rescaling by V.
    a = F(k,m)*V
    assert 1<a<=2
    first,other,dual = F(0),F(0),F(0)
    for i,r in enumerate(row[:k]):
        x,y = i*V/m,(i+1)*V/m
        h = m/(V*r)
        first += max(0,min(1,y)-x)*h
        if y>1:
            lo=max(F(1),x)
            other += (y-lo)*h
            dual += (1/lo-1/y)/h
    d = a-1
    u,w = first,other/d
    b = d/(a*w)-d*w
    assert first+other == dual
    assert 0<b<=u<=w<=1/a
    assert M/V>=1/a+u*u+d*w*w>=1/a+b*b+d*w*w
    return V/M


# Q[r] with r^2+r=1. A pair (a,b) means a+b*r.
def add(x,y):
    return x[0]+y[0],x[1]+y[1]


def mul(x,y):
    a,b=x
    c,d=y
    return a*c+b*d,a*d+b*c-b*d


def algebra():
    r=(0,1)
    one=(1,0)
    phi=(1,1)
    r2=mul(r,r)
    r3=mul(r2,r)
    v=mul(mul(phi,phi),phi)
    assert add(r2,r)==one and mul(r3,v)==one
    # At the three-cost extremizer the Bellman integral (4) is one:
    # first unit has reciprocal r^3, next phi-1 units reciprocal r.
    assert add(add(one,mul((-1,0),r3)),mul(r,r2))==one
    # M/V = 1/a + u^2 + d w^2.
    gap0=add(add(r,mul(r3,r3)),r3)
    assert gap0==(4,-5)
    ratio=(F(9,11),F(5,11))
    assert mul(ratio,gap0)==one
    # Check coefficients of (t-r)^2(t+2r-1).
    c=(-1,2)
    assert mul(c,r2)==add(one,mul((-1,0),gap0))
    assert add(r2,mul((0,-2),c))==add(one,mul((-1,0),gap0))
    assert add(c,(0,-2))==(-1,0)
    # Rational cutoffs illustrate the strict interval for (1).
    x=F(10991063585,10**10)
    assert (22*x-13)**2<125<(22*(x+F(1,10**10))-13)**2
    bands=[(5,10),(40,45),(70,75)]
    for i,j in product(range(3),repeat=2):
        ok = min(i,j)==0 or i==j==1
        assert (bands[i][1]+bands[j][1]<=100) == ok
        assert (bands[i][0]+bands[j][0]<=100) == ok
    print("golden-ratio identities and all nine interval pairings passed")


if __name__=="__main__":
    if not __debug__:
        raise SystemExit("assertions must be enabled")
    count = 0
    for m in range(1,13):
        for row in shapes(m)[1:]:
            check(row,m<=7)
            count += 1
    print("nonempty symmetric grid rules through 12 ranks:",count)
    algebra()
    # Rational extremal approximants with a rational a close to phi:
    # exact means M,V from (3),(5), not floating point.
    for i in range(1,1001):
        d=F(1,2)+F(i,4000)
        a=1+d
        v=a/(d*d)
        h1,h2=1/v,1/a
        assert h1+d*h2==d/(a*h2)
        assert 1/a+h1*h1+d*h2*h2==(1+2*d+d**4)/(1+d)**2
    print("stability-family identities:",1000)
    print("finite exact diagnostics passed")
