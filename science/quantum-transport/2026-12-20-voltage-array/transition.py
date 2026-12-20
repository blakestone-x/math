"""Interval test of crossing orientation, Python 3. Uses frontier.py arithmetic."""
import sys
from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parent.parent / "2026-12-20-optimal-bias"))
from frontier import I,S,iv,span,an,log,half
from functools import lru_cache
from math import isqrt
if not __debug__:
    raise RuntimeError("enable assertions")

class D:
    # value, s and u derivatives, mixed derivative
    def __init__(self,v,p=0,q=0,r=0):
        self.v,self.p,self.q,self.r=map(iv,(v,p,q,r))
    def __neg__(self):return D(-self.v,-self.p,-self.q,-self.r)
    def __add__(self,b):
        b=diff(b)
        return D(self.v+b.v,self.p+b.p,self.q+b.q,self.r+b.r)
    __radd__=__add__
    def __sub__(self,b):return self+(-diff(b))
    def __rsub__(self,b):return diff(b)+(-self)
    def __mul__(self,b):
        b=diff(b)
        return D(self.v*b.v,self.p*b.v+b.p*self.v,self.q*b.v+b.q*self.v,
                 self.r*b.v+self.p*b.q+self.q*b.p+self.v*b.r)
    __rmul__=__mul__
    def __truediv__(self,b):
        b=diff(b)
        y=self.v/b.v
        p=(self.p-y*b.p)/b.v
        q=(self.q-y*b.q)/b.v
        r=(self.r-y*b.r-p*b.q-q*b.p)/b.v
        return D(y,p,q,r)
    def __rtruediv__(self,b):return diff(b)/self
def diff(x):return x if isinstance(x,D) else D(x)

def logarithmic(x):
    if isinstance(x,I):return log(x)
    return D(log(x.v),x.p/x.v,x.q/x.v,(x.r-x.p*x.q/x.v)/x.v)

@lru_cache(None)
def series(z):
    assert 0<=z<S
    if z<S//4:
        # 40 terms per derivative, errors below 1 unit
        a=b=c=d=0
        for i in range(39,-1,-1):
            a=(z*a)//S+S*(i+1)//(2*i+3)
            b=(z*b)//S+S*(i+1)//(2*i+3)+2
            c=(z*c)//S+S*(i+1)*(i+2)//(2*i+5)
            d=(z*d)//S+S*(i+1)*(i+2)//(2*i+5)+2
        return an(z),I(a,b+1),I(c,d+1)
    v=I(z,z)
    k=isqrt(z*S)
    t=I(k,k+1)
    a=log((1+t)/(1-t))/(2*t)
    b=(1/(1-v)-a)/(2*v)
    c=(1/((1-v)*(1-v))-3*b)/(2*v)
    return a,b,c

def angle(x):
    z=x.v if isinstance(x,D) else x
    a,p,q=[I(l.l,h.h) for l,h in zip(series(z.l),series(z.h))]
    if isinstance(x,I):return a
    return D(a,p*x.p,p*x.q,p*x.r+q*x.p*x.q)

def terms(s,u):
    v=s*s*u
    q=(s+2*v)/(1+2*s)
    m=(1-s)*(1-s)-v
    n=(1-q)*(1-q)-v
    A1=angle(v/((1-s)*(1-s)))/(1-s)
    A2=angle(v/((1-q)*(1-q)))/(1-q)
    H=2*angle(4*v)+A2-A1
    delta=logarithmic((1+2*s)*(1+2*s)*n/(m*(1-4*v)))/2+A1-A2
    R0=logarithmic(m/(s*s))/2-(1+s)*A1
    return A1,H,s*H-delta,R0

def equations(s,u):
    B,H,E,R0=terms(s,u)
    M=angle(u)
    W=M/s+B
    t=H/W
    R=R0-logarithmic(1-u)/2-M
    return t,t*R+E

def tail(s,u):
    B,H,E,R=terms(D(s,1),D(u,0,1))
    z=1-u
    # z M <= 2e-7, z M^2 <= 4e-6 on 0<z<=1e-8
    zM=span(0,'2e-7')
    zMM=span(0,'4e-6')
    f=span(0,1)  # 1/M
    zMd=(1-zM)/(2*u)
    zW=zM/s+z*B.v
    zT=zW/H.v
    zWq=zMd/s+z*B.q
    Tm=(1/s+f*B.v)/H.v
    Wpm=-1/(s*s)+f*B.p
    return ((zT*H.q-zWq)*(R.p-zT*E.r)-
          zMM*(Tm*H.p-Wpm)*(R.q*f+(1-f)/(2*u)+Tm*E.q))

def cover(s,u,k=0):
    global count,proved
    count+=1
    if (s*s*u-(iv('.25')-s)*(iv('.25')-s)).l>0:return
    if k>=4:
        if u.h==S:
            if tail(s,u).l>0:proved+=1;return
        else:
            t,j=equations(s,u)
            if j.h<0 or j.l>0:return
            t,j=equations(D(s,1),D(u,0,1))
            if (t.q*j.p-t.p*j.q).l>0:proved+=1;return
        if k>=45:raise RuntimeError((s,u))
    if u.h==S or (s.h-s.l)*36*(S-u.l)>(u.h-u.l)*S:
        for v in half(s):cover(v,u,k+1)
    else:
        for v in half(u):cover(s,v,k+1)
count=proved=0
if __name__=='__main__':
    assert log(iv(11)).h<iv("2.4").l<log(iv("11.5")).l
    assert log(iv(400000000)).h<iv(20).l
    s=span('.04','.25')
    upper=S-S//10**8
    for j in range(8):
        a=S-S//10**j
        b=S-S//10**(j+1)
        cover(s,I(a,b))
        print('part',j,count,proved,flush=True)
    cover(s,I(upper,S))
    print('passed',count,proved)
