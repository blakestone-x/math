"""Biased optimizers against grids and direct word-cost minimization."""
import math
from math import exp, log, expm1, log1p
def zero(f, right):
    left=0.
    assert f(0) >= -1e-11 and f(right) <= 1e-11
    for _ in range(60):
        mid=(left+right)/2
        if f(mid) > 0: left=mid
        else: right=mid
    return (left+right)/2

def law(p):
    q=p*(1-p)
    a=[1-3*q]+[q*p]*3+[q*(1-p)]*3
    return a, -log(q)

def run(p,B,rates):
    a,C=law(p)
    def chi(t):
        return -log(sum(w*(B*w)**t for w in a))
    def deriv(t):
        return -sum(w*(B*w)**t*log(B*w) for w in a)/sum(w*(B*w)**t for w in a)
    m=deriv(0)
    if m < 1e-7: return
    th=1. if deriv(1)>=0 else zero(deriv,1)
    gamma=chi(th)
    assert abs(gamma-max(chi(i/5000) for i in range(5001)))<1e-7
    for ell in (0,m*.2,m*.7):
        t=zero(lambda t:(1+t)*deriv(t)-chi(t)-ell,4)
        if chi(t)>C:
            t=zero(lambda u:C-chi(u),t)
        score=lambda s:(min(C,chi(s))-ell*s)/(1+s)
        beta=score(t)
        z=1-(ell+beta)/deriv(t)
        assert -1e-7 < z <= 1
        assert abs(beta-(z*C+(1-z)*(chi(t)-t*deriv(t))))<1e-8
        grid=max(score(i/5000) for i in range(20001))
        assert -1e-12<beta-grid<.0001
        if ell==0: assert beta<gamma<=2*beta+1e-12
        rates.append((p,B,ell,beta,gamma,z))
print("p B ell beta gamma minimal_prefix_fraction")
rates=[]
for p in (.15,.22,.28,.34,.4,.42,.47,.5,.6,.7):
    for B in (3.01,3.19,3.33,3.48,4.,5.,6.,6.4):
        run(p,B,rates)
for row in rates:
    if row[0] in (.22,.42,.47,.6) and row[1] in (3.01,4.,6.) and row[2]==0:
        print(" ".join(f"{v:.9f}" for v in row))
print("verified",len(rates),"list optima and",len(rates)//3,"history optima")
# Proposed confidence crossover. Test the stationary-point formula
# against direct minimization over prefix fractions.
def transition(p,theta,w):
    a,C=law(p)
    A=-log(a[0])
    u=theta/(1-theta)
    alpha=(C-A)/(2*A)
    def price(v):
        z=-u*expm1(-w*v)
        if z<=-1: return math.inf
        h=log1p(z)/w if w else u*v
        return (1-v)*C+v*A+2*A*h
    opt=0 if price(0)<price(1) else 1
    if w<0:
        opt=0 if u>=alpha else min(1,log(alpha*(1+u)/(u*(1+alpha)))/abs(w))
    grid=min(price(i/10000) for i in range(10001))
    assert 0<=opt<=1 and -1e-11<grid-price(opt)<1e-6
    return opt,price(opt)
k=0
print("p theta w optimal_zero_fraction cost")
for p in (.34,.36,.4,.47,.5,.6):
    for theta in (.01,.05,.1,.25,.8):
        for w in (-8,-2,-1,-.2,0,.2,1,2,8):
            v,j=transition(p,theta,w)
            k+=1
            if p==.36 and theta==.05:
                print(p,theta,w,f"{v:.9f} {j:.9f}")
print("verified",k,"confidence optima")
