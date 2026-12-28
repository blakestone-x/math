"""Exact finite tests for rare-digits.md. Use Python 3.10+ with assertions."""
from collections import defaultdict
from fractions import Fraction as F
from itertools import combinations, product
from math import gcd, prod


def order(a,p):
    assert a
    k=0
    while a%p==0:
        k+=1
        a//=p
    return k


def root(p):
    return next(i for i in range(1,p) if (i*i+1)%p==0)


def digit(a,b,p):
    i=root(p)
    q=p
    while (a+b*i)%q==0:
        i+=q*((-(1+i*i)//q)*pow(2*i,-1,p)%p)
        q*=p
        assert (i*i+1)%q==0
    return (a+b*i)//(q//p)%p


def rotations():
    primes=[5,13,17,29,37,41,53,61,73,89,97,101]
    shells=defaultdict(list)
    for a,b in product(range(-50,51),repeat=2):
        if a or b:
            shells[a*a+b*b].append((a,b,[digit(a,b,p) for p in primes]))
    count=ties=marked=0
    for radius, pts in shells.items():
        for (a,b,x),(c,d,y) in combinations(pts,2):
            u,v=a*c+b*d,a*d-b*c
            q=radius//gcd(radius,u,v)
            # Norm of (rotation-1) times denominator norm, as in §5
            num=(a-c)**2+(b-d)**2
            assert num*q%radius==0
            fixed=num*q//radius
            assert 0<fixed<=4*q
            joint=1
            for p,s,t in zip(primes,x,y):
                if s==t:
                    joint*=p
                    ties+=1
                    if q%p:
                        assert fixed%p==0
                    else:
                        marked+=1
            assert q*fixed%joint==0 and joint<=4*q*q
            count+=1
    assert marked
    print("Equal-norm pairs",count,"digit ties",ties,"at changed primes",marked)


def channels():
    n=0
    for p in [5,13,17,29]:
        buckets=defaultdict(list)
        for a,b in product(range(1,p),repeat=2):
            buckets[a*b%p].append(a)
        assert len(buckets)==p-1
        for values in buckets.values():
            assert sorted(values)==list(range(1,p))
            n+=len(values)
    print("Conditional unit checks",n)

def intersection():
    # Enumerate weighted success spaces. Quantify the exact diagonal term.
    tested=0
    for weights in [(1,1,1,1,1),(2,4,1,3,5),(1,7,9,6,2)]:
        mass={i:F(sum(w for j,w in enumerate(weights) if i&(1<<j)),sum(weights))
              for i in range(1<<len(weights))}
        for events in combinations(range(1,len(mass)),4):
            eta=min(mass[i] for i in events)
            if any(2*mass[i&j]>eta*eta for i,j in combinations(events,2)):
                continue
            z=sum(mass[i] for i in events)
            z2=z+2*sum(mass[i&j] for i,j in combinations(events,2))
            assert z*z<=z2<=z+z*z/2
            assert len(events)*eta<=z<=2
            tested+=1
    assert tested
    print("Weighted success families",tested)


def parameters():
    cases=0
    # Rational choices with strict margins. The height constants are examples.
    for c_ht,s in product([1,10**3,10**10],[F(1,100),F(1,10**6)]):
        alpha=F(1,20000*c_ht)
        a=41/alpha
        cap=200*a+100
        lam=min(alpha/2,1/(200*cap))
        rho=s*lam/4
        nu=rho/(40*a)
        delta=s/(16*a)
        assert a*delta<s/8 and a*nu<rho/20
        assert 2*alpha+lam<1/(10*c_ht)
        assert 176*alpha+lam*cap<F(1,4)
        assert 1-a*(2*alpha-nu)/2<-2
        assert max(s,1+a*nu-rho)+a*nu<1
        assert s/2-2*a*nu>s/10
        assert 2*a*nu<s/12
        assert 3*a*nu<rho
        assert 2*s+s/4<1 and s/4>2*s/12
        cases+=1
    print("Exact parameter margin sets",cases)


if __name__=="__main__":
    if not __debug__:
        raise RuntimeError("Run without -O")
    rotations()
    channels()
    intersection()
    parameters()
