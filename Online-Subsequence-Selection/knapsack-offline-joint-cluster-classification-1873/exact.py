"""Independent exact stress checks for the horizontal cycle construction in 1873.
Checks piecewise-constant unsmoothed profiles and arbitrary-width wraparound primitives;
does not certify limit statements. All arithmetic rational.
"""
from fractions import Fraction as Q
from itertools import product
from random import Random

def normalize(pairs):
    z=sum(w for w,x in pairs)
    return [(w/z,x) for w,x in pairs if w]
def mean(law):
    assert sum(w for w,x in law)==1 and all(w>0 for w,x in law)
    return sum(w*x for w,x in law)
def profile(g,a,b,R,law):
    # Input bins may be repeated and infinitesimally narrow.
    u=Q(1,R)
    t=u**3
    assert mean(law)<=g
    top=R if b is None else b
    clip=[(w,min(x,R/2) if b is None else x) for w,x in law]
    m=mean(clip)
    if m<g:
        clip=normalize([(w*(R-g),x) for w,x in clip]+[(g-m,R)])
    assert mean(clip)==g
    correction=t*(a+top-2*g)
    run=[(w*(1-2*t),x) for w,x in clip]+[(t,a),(t,top)]
    body=[((1-2*t)*w,g+(1-u)*(x-g-correction)) for w,x in run]
    data=[(t,g)]+body+[(t,g)]
    assert mean(data)==g and min(x for w,x in data)>=g*u/2
    assert all(x>=a-Q(2,R**2) for w,x in data)
    assert all(x<=top+Q(2,R**2) for w,x in data)
    assert all(w-2*u**8>=t/3 for w,x in data[-3:-1])
    # Uniform primitive bound from positivity and unit-cycle mass, even
    # through endpoint windows much shorter than the mollifier radius.
    prefix=Q(0)
    for w,x in data:
        prefix+=w*(x-g)
        assert abs(prefix)<=g
    assert prefix==0
    return len(data)
def main():
    r=Random(1873)
    profiles=steps=0
    for g in map(Q,('1/97','1/4','1/2','2/3','98/99')):
        for R in map(Q,(211,307,1009)):
            for k in range(40):
                a=g*Q(k%5,4)
                if k%2==0:
                    b=g*(1+Q(k,7))
                    law=normalize([(Q(1),g)] if a==b else [(b-g,a),(g-a,b)])
                else:
                    b=None
                    tiny=Q(1,2**r.randint(20,300))
                    far=Q(r.randint(1,10**8))
                    z=(g-a)*Q(r.randint(0,100),100)/(far-a)
                    law=normalize([(1-z,a),(z*(1-tiny),far),(z*tiny,(g+a)/2)])
                steps+=profile(g,a,b,R,law)
                profiles+=1
    print("stress profiles",profiles,"primitive partial sums",steps)
    ntests=0
    for sig in [Q(1,t) for t in (2,3,11,97,211)]:
        for r in range(1,1000):
            u=sig*Q(r,2000)
            # Monotone rational enclosures of the log-argument substitution
            # error: |log(1+-u)-(+-u)| <= u^2 for 0<=u<=1/2.
            assert u**2/2/(1-u)<=u**2
            assert u/(1-u)<=2*u
            ntests+=1
    print("Taylor enclosures",ntests)
if __name__=="__main__":
    main()
