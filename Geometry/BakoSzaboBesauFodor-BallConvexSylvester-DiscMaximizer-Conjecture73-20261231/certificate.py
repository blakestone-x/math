"""Exact integer interval certificate; Python 3 standard library only."""
from math import isqrt
from fractions import Fraction
S=10**30

def ceil(a,b): return -((-a)//b)
def Q(a,b=1): return (a*S//b,ceil(a*S,b))
def add(x,y): return x[0]+y[0],x[1]+y[1]
def neg(x): return -x[1],-x[0]
def sub(x,y): return add(x,neg(y))
def mul(x,y):
    z=[a*b for a in x for b in y]
    return min(z)//S,ceil(max(z),S)
def div(x,y):
    assert y[0]>0
    z=[Fraction(a*S,b) for a in x for b in y]
    return min(z).__floor__(),max(z).__ceil__()
def sq(x): return mul(x,x)
def sqrt(x):
    assert x[0]>=0
    a=isqrt(x[0]*S); b=isqrt(x[1]*S)
    return a,b+(b*b<x[1]*S)
def scale(x,a,b=1): return mul(x,Q(a,b))
def atan_recip(q):
    # 50 alternating terms, next term positive.
    p=sum((Fraction((-1)**k,(2*k+1)*q**(2*k+1)) for k in range(50)),Fraction(0))
    z=p+Fraction(1,101*q**101)
    return (p*S).__floor__(),(z*S).__ceil__()
PI=sub(scale(atan_recip(5),16),scale(atan_recip(239),4))
ONE=Q(1)
def asin_small(x):
    assert 0<=x[0]<=x[1]<=4*S//5
    # N=100 positive terms, coefficient recurrence; coefficient <= 1.
    z=Q(0); term=x; xx=sq(x)
    for k in range(100):
        z=add(z,term)
        term=scale(mul(term,xx),(2*k+1)**2,2*(k+1)*(2*k+3))
    tail=Fraction(4,5)**201/Fraction(9,25)
    return z[0], z[1]+(tail*S).__ceil__()
def trig(t):
    h=sqrt(sub(ONE,sq(t)))
    g=sub(scale(PI,1,2),asin_small(h))
    return h,g
def V(t):
    h,g=trig(t)
    return scale(sub(g,mul(t,h)),2)
def H(t):
    h,g=trig(t); tt=sq(t)
    return add(add(scale(mul(mul(t,h),g),72),scale(tt,-84)),add(scale(sq(tt),20),scale(sq(g),12)))
def D(t):
    # monotonic V permits tight endpoint interval
    a=(V((t[0],t[0]))[0],V((t[1],t[1]))[1])
    r=sqrt(div(a,PI))
    return add(scale(mul(a,sub(a,V(r))),6),sub(H(t),H(r)))
lo=Q(9,10)[0];hi=Q(9999,10000)[1]
assert V((lo,lo))[1]<scale(PI,1,2)[0]
assert V((hi,hi))[0]>scale(PI,19,20)[1]
stack=[(lo,hi,0)]; leaves=0; depth=0; least=S*100
while stack:
    l,h,k=stack.pop()
    v=D((l,h))[0]
    if v>0:
        leaves+=1;depth=max(depth,k);least=min(least,v)
    else:
        assert k<25,(l,h,k,v)
        mid=(l+h)//2
        stack += [(l,mid,k+1),(mid,h,k+1)]
print("PASS",leaves,depth,"min lower numerator",least,"scale",S)
