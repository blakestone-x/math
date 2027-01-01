"""Rational inequality checks for the rotational symmetry theorem.
Copy intervals.py and check.py from the companion local result if working
outside the repository. Python 3.10+ with assertions enabled.
"""
from pathlib import Path
from math import comb, factorial
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent.parent/
                      "FourierZeros-Dodecagon-LocalStability-20270101"))
from intervals import interval as I, Box, S, trig, pi
from check import k, root
if not __debug__:
    raise SystemExit("Run without -O. This proof uses assertions.")

def below(v,n,d=1):
    assert v.b*d<n*S,(v,n,d)
def above(v,n,d=1):
    assert v.a*d>n*S,(v,n,d)

def sin(x):return trig(x,'sin')[0]
def cos(x):return trig(x,'cos')[0]
def sinc(x):return trig(x,'sinc')[0]

z=k*k/4
def J(p,y,d=0):
    # d-th derivative of J_(2p)(k sqrt(y)) with respect to y.
    assert 0<=p<=5 and d in (0,1,2)
    assert 0<y.a and y.b*100<=113*S
    c=I(0)
    for i in reversed(range(max(0,d-p),51)):
        r=p+i
        c=c*y+(-1)**i*z**r*comb(r,d)*factorial(d)/(factorial(i)*factorial(2*p+i))
    # y^(p-d) left over if p>d
    # First discarded term at i=51, z*y<5. Successive ratios below 1/2.
    assert 2*56**2*5**56*4*S<factorial(51)**2
    return c*y**max(p-d,0)+Box(-1,1)

lam=J(0,I(1))-I(1)/10**9

def coef(l,M):
    # Coefficient of x^l in B_M.
    assert 0<=l<=11 and M.a>=S
    v=sum((-1)**r*z**r*comb(2*r+1+l,l)/
          (M**(r+1))/(factorial(r)**2*(r+1)) for r in range(51))
    # Tail with M>=1, z<4. Successive ratios below 1/2.
    assert 2*4**51*comb(114,11)*S<factorial(51)**2
    return v-lam*(l+1)/M+Box(-1,1)

def kernel(N):
    alpha=pi/N
    c=1/sinc(alpha)
    q=1-c*cos(alpha)
    M=sinc(alpha)**3/cos(alpha)
    # Moments of 1 - c cos(alpha u) for u uniform on [-1,1].
    def cp(d):
        return sum(comb(d,j)*sinc(alpha*(d-2*j)) for j in range(d+1))/(2**d)
    r=[sum(comb(l,d)*(-c)**d*cp(d) for d in range(l+1)) for l in range(5)]
    return q,M,r

def common():
    below(z,37,10)
    above(J(0,I(1),1),0)
    below(J(0,I(1),1),5,10**6)
    for j in range(890,1130):
        y=Box(j*S//1000,(j+1)*S//1000)
        u=J(0,y,2)
        above(u,1)
        if 950<=j<1050:below(u,172,100)
    # Cauchy's bound on |x|=2/5. |y|<=25/9 and k*5/3<6.4.
    below(k*5/3,64,10)
    expbound=sum((I(64)/10)**j/factorial(j) for j in range(30))+2*(I(64)/10)**30/factorial(30)
    below((expbound+lam.upper_abs())*25/9,2000)
    b=[coef(l,I(1)) for l in range(12)]
    below(b[0]+lam,-13188,10**10)
    below(b[2].upper_abs(),1,10**5)
    below(b[3].upper_abs(),2)
    R=I(2)/5
    q=I(52)/1000
    lim=sum(b[l].upper_abs()*q**(l-4) for l in range(4,12))+2000*q**8/R**12/(1-q/R)
    below(lim,8)
    print("Disk test",b[0]+lam,"tail multiplier from degree four",lim)

def far(N):
    q,M,r=kernel(N)
    below(q,52,1000)
    below(M,10017,10000)
    above(1/(M*(1+q)**2),89,100)
    below(1/(1-q)**2,113,100)
    def mean(t):
        s2,s3,s4=r[2:5]
        if N<14:
            a=I(1)/(N*N-1)
            alpha=pi/N
            d=2*a-2*alpha*cos(alpha)/sin(alpha)/(N*N-4)
            s2-=2*a*a*(1-t*t)
            s3+=-6*a*(1-t)*d+6*a*a*(1-t)**2/(4*N*N-1)
            bound=(q-2*a*(1-t))**2*s2
            if bound.b<s4.b:s4=bound
        return -I(13188)/10**10+s2/10**5+2*s3+8*s4,s2
    if N==14:
        v=mean(I(1))[0]
        below(v,-7,10**7)
        print("Order at least 14, angular mean bound times 10^6",v*10**6)
        return
    p=N//2
    y=1/(1-q)**2
    # J_(2p) and its first two y derivatives are positive by alternating pairs.
    below(z*y*(p+1)/(p-1)/(2*p+1),1)
    h=2*J(p,1/M)/M
    g2=6*y**2*J(p,y)+4*y**3*J(p,y,1)
    # Include every even frequency from 2N up, for an absolute upper bound.
    below(z*y/((2*N+1)*(2*N+2)),1,2)
    tail=4*y*(z*y)**N/((N+1)*factorial(2*N))
    for t in (I(1)/25,I(1)):
        v,s2=mean(t)
        result=v+g2*s2-2*h*t/(N*N-1)+tail
        if t.b<S:below(v,-5,10**7)
        below(result,-4,10**7)
        print("Order",N,"t",t,"mean bound x 10^6",v*10**6,
              "directional bound x 10^6",result*10**6)

def critical():
    q0,M,r=kernel(12)
    q=I(23)/1000
    below(q0,23,1000)
    below(M,1000321,10**6)
    below(r[2],106,10**6)
    above(1/(M*(1+q)**2),95,100)
    below(1/(1-q)**2,105,100)
    a=I(1)/143
    # M_*-M_K divided by delta.
    gap=a*(q*(1+4*q+q*q)/(1-q)**4+2*q*(1+q)/(1-q)**3)
    below(gap,55,10**5)
    def deficit(l):return (l-1)**2*a*q**(l-1)
    b=[coef(l,M) for l in range(12)]
    gain=6*a*a/575*b[3]
    above(gain,1,10**6)
    for l in range(4,9):above(b[l],0)
    R=I(2)/5
    below(q/R*144/121,1,2)
    loss=b[2].upper_abs()*deficit(2)+sum(
        b[l].upper_abs()*deficit(l) for l in range(9,12))+4000*deficit(12)/R**12
    below(loss,152,10**9)
    # Nonconstant harmonics from the two twelfth modes and the
    # absolute Taylor majorant for all modes of order at least 24.
    def term(r):
        d=2*z**r/(factorial(r+6)*factorial(r-6))
        if r>=12:d+=k**(2*r)/factorial(2*r)
        return d/(1-q)**(2*r)*(1+q*(2*r+3)/(1-q))
    W=sum(term(r) for r in range(6,20))+2*term(20)
    assert k.b<4*S and (1-q).a*100>97*S
    harmonic=2*a*W/(1-q)**3
    below(harmonic,372,10**9)
    # Dilation contribution.
    var=4*r[2]/(1-q)**6+(M-1)**2
    below(var,488,10**6)
    derivative=I(105)/100*(I(1)/10**9+I(5)/(20*10**6)+I(86)/100*var)+W/(1-q)**2
    below(derivative,47,10**5)
    lower=gain-loss-harmonic-derivative*gap
    above(lower,21,10**8)
    print("Order 12, M gap coefficient",gap,"dilation derivative",derivative)
    print("Coefficients times 10^6 per unit of delta")
    print("Cubic gain",gain*10**6,"other radial costs",loss*10**6)
    print("Harmonic cost",harmonic*10**6,"dilation cost",derivative*gap*10**6)
    print("Net lower bound",lower*10**6)

if __name__=='__main__':
    root()
    common()
    for N in (8,10,14):far(N)
    critical()
    print("PASS")
