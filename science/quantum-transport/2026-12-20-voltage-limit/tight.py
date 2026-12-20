"""All-temperature upper bound on optimal voltage excess. Python 3."""
import sys
from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parent.parent / "2026-12-20-optimal-bias"))
from frontier import I,S,A,half,iv,span,log,D as Dual,angle
from math import sqrt,atanh,isqrt
from functools import lru_cache
if not __debug__:raise RuntimeError('enable assertions')
@lru_cache(None)
def expat(k):
    assert -36*S<=k<=36*S
    # exp(k/S) via positive Taylor at |k|/(32 S) and five squarings
    z=I(abs(k),abs(k))/32
    y=iv(1)
    for j in range(26,0,-1):y=1+y*z/j
    y+=I(0,1)
    for _ in range(5):y=y*y
    return y if k>=0 else 1/y
def exp(x):return I(expat(x.l).l,expat(x.h).h)
@lru_cache(None)
def exprelpoint(k):
    assert -6*S<=k<=6*S
    if abs(k)>S//8:
        return (expat(k)-1)/I(k,k) if k>0 else (1-expat(k))/I(-k,-k)
    z=I(k,k)
    y=iv(1)
    for j in range(16,1,-1):y=1+y*z/j
    return y+I(-1,1)
def exprel(x):return I(exprelpoint(x.l).l,exprelpoint(x.h).h)
def sq(x):return x*x
def root(x):return I(isqrt(x.l*S),isqrt(x.h*S)+1)
def residual(a,t):
    b=root((sq(a)+t)/(1+t))
    z=(1-sq(a))/(1+t)/(a+b)/(1-a*b)
    return log((1+a)/(1-a))-2*z*A(sq(t*z))-2/(a+b)
@lru_cache(None)
def arange(ti):
    t=ti/S
    l=.78;h=.88
    for _ in range(48):
        a=(l+h)/2
        b=sqrt((a*a+t)/(1+t))
        y=(1-a*a)/(1+t)/(a+b)/(1-a*b)
        g=2*atanh(a)-2*(atanh(t*y)/t if t else y)-2/(a+b)
        if g>0:h=a
        else:l=a

    a=int(l*S)
    m,n=a-10**7,a+10**7
    assert residual(I(m,m),I(ti,ti)).h<0<residual(I(n,n),I(ti,ti)).l
    return m,n

def line(t):
    lo=arange(t.h)[0];hi=arange(t.l)[1]
    a=I(lo,hi)
    b=root((sq(a)+t)/(1+t))
    return 2/(a+b),2*a/(1+a*b)+XI,log((1+a)/(1-a)),a,b


D=iv('13.02493')
def lam(t):return t*iv('4e-10')-t*t*iv('1e-7')+iv('3.5733952e-8')
E=iv('3.670914e-8')
XI=iv('5.08e-6')
STEP=iv('.00631272')
H=exp(D)
D2=iv(28)
L2=iv('1.5e-16')
H2=exp(D2)
def geom(x,t,w,d):
    u=exp(-x)
    z=x-w
    e=exp(-t*z)
    j=(1+t)*z*exprel(-t*z)*(1+u)/(1+u*e)
    p=u/(1+u)
    q=u*e/(1+u*e)
    c=1-d+d*(p+q)
    return w-d-c*j,u,z,e,j,p,q,c

def shifted(x,t,w,u):
    def test(offset,scale,step,weight):
        y=x-offset-w+step
        v=u*scale
        return weight*scale*(1+t)*y*exprel(-t*y)*sq(1+u)/(1+v)/(1+v*exp(-t*y))
    return test(D,H,STEP,lam(t))+test(D2,H2,0,L2)
def curvature(x,t,w,d,third=False):
    _,u,z,e,j,p,q,c=geom(x,t,w,d)
    R=e*sq((1+u)/(1+u*e))
    J=(1+t)*(R-z*exprel(-t*z)*(1-u*u*e)/sq(1+u*e))
    a=1-2*p;b=1-2*q
    j1=J+a*j
    j2=(a-b)*J-sq(1+t)*R*b+a*j1
    g=p*(1-p)
    h=q*(1-q)
    if third:
        k=1+t
        rr=R*(a-k*b)
        HH=j2-2*g*j-a*j1
        j3=(2*g-2*k*h)*J+(a-b)*HH-sq(k)*(rr*b+2*k*R*h)+2*g*j1+a*j2
        return d*((1-6*g)*g+k*k*k*(1-6*h)*h)*j-3*d*(a*g+k*k*b*h)*j1+3*d*(g+k*h)*j2-c*j3
    return -d*(a*g+sq(1+t)*b*h)*j+2*d*(g+(1+t)*h)*j1-c*j2


def cost(t,w):
    return sq(w+E)*(lam(t)/(w-STEP)+L2/w)
def val(x,t,w,d):
    p,u,*_=geom(x,t,w,d)
    return p+shifted(x,t,w,u)-cost(t,w)+E
def central(t,w,d,X,a,b):
    x=X+span('-.00008','0')
    u=exp(-x);e=exp(-t*(x-w))
    q=u*e/(1+u*e)
    p=u/(1+u)
    R=e*sq((1+u)/(1+u*e))
    A=1-2*p;B=1-2*q

    aprime=(1+t)*R*((1-d*B)*(A-(1+t)*B)-2*d*(1+t)*q*(1-q))
    slope=XI*(a+w*(1-a*a)/2)+E*aprime
    if curvature(x,t,w,d,True).h>=0:return False
    c=curvature(X,t,w,d)
    if c.l<=0:return False
    low=E*(2-d*b)-cost(t,w)+shifted(X,t,w,exp(-X))-sq(slope)/(2*c)
    if low.l<=0:return False
    x=X+span('-.001','.001')
    u=exp(-x);e=exp(-t*(x-w))
    r=(1+t)*e*sq((1+u)/(1+u*e))
    alpha=r*(1-d*(1-u*e)/(1+u*e))
    return (E*(1+alpha)+shifted(x,t,w,u)-cost(t,w)).l>0 and curvature(x,t,w,d).l>iv('.13').h
def coords(t,w,d,X,a,b):
    if not (iv('1.19').h<w.l<w.h<iv('1.201').l and iv('.95').h<d.l<d.h<iv('.99').l):return False
    if not (iv('2.3').h<X.l<X.h<iv('2.41').l):return False
    if (XI*(a+w*(1-a*a)/2)).h>=iv('5.2e-6').l:return False
    y=34-w-D2
    B=(1-d+2*d*expat(-34*S))*(1+expat(-34*S))
    L1=lam(t)*H/sq(1+exp(D-34))
    L3=L2*H2/sq(1+exp(D2-34))
    z=D2-D+STEP
    F=L3+L1*exp(-t*z)-B*exp(-t*D2)
    if F.l<=0:return False
    H0=w-d+(1+t)*(F*y*exprel(-t*y)-B*D2*exprel(-t*D2)+L1*z*exprel(-t*z))+E-cost(t,w)
    return H0.l>0
count=[0]*3
@lru_cache(None)
def eprim(k):
    v=I(k,k)
    if abs(k)>S//8:
        return (expat(k)-exprelpoint(k))/v if k>0 else (exprelpoint(k)-expat(k))/(-v)
    f=iv(17)/18
    for j in range(16,0,-1):f=iv(j)/(j+1)+f*v/(j+1)
    return f+I(-1,1)

def e1(x):
    a=exp(x.v)
    return Dual(a,a*x.p,a*x.q)
def f1(x):
    h=I(eprim(x.v.l).l,eprim(x.v.h).h)
    return Dual(exprel(x.v),h*x.p,h*x.q)
def sqrt1(x):
    r=root(x.v)
    return Dual(r,x.p/(2*r),x.q/(2*r))
@lru_cache(None)
def dline(l,h):
    a=Dual(I(arange(h)[0],arange(l)[1]),1)
    t=Dual(I(l,h),0,1)
    b=sqrt1((a*a+t)/(1+t))
    z=(1-a*a)/(1+t)/(a+b)/(1-a*b)
    w=2/(a+b)
    d=2*a/(1+a*b)
    G=-2*z*angle(sq(t*z))-w
    at=-G.q/(2*iv(1)/(1-a.v*a.v)+G.p)
    return Dual(w.v,0,w.q+at*w.p),Dual(d.v+XI,0,d.q+at*d.p)

def better(X,T):
    w,d=dline(T.l,T.h)
    t=Dual(T,0,1)
    x=Dual(X,1)
    u=e1(-x)
    z=x-w
    e=e1(-t*z)
    j=(1+t)*z*f1(-t*z)*(1+u)/(1+u*e)
    p=u/(1+u)
    q=u*e/(1+u*e)

    def test(offset,scale,step,weight):
        y=x-offset-w+step
        v=u*scale
        return (1+t)*weight*scale*y*f1(-t*y)*sq(1+u)/(1+v)/(1+v*e1(-t*y))
    sh=test(D,H,STEP,lam(t))+test(D2,H2,0,L2)
    cost=sq(w+E)*lam(t)/(w-STEP)+sq(w+E)*L2/w
    g=w-d-(1-d+d*(p+q))*j+sh-cost+E
    m=(X.l+X.h)//2
    n=(T.l+T.h)//2
    val0=val(I(m,m),I(n,n),*pars(n,n))
    return (val0+g.p*(X-I(m,m))+g.q*(T-I(n,n))).l>0

def checkt(t,test,k=0):
    count[0]+=1
    if test(t,*line(t)):return
    if k>=28:raise RuntimeError(t)
    for s in half(t):checkt(s,test,k+1)
@lru_cache(None)
def pars(a,b):return line(I(a,b))[:2]
def cover(x,t,i,k=0):
    count[i]+=1
    w,d=pars(t.l,t.h)
    if i==1:
        if curvature(x,t,w,d).l>iv('.04').h:return
    elif val(x,t,w,d).l>0:return
    if i==2 and k>=4 and better(x,t):return
    if k>=60:raise RuntimeError((x,t,val(x,t,w,d)))

    factor=15 if x.h<5*S else 60
    if x.h-x.l>factor*(t.h-t.l):
        for v in half(x):cover(v,t,i,k+1)
    else:
        for v in half(t):cover(x,v,i,k+1)
if __name__=="__main__":
    assert (1/iv(".8600055100")-1).h<iv(".163").l
    assert exp(iv("1.201")).h<4*S and exp(iv("2.6")).h<14*S and H.l>10**5*S
    T=span(0,'.163')
    checkt(T,coords);print("line",count,flush=True)
    cover(span('2.15','2.6'),T,1);print("curvature",count,flush=True)
    for l,h in [('1.19','2.15'),('2.6','5'),('5','12'),('12','14'),('14','15'),('15','16'),('16','22'),('22','34')]:
        cover(span(l,h),T,2)
        print("through",h,count,flush=True)


    checkt(T,central);print('primary',count)
