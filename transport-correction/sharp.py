"""Rational checks for the two revised endpoints. Standard library only."""
from fractions import Fraction as Q
from math import factorial,isqrt
if not __debug__:raise RuntimeError("enable assertions")
P=10**28
def ceil(x):return Q(-((-x.numerator*P)//x.denominator),P)
def log_bound(x):
    z=(x-1)/(x+1)
    assert 0<z<1 and isinstance(z,Q)
    l=sum(2*z**j/j for j in range(1,128,2))
    return l,l+2*z**129/(129*(1-z*z))
log2,l2=log_bound(Q(2))
# lower endpoint. Slope b=39/25, r0=(1-1/b)/2.
b=Q(39,25)
r0=(1-1/b)/2
width=Q(1,2)-r0
A=Q(1,4)-b/8
D=1+5*b/2
M=512
Z=Q(0)
for i in range(M):
    y=width*(2*i+1)/(2*M)
    w=A+D*y*y
    Z+=Q(isqrt(w.numerator*P*P//w.denominator),P)/(Q(1,4)-y*y)
low=-3*l2-(log_bound(1/(4*r0))[1]+2*l2)/2+Z*width/(2*M)
print('simple lower',float(low))
assert low>Q(-258187,100000)
# upper endpoint. Tables for exp(j/N) on [0,16].
N=2**16
L=16*log2
step=sum(Q(1,factorial(i)*N**i) for i in range(8))
a=int(step*P)
b=int((step+Q(2,factorial(8)*N**8))*P)+1
lo=[P]
hi=[P]
for i in range(16*N):
    lo.append(lo[-1]*a//P)
    hi.append(-(-hi[-1]*b//P))
# Each unreflected mode costs 8*d_k. Omit negative exponential terms.
E=-L+Q(247*34,250*36)+Q(3,N)+Q(405,N**4)+Q(10125,6*N**6)
for k in range(8,N+1):
    E+=ceil(Q(2*k**6+6*k**5-51*k**4-180*k**3+3240*k*k-13500*k+20250,2*k**7))
# Central integral.
A=Q(20,N)
for j in range(1,N//2):
    l=Q(j,N)
    r=Q(j+1,N)
    x=Q(P,lo[2*j])
    y=Q(P,hi[2*(N-j)])
    v=Q(hi[j+1],P)
    sinh=(v-1/v)/2
    assert 0<y<=1 and 0<x<=1
    inner=(r/sinh)**3*Q(P,2*hi[13*(j+1)])*((8-7*x)**2+x)
    other=y**8*((8-7*y)**2+y)/(1-y)**3
    V=(1-r)**4*((1+3*l)**2*inner+4*l**3*((4-3*r)**2*other+34))
    val=1/V-1
    A+=ceil(max(val/j,val/(j+1)))
# 16/(9+16t(1-G(t))) is decreasing. Truncate at 8 and handle the tail analytically.
I=-3*log2-log_bound(Q(137,128))[0]+Q(163*P,2*lo[-1])
for j in range(8*N):
    t=Q(j,N)
    g=(1+2*t+2*t*t)*Q(P,lo[2*j])
    denom=9+16*t*(1-g)
    assert denom>0
    I+=ceil(16/(N*denom))
high=(E+A+I-13*log2-2*log_bound(Q(16,9))[0])/4
print("upper components E, A, I",*[float(x) for x in (E,A,I)])
print("upper endpoint",float(high))
assert high<Q(-24246,10000)
