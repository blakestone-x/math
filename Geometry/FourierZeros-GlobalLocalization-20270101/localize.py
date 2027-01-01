"""Rational certificates for the global localization estimate.
Python 3.10+, no packages. Keep the two referenced companion folders.
"""
from pathlib import Path
import sys
from math import comb, factorial
from functools import lru_cache
sys.path.insert(0,str(Path(__file__).resolve().parent.parent/
                      "FourierZeros-RotationalSymmetry-20270101"))
from symmetric import Box,I,k,z,pi,below,above,root
from intervals import trig,S

if not __debug__:
    raise SystemExit("Run with assertions enabled.")
def hull(x,y):return Box(x.a,y.b)
def sqr(x):return x*x
def absbox(x):return x.upper_abs()
def dec(n):return I(n)/1000000
def units(v):return -((-v.b*10**6)//S)
def Bessel(n,t):
    # J_n(t), 0<=t<=9, n<=2.
    assert 0<=n<=2 and 0<=t.a and t.b<=9*S
    v=sum((-1)**r*(t/2)**(2*r+n)/(factorial(r)*factorial(r+n)) for r in range(66))
    assert 2*5**134*S<factorial(66)**2
    return v+Box(-1,1)

def far():
    t=I(17)/4
    rt=I(2).sqrt()
    c=(2+rt)/4
    above(k,383,100)
    below(4*pi/(k*I(3).sqrt()),19,10)
    for s in [I(6)/5,I(19)/10]:
        below(t**2*(c/s**2+(1-c)*s**2)/k**2,1)
    disk=2*Bessel(1,t)/t
    j0,j2=Bessel(0,t),Bessel(2,t)
    above(j2,0)
    avg=(1+Bessel(0,2*t)+Bessel(0,t*(2+rt).sqrt())+Bessel(0,t*(2-rt).sqrt()))/4
    h=(avg-j0**2-j2**2).sqrt()
    b=t*t*c/16+j2/rt
    v=pi/3-1
    below(disk+h*v.sqrt()+b*v,-3,1000)
    below((1+v)*((I(6)/5)**2+(I(5)/6)**2)/2-1,118,1000)
    above(I(3)/4*(I(5)/6)**2,52,100)
    below(pi/2*(I(6)/5)**2,227,100)
    print("Two-direction mean",disk+h*v.sqrt()+b*v,"norm",h,"quadratic cost",b)

@lru_cache(None)
def P_coeff(j):
    # Taylor coefficients in Y-1 of the twice divided difference at 1.
    assert 0<=j<=5
    pol=[I(0) for _ in range(50+j)]
    constant=I(0)
    for i in range(51):
        d=i+j+1
        g=(-1)**i*z**(d-1)/(factorial(i)*factorial(i+2*j))
        constant+=g
        for l in range(d-1):
            pol[l]+=g*comb(d,l+2)/d
    # Taylor remainder for the integrated series after discarding i>=51
    # and subtracting value and derivative at Y=1.
    assert 2*56**2*10**56*S<factorial(51)**2
    assert z.b*227<1000*S
    return constant+Box(-1,1),pol

def P(j,Y):
    v=I(0)
    for a in reversed(P_coeff(j)[1]):
        v=a+(Y-1)*v
    return v+Box(-1,1)

def J(j):return P_coeff(j)[0]

def qr(Y):
    s=Y.sqrt()
    return 1/(s*(1+s)),(s+2)/(2*s*(1+s)**2)

@lru_cache(None)
def piece(lo,hi,m):
    Y=Box(lo*S//1000000,hi*S//1000000)
    q,r=qr(Y)
    p=[P(j,Y) for j in range(m)]
    d=2*(absbox(I(1)/2-p[1]/J(1))+p[0]/J(1))
    c=[absbox(r+p[j]/(2*J(j)))+p[0]/(2*J(j)) for j in range(1,m)]
    return [q*q,r,d]+c

def constants(lo,hi,V,m,step=500):
    assert 520000<=lo<hi<=2270000
    chunks=[piece(i,min(i+step,hi),m) for i in range(lo,hi,step)]
    d=[Box(min(x[p].a for x in chunks),max(x[p].b for x in chunks)) for p in range(2,m+2)]
    L=min((x[0]-dec(V)*x[1]**2).a for x in chunks)
    return Box(L,L),Box(min(x[1].a for x in chunks),max(x[1].b for x in chunks)),d[0],[dec(units(x)) for x in d[1:]]

def solve(A,b):
    for i in range(len(b)):
        k0=max(range(i,len(b)),key=lambda j:abs(A[j][i].a))
        A[i],A[k0]=A[k0],A[i]
        b[i],b[k0]=b[k0],b[i]
        t=A[i][i]
        A[i]=[x/t for x in A[i]]
        b[i]=b[i]/t
        for j in range(len(b)):
            if j!=i:
                t=A[j][i]
                A[j]=[x-t*y for x,y in zip(A[j],A[i])]
                b[j]-=t*b[i]
    return b

@lru_cache(None)
def poly(m,ceil):
    # Interpolate (pi/2) sin(t/2) on [0,pi] in cos(j*t).
    def cs(r):return trig((r%(2*m)-2*m*(r%(2*m)>m))*pi/m,"cos")[0]
    def sn(r):return trig((r%(2*m)-2*m*(r%(2*m)>m))*pi/m,"sin")[0]
    A=[];b=[]
    for u in range(int(ceil),m+1,2):
        A.append([cs(u*j) for j in range(m)])
        b.append(pi/2*trig(pi*u/(2*m),"sin")[0])
        if 0<u<m:
            A.append([-j*sn(u*j) for j in range(m)])
            b.append(pi/4*trig(pi*u/(2*m),"cos")[0])
    assert len(b)==m
    return solve(A,b)

def block(m):
    # Twice sum of a(m*r)^2. Integral tail beyond r=100.
    a=lambda n:I(1)/(4*n*n-1)
    return 2*sum(a(m*r)**2 for r in range(1,101))+2*a(m)**2/(3*100**3)

def evaluate(state,m,mode,target,step=500):
    lo,hi,V=state
    L,r,d,A=constants(lo,hi,V,m,step)
    d=Box(d.b,d.b)  # Only the upper endpoint is used as a uniform majorant.
    above(d,1)
    low=[I(0)]+[(4*j*j-1)*t for j,t in enumerate(A,1)]
    assert V>=target
    rr=Box(r.a,r.a)
    R=Box(r.b,r.b)
    def det(v):return (1+v)**2-(v*d)**2-(pi/3)**2
    def test(v):
        g=max((sum(low[abs(i-j)] for j in range(m)) for i in range(m)),key=lambda x:x.b)
        return L*v-2*sum(x**2 for x in A)*v*v-block(m)*(1+R*v)*(1+(R+g)*v)
    if mode:
        func=det if mode=="det" else test
        if mode=="det":above(Box(d.b,d.b),1)
        for val in [target,V]:
            if func(dec(val)).a<=0:
                print("Failed",state,m,mode,target,"at",val,func(dec(val)),"d",d,"A",A)
                raise AssertionError("step")
        V=target
    v=dec(V)
    ymin=I(3)/4*(1+(1-d)*v)
    ymax=I(3)/2*(1+(1+d)*v)
    a=max(lo,-units(-ymin))
    b=min(hi,units(ymax))
    for n in range(2,m+1):
        for kind in [0,1]:
            p=poly(n,kind)
            error=sum(absbox(x)*y for x,y in zip(p[1:],low[1:]))
            if kind==1:
                a=max(a,-units(-1/(p[0]*(1+R*v)+error*v)**2))
            else:
                h=p[0]+v*(p[0]*rr-error)
                if h.a>0:b=min(b,units(1/Box(min(h.a,p[0].a),min(h.a,p[0].a))**2))
    # Round out to a grid to simplify repetition.
    res=(a//500*500, -((-b)//500)*500,V)
    print(state,m,mode,"->",res,"d",units(d),"C",*[units(t) for t in A])
    return res

def localize():
    far()
    for j in range(1,6):above(J(j),0)
    u=(520000,2270000,118000)
    # Entries of u are 10^6 times the lower and upper bounds on Y
    # and the upper bound on the variance, respectively.
    for m,mode,w in [(2,'det',67000),(3,'det',65000),(3,'det',62000),
                     (3,'det',61000),(3,'block',27000),(3,'block',23000),
                     (3,'block',15000),(3,'block',13500),(3,'block',13000),
                     (4,'block',6500),(4,'block',4400),(4,'block',3900),
                     (4,'block',3750),(4,'block',3700)]:
        u=evaluate(u,m,mode,w)
    assert u[0]>=927000 and u[1]<=1153000 and u[2]<=3700
    return u

if __name__=="__main__":
    root()
    localize()
    print("PASS")

