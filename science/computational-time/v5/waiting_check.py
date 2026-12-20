"""Finite coefficient checks for waiting.md and tails.md. These do not estimate a limiting speed."""
from math import comb, exp, log, sqrt, factorial, prod, pi, lgamma
from fractions import Fraction as F
from itertools import combinations, permutations
from collections import Counter

def check_series():
    bounds=[F(1042,1000), F(10453,10000), F(1043,1000), F(1041,1000), F(1031,1000)]
    for d,(z,bound) in enumerate(zip([F(3,20),F(3,10),F(1,2),F(4,5),F(1)],bounds),3):
        s=1+sum(z**m*F(sum(comb(m,i)**d for i in range(m+1)),2**(m*d)) for m in range(1,101))
        s+=z**101/(1-z) if z<1 else F(1,3*151**2)
        assert s<bound and bound**2<F(35,32)
        print('D',d,'series bound including tail',round(float(s),9),'deadline factor',round(4*float(z)**(-2/d),6))
    c=exp(-1-2*sqrt(3*log(64)/6))/140
    assert 16*6**(2/3)*c<.009 and 2*c*(sqrt(3)/2)**3<1/1024
    assert exp(.009)<35/32
    assert 1/(1-2*1.01*(35/32)/1024)<1.01
    assert (1-1.01/32)*(31/32)*(35/32)>1.01
    print('Simultaneous deadline and conditional comparison constants passed')

def compositions(total,parts):
    if parts==1:
        yield (total,)
        return
    for sub in range(total+1):
        for rest in compositions(total-sub,parts-1):
            yield (sub,)+rest

def check_overlaps():
    # Orthant dimension two, enumerate all coordinate permutations.
    count=0
    for n in range(2,8):
        for k in range(2,n+1):
            subsets=list(combinations(range(n),k))
            hist=Counter(sum(all(p[x]<p[y] for x,y in zip(s,s[1:])) for s in subsets) for p in permutations(range(n)))
            observed=F(sum(z*z*f for z,f in hist.items()),sum(z*f for z,f in hist.items()))
            predicted=F()
            for l in range(min(k,n-k)+1):
                comps=list(compositions(l,k-l+1))
                factor=F(factorial(n-k),factorial(n-k-l))*F(factorial(k),factorial(k+l))**2
                predicted+=factor*sum(prod(comb(x+y,x)**2 for x,y in zip(a,b)) for a in comps for b in comps)
            assert observed==predicted
            count+=1
    print('Exact chain-pair identity against permutation enumeration:',count,'cases')

def check_speed():
    rho=3*sqrt(3)*exp(1)/16
    assert rho*exp(.01)<.95
    for j in range(2,500):
        # Sharp Young coefficients versus the exact gamma overlap in a 1-D ray,
        # which tensorizes over all orthants.
        log_actual=1+lgamma(2*j-1)-(2*j-1)*log(2)-2*lgamma(j)
        log_young=1-.5*log(2*j)-.5*(2*j-1)*log(2*j/(2*j-1))
        assert log_actual<=log_young+1e-10 and log_young<=log(rho)+1e-10
    for d in range(3,101):
        logcap=(d-1)*log(2)+lgamma(d+1)-d*log(d)
        logu=lgamma(d)+lgamma(1+d/2)-lgamma(1.5*d)-log(2)
        # L2 ratio at j=2 in a Lorentz cone via window volume moment.
        assert 1-log(8)-logu/d < log(rho)+1e-12
        assert abs(1+logcap/d-(log(2)+log(pi*d/2)/(2*d)+1/(12*d*d)))<=1/(360*d**4)+1e-13
    print('Convolution bound controls through 499 steps and 100 dimensions. rho',round(rho,10))

if __name__=='__main__':
    check_series()
    check_overlaps()
    check_speed()
