"""Independent real-axis sign test. Fixed-point intervals and Taylor series only."""
from math import isqrt, factorial
from fractions import Fraction as F
from functools import lru_cache
if not __debug__: raise RuntimeError("Enable assertions")

S = 10**82
N = 104
J = 256

def interval(q):
    x = F(q)*S
    return x//1, -(-x//1)

def add(a,b):
    return a[0]+b[0],a[1]+b[1]

def neg(a):
    return -a[1],-a[0]

def mul(a,b):
    c,d = a
    e,f = b
    t = c*e,c*f,d*e,d*f
    return min(t)//S,-(-max(t)//S)

def div(a,n):
    assert n>0
    return a[0]//n,-(-a[1]//n)

def inv(a):
    assert a[0]>0
    return S*S//a[1], -(-S*S//a[0])

zero,one = interval(0),interval(1)
def prod(a,b):
    c=[zero]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):
            c[i+j]=add(c[i+j],mul(x,y))
    return c

def quotient(num,den):
    v=[]
    reciprocal=inv(den[0])
    for i in range(N):
        u=num[i] if i<len(num) else zero
        for j in range(1,min(len(den),i+1)):
            u=add(u,neg(mul(den[j],v[i-j])))
        v.append(mul(u,reciprocal))
    return v

def exponential(c):
    assert abs(c)<=256
    z=interval(c/512)
    term=one
    total=one
    for j in range(1,64):
        term=div(mul(term,z),j)
        total=add(total,term)
    assert 2*S < 2**64*factorial(64)
    total=add(total,(-1,1))
    for _ in range(9):
        total=mul(total,total)
    return total

def fermi(c,b):
    # Polynomial in t, 1/(1+exp(c+bt)). Avoid large constant exponent.
    y=[exponential(-abs(c))]
    slope=interval(-b if c>=0 else b)
    for j in range(1,N):
        y.append(div(mul(y[-1],slope),j))
    return quotient(y if c>=0 else [one],[add(one,y[0])]+y[1:])

@lru_cache(None)
def rational(x,j):
    # u p_j(u) at u=x+t/8
    u=[interval(x),interval(F(1,8))]
    s=prod(u,u)
    q=prod(s,s)
    for i,a in enumerate(s):
        q[i]=add(q[i],mul(interval(-4),a))
    q[0]=add(q[0],interval(16))
    den=prod([add(s[0],one)]+s[1:],q)
    v=[add(u[0],interval(j)),u[1]]
    num=prod(v,v)
    num[0]=add(num[0],one)
    return quotient([mul(interval(4),a) for a in prod(u,num)],den)

def atan_or_atanh(n,sign):
    y=sum(F(sign**k,(2*k+1)*n**(2*k+1)) for k in range(100))
    e=F(2,n**201)
    return interval(y-e)[0],interval(y+e)[1]

pi=add(mul(interval(16),atan_or_atanh(5,-1)),mul(interval(-4),atan_or_atanh(239,-1)))
log2=mul(interval(2),atan_or_atanh(3,1))
root=isqrt(3*S*S)
baseline=add(mul(interval(F(8,21)),log2),mul(interval(F(32,63)),mul(pi,(root,root+1))))

def check(h,sgn):
    s=zero
    for k in range(J):
        x=F(2*k+1,8)
        value=zero
        for j,a,b in [(-1,4,h/2),(1,-8,h)]:
            for direction in (1,-1):
                r=rational(x,direction*j)
                f=fermi(direction*a+b*x,b/8)
                for n in range(0,N,2):
                    t=zero
                    for i in range(n+1):
                        t=add(t,mul(r[i],f[n-i]))
                    value=add(value,div(t,n+1))
        s=add(s,div(value,4))
    # Combined integral remainder, see panels.md.
    e=10**(82-36)
    y=add(add(s,neg(baseline)),(-e,e))
    print("h * 10^28 =",int(h*10**28), "A/h^2 * 10^35 in",
          (y[0]//10**47,-(-y[1]//10**47)),flush=True)
    assert y[0]>0 if sgn>0 else y[1]<0

if __name__=="__main__":
    check(F("3.4852557526962618778128015592"),1)
    check(F("3.4852557526962618778128015593"),-1)
