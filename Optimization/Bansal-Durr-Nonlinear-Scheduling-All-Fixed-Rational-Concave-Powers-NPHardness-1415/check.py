#!/usr/bin/env python3
# Supplementary exact interval replay for the fixed-rational concave-power reduction.
# Only Python arbitrary precision integers and rationals; no floating point roots.
from fractions import Fraction as F
from itertools import permutations
from random import Random

def ceil(q):
    return -(-q.numerator//q.denominator)
def iroot(n,k):
    assert n>=0 and k>=1
    lo=0; hi=1<<((n.bit_length()+k-1)//k+1)
    while hi-lo>1:
        m=(lo+hi)//2
        if m**k<=n: lo=m
        else: hi=m
    return lo
def dyadic_for(e):
    # Return a power of 2 whose reciprocal is no bigger than e.
    assert e>0
    d=1
    while F(1,d)>e: d*=2
    return d
def rp_interval(x,u,v,D):
    x=F(x)
    m=iroot((D**v*x.numerator**u)//x.denominator**u,v)
    return F(m,D),F(m+1,D)

def replay(u,v,aa,T):
    beta=F(u,v); r=2**v; rpow=2**u; rr=F(rpow,r); S=sum(aa)
    c=beta+(1-beta)/r-rr
    d=beta*(1-rr)/(2*(rpow-1))
    w0=F(rpow-1)/(beta*rr)
    LW=1/beta+r; L=2*(w0+LW+3)+LW+1; E=d+1
    K=ceil(max(F(2),2*L/c,64*E/c))*S**3; M=K**v
    ordinary_w=[F(x)+d*x*x/M for x in aa]
    Wapprox_D=dyadic_for(c*beta/(16*(r*M+T)))
    rho=F(M+T,r*M+T)
    rho_lo,_=rp_interval(rho,u,v,Wapprox_D)
    W=F(r*M+T)/beta*(1-rho_lo)
    Wtot=W+sum(ordinary_w)
    W0=1+4*(r+1)*M*Wtot/beta
    delta=c*F(K**u,K**v)/64; assert delta>0 and W>0
    p=[M]+list(aa)+[(r-1)*M]
    w=[W0]+ordinary_w+[W]
    whole_weight=sum(w)
    D=dyadic_for(delta/(64*(whole_weight+W+3*(r+1)*M+1)))
    rootcache={}
    def interval(z):
        if z not in rootcache: rootcache[z]=rp_interval(z,u,v,D)
        return rootcache[z]
    # Constant C: exact rational terms plus three interval powers.
    Mpower=K**u
    base=W0*Mpower-F(M*Mpower)/(beta+1)
    base+=sum(F(x*x)*F(K**u,K**v)*(d+beta/2) for x in aa)
    lo=hi=base
    for z,coef in [(r*M+S,F(r*M+S)/(beta+1)),
                   (r*M+T,W-F(r*M+T)/(beta+1)),
                   (M+T,F(M+T)/(beta+1))]:
        l,h=interval(z)
        lo+=min(coef*l,coef*h); hi+=max(coef*l,coef*h)
    assert hi-lo<delta
    threshold=(lo+hi)/2+4*delta
    n=len(aa)
    yes=any(sum(aa[i] for i in range(n) if mask>>i&1)==T
            for mask in range(1<<n))
    best_upper=None; good_upper=None; bad_lower=None
    threshold_yes=0; total=0; prefix_lo=None; nonprefix_lo=None; prefix_hi=None
    for order in permutations(range(n+2)):
        C=0; a=b=F(0)
        for j in order:
            C+=p[j]; l,h=interval(C);a+=w[j]*l;b+=w[j]*h
        total+=1
        best_upper=b if best_upper is None else min(best_upper,b)
        if order[0]==0:
            prefix_lo=a if prefix_lo is None else min(prefix_lo,a)
            prefix_hi=b if prefix_hi is None else max(prefix_hi,b)
        else:
            nonprefix_lo=a if nonprefix_lo is None else min(nonprefix_lo,a)
        k=order.index(n+1)
        subtotal=sum(p[j] for j in order[:k] if j not in (0,n+1))
        good=order[0]==0 and subtotal==T
        if good:
            good_upper=b if good_upper is None else min(good_upper,b)
        else:
            bad_lower=a if bad_lower is None else min(bad_lower,a)
        if b<=threshold: threshold_yes+=1
        elif a<=threshold: raise AssertionError("interval crossed threshold")
        assert (b<=threshold)==good
    assert (threshold_yes>0)==yes
    assert nonprefix_lo > prefix_hi
    if yes: assert good_upper<bad_lower
    else: assert good_upper is None
    return total,yes

if __name__=="__main__":
    rng=Random(1415)
    instances=perms=positives=0
    exponents=[(1,2),(1,3),(2,3),(1,5),(2,5),(3,5),(4,5),(1,7),(6,7)]
    for u,v in exponents:
        for case in range(12):
            n=2+case%3
            aa=[rng.randrange(1,8) for _ in range(n)]
            T=rng.randrange(sum(aa)+1)
            ct,yes=replay(u,v,aa,T)
            instances+=1;perms+=ct;positives+=yes
    print(f"PASS: {instances} instances, {positives} positive, {instances-positives} negative; {perms} full permutations with exact dyadic root intervals.")
