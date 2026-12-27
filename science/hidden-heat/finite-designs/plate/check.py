"""Exact rational certificate. Run with python3 -B check.py (no dependencies)."""
from fractions import Fraction as Q
from math import isqrt
if not __debug__:
    raise RuntimeError("Please enable assertions.")
s=Q(3,4)
a=Q(11,20)
q=Q(1,2)
p2=Q(68,93)
assert (s*s-1+2*s)==s*(1+2*s-s*s)*p2
M=(1-p2)*(1+s*s*p2)/(4*(1-s*s)*(1-s*p2)**2)
def bracket(y,places=19):
    b=10**places
    n=isqrt(int(y*b*b))
    assert Q(n,b)**2<=y<Q(n+1,b)**2
    return Q(n,b),Q(n+1,b)
pl,ph=bracket(p2)
def move(v):return (v+a)/(1+a*v)
rl,rh=move(pl),move(ph)
def show(lo,hi,dec=10):
    base=10**dec
    l=lo*base//1
    h=-((-hi*base)//1)
    assert l>=0
    return '['+str(l//base)+'.'+str(l%base).zfill(dec)+', '+str(h//base)+'.'+str(h%base).zfill(dec)+']'

def coefficients(N):
    d0,d1,d2=1-s*a*a, -2*a*(1-s)*q,(a*a-s)*q*q
    assert d0>abs(d1)+abs(d2)
    A=1+a*a*q*q+s*s*(a*a+q*q)
    B=a*q*(1+s*s)
    C=(1-a*a)*(1-q*q)/(4*(1-s*s)*M)
    y=-d1/(d0+d2)
    z=-(d1*y+d2)/d0
    r0=1/(d0*(d0+d1*y+d2*z))
    r=[r0,r0*y,r0*z]
    for n in range(3,N+2):
        r.append(-(d1*r[-1]+d2*r[-2])/d0)
    return [C*(A*r[n]-B*(r[abs(n-1)]+r[n+1])) for n in range(N+1)]

def bounds(g,b):
    # All enclosures refer to the fractional rise at the old right peak.
    N=len(g)-1
    def w(n,t):
        return (q/t)**n-(q*t)**n
    tail=2*(q/rl)**(N+1)/(1-q/rl)/(1-b*q**(2*N+2))
    lo,hi=-tail,tail
    for n in range(1,N+1):
        m=-2*g[n]/(1-b*q**(2*n))
        x,y=m*w(n,rl),m*w(n,rh)
        lo+=min(x,y)
        hi+=max(x,y)
    return b*lo,b*hi

def verify():
    g=coefficients(48)
    assert -1<g[1]<0 and 0<g[0]<1
    # Multiply derivative by (1-b q^2)^2 before estimating the other modes.
    signed= -2*g[1]*((q/rh)-q*rh)
    rest=2*sum(abs(g[n])*((q/rl)**n-(q*rl)**n) for n in range(2,len(g)))
    rest+=2*(q/rl)**len(g)/(1-q/rl)
    assert signed-rest>Q(3,1000)
    print('Baseline maximum',M,'at x = +/-',show(pl/(1-s*pl**2),ph/(1-s*ph**2)))
    print('Exterior evaluation radius',show(rl,rh))
    print('Uniform weighted derivative margin above',show(signed-rest,signed-rest,8).split(',')[0][1:])
    for k,lower in [(Q(11,10),17),(2,145),(4,306),(10,477),(20,555),(100,630),(None,651)]:
        b=Q(1) if k is None else (Q(k)-1)/(Q(k)+1)
        lo,hi=bounds(g,b)
        assert lo>Q(lower,100000) and hi-lo<Q(1,10**10)
        print(str(k) if k else 'infinite limit', 'rise in percent',show(100*lo,100*hi,8))
    # Optional tolerances in the k=10 example. Worst-case independent
    # generation +/-0.1 percent and wall temperature +/-0.1 percent of M.
    lo,_=bounds(g,Q(9,11))
    assert (1-Q(1,1000))*(1+lo)-Q(1,1000)>1+Q(2,1000)
    print('All rational bounds passed.')
if __name__=='__main__': verify()
