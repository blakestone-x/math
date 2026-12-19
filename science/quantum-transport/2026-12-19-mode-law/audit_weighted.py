"""Arithmetic regression tests only. The outer proof does not use finite grids."""
from fractions import Fraction as Q
from itertools import product
from math import log, exp, sqrt
from random import Random

if not __debug__:
    raise RuntimeError("Keep assertions enabled.")


def test_slope(h, m, na, nb, a, b):
    alpha, gamma = min(h,na), min(h,nb)
    low, high = sorted((na,nb))
    T = alpha+gamma
    R = max(T,low)
    assert max(m+T,min(h+low,m+high)) >= m+R
    l,n = abs(a),abs(1-b)
    s = l+n
    if s >= 1:
        assert min(abs(a),abs(b)) + min(abs(1-a),abs(1-b)) >= 1
        return "common"
    p = 1-a
    assert p>=1-l and b>=1-n and b-a>=1-s
    if low <= h and s >= Q(1,9):
        # (sqrt(2s)+sqrt(1-s))^2 >= 2
        assert 8*s*(1-s) >= (1-s)**2
    if low >= h and s >= Q(1,4):
        # (sqrt(3s)+sqrt(1-s))^2 >= 3
        assert 3*s*(1-s) >= (1-s)**2
    W=alpha*(l*l+(1-l)**2)+gamma*(n*n+(1-n)**2)+low*(1-s)**2
    if W <= R:
        return "scalar"
    assert p*T>=alpha and b*T>=gamma
    if low <= h:
        assert 2*alpha*l*(1-l)<gamma*(1-l)**2
        assert 2*gamma*n*(1-n)<alpha*(1-n)**2
    else:
        assert s<Q(1,2)
    return "separated"


def weighted(l,b,alpha,gamma,k):
    if l==0 or k==0:
        return sqrt(b/gamma)
    r=l*k/b
    # Evaluate (B) by logs, including near-zero and very large r.
    return exp(.5*(log(b/gamma)-log(1+r)+r/(1+r)*log(l*r*gamma/(b*alpha))))


def main():
    from collections import Counter
    rng=Random(20261219)
    states=[1,2,7,101,10**6]
    slopes=[Q(v,36) for v in (-72,-36,-9,-4,-1,0,1,4,9,18,27,32,35,36,37,40,45,72)]
    cases=Counter()
    for h,na,nb in product(states,repeat=3):
        for a,b in product(slopes,repeat=2):
            if a<=b:
                cases[test_slope(h,rng.randint(1,h),na,nb,a,b)] += 1
    print("PASS",sum(cases.values()),"exact slope and mode regressions",dict(cases))
    checks=0
    for _ in range(100000):
        alpha=10**rng.uniform(0,14)
        gamma=10**rng.uniform(0,14)
        p=rng.uniform(alpha/(alpha+gamma),2)
        b=rng.uniform(gamma/(alpha+gamma),2)
        l,n=abs(1-p),abs(1-b)
        k=10**rng.uniform(-60,60)
        A=weighted(l,b,alpha,gamma,k)
        B=weighted(n,p,gamma,alpha,1/k)
        assert A*(sqrt(gamma)+sqrt(alpha*k))>=sqrt(b)*(1-1e-10)
        assert B*(sqrt(gamma)+sqrt(alpha*k))>=sqrt(p*k)*(1-1e-10)
        assert (A+B)*sqrt(alpha+gamma)>=1-1e-10
        checks+=1
    print("PASS",checks,"floating-point separated-offset tests")


if __name__=="__main__":
    main()
