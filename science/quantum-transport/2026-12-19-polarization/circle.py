"""Numerical stress of weighted polarization and elliptic periods."""
import math as m
from random import Random

rng=Random(418092)

def kernel(d):
    if d==0: return m.inf
    if abs(d)>.5: return 2*m.atanh(m.exp(-abs(d)))
    return m.log1p(m.exp(-abs(d)))-m.log(-m.expm1(-abs(d)))

def midpoint(h):
    return 2*m.fsum(kernel((k+.5)*h) for k in range(1+int(55/h)))

def value(x,positions,weights,P):
    return m.fsum(w*kernel((x-p)%P+P*j)
       for w,p in zip(weights,positions) for j in range(-2-int(48/P),2+int(48/P)))

def bound(positions,weights,P):
    # A sample at any gap midpoint gives an upper bound. If too
    # high, locate a low point by convex minimization.
    n=len(weights)
    opt=m.fsum(weights)*midpoint(P/n)/n
    sites=sorted(positions)
    edges=list(zip(sites,sites[1:]+[sites[0]+P]))
    def score(z):
        return value(z,positions,weights,P)/opt
    vals=[score((a+b)/2) for a,b in edges]
    if min(vals)<=1: return min(vals),0
    for i in sorted(range(n),key=vals.__getitem__):
        lo,hi=edges[i]
        for _ in range(42):
            a,b=(2*lo+hi)/3,(lo+2*hi)/3
            v,w=score(a),score(b)
            if min(v,w)<=1: return min(v,w),1
            if w<v: lo=a
            else: hi=b
    raise AssertionError("No low value found")

def K(m1):
    # Argument is the complementary parameter.
    a,b=1.,m.sqrt(m1)
    for _ in range(24):
        a,b=(a+b)/2,m.sqrt(a*b)
    return m.pi/(a+b)

if __name__=="__main__":
    errors=[]
    for i in range(201):
        h=.1*400**(i/200)
        s=midpoint(h)
        actual=2*m.pi*K(-m.expm1(-4*s))/K(m.exp(-4*s))
        errors.append(abs(actual/h-1))
    assert max(errors)<1e-12
    print("201 elliptic periods agree within 1e-12 relative")
    cases=searches=0
    for n in range(2,13):
        for j in range(180):
            P=n*10**rng.uniform(-.75,.9)
            pos=[i*P/n for i in range(n)]
            w=[1.]*n
            assert abs(value(P/(2*n),pos,w,P)/midpoint(P/n)-1)<1e-11
            if j%3==0:
                pos=[rng.uniform(0,P) for _ in pos]
                w=[10**rng.uniform(-4,4) for _ in w]
            elif j%3==1:
                e=10**rng.uniform(-5,-1)
                pos=[p+rng.uniform(-e,e)*P/n for p in pos]
                w=[1+rng.uniform(-e,e) for _ in w]
            else:
                # Alternating weights on an even lattice leave
                # midpoint values unchanged but move the gap minima.
                w=[1+.4*(-1)**i for i in range(n)]
            ratio,deep=bound(pos,w,P)
            assert ratio<=1+1e-12
            searches+=deep
            cases+=1
    print(cases,"weighted trials and",cases,"equal lattices passed")
    print(searches,"trials used additional interior search")
