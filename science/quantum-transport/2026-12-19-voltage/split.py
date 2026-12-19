"""Two necessary direct bands at a fixed, nonmaximizing voltage."""
from cold import B,Box,fixed,S,power,shift,lambert
from fractions import Fraction as F
from functools import lru_cache
if not __debug__:raise RuntimeError("Run with assertions enabled")

a,d,e,V=map(B,('1.384761418066338','.435086357678693','-1.628695911510822','1.2'))
b=a*V+d-e
r1,r2,r3=map(B,('.256434512624','.632106019171','13.837810331945'))
def hot(x,a=a,d=d):
    t=(a-1)*x+d
    ell=shift(x,t)
    f=1/(1+power(x))
    j=f-1/(1+power(x+ell))
    return (t-ell)*j,x*j,j,f

@lru_cache(None)
def W0(u):
    x=Box(u)
    w=lambert(x)
    z=Box((w.l+w.h)//2)
    t=power(-1-x-z)
    # Newton enclosure via the mean value theorem.
    arg=power(-1-x-w)
    n=z-(z-t)/(1+arg)
    return n

def W(u):
    return Box(W0(u.h).l,W0(u.l).h)

def diff(y,a=a,d=d,e=e):
    h,xj,j,f=hot(V+y,a,d)
    return (a*V+d-e)*f-h-W(a*y+e)

def nmax(x):
    return max(-x.l,x.h)

def partition():
    gap=fixed('1e-10')
    def check(l,u,s):
        y=Box(l,u)
        z=s*diff(y)
        if z.l>0:
            return 1
        assert u-l>fixed('1e-15'),(l/S,u/S,s,z)
        m=(l+u)//2
        return check(l,m,s)+check(m,u,s)
    ends=[0,r1.l,r2.l,r3.l,32*S]
    n=[check(l+(gap if l else 0),u-(gap if u<32*S else 0),(-1)**i)
        for i,(l,u) in enumerate(zip(ends,ends[1:]))]
    print("Sign panels",n,flush=True)

def quadrature():
    xn=list(map(F,['.18343464249564980494','.52553240991632898582',
                  '.79666647741362673959','.96028985649753623168']))
    wn=list(map(F,['.36268378337836198297','.31370664587788728734',
                  '.22238103445337447054','.10122853629037625915']))
    rule=[(s*x,w/2) for x,w in zip(xn,wn) for s in (1,-1)]
    for j in range(16):
        exact=F(1-j%2,j+1)
        approx=sum(w*x**j for x,w in rule)
        assert abs(approx-exact)<F('1e-18')
    out=[B(0)]*4
    ends=[-B(32),V,V+r1,V+r2,V+r3,B(32)]
    nodes=[(B(x),B(w)) for x,w in rule]
    for i,(l,u) in enumerate(zip(ends,ends[1:])):
        n=(u.h-l.l+fixed('.02')-1)//fixed('.02')
        delta=(u-l)/n
        for k in range(n):
            center=l+delta*(2*k+1)/2
            for t,w in nodes:
                x=center+delta*t/2
                if i%2==0:
                    h,xj,j,f=hot(x)
                    vals=[h,xj,j,B(0)]
                else:
                    f=1/(1+power(x))
                    vals=[b*f,V*f,f,-f]
                for idx,value in enumerate(vals):
                    out[idx]+=value*w*delta
    # Cold step integral and derivatives in the retained region.
    def term(u,s,y):
        L=W(u)
        h=L*(1+L/2)/a
        return h,-(h+y*L)/a,B(0),-s*L/a
    for sign,u,s,y in [(1,-e,-1,B(0)),(1,a*r1+e,1,r1),(-1,a*r2+e,1,r2),(1,a*r3+e,1,r3)]:
        for idx,t in enumerate(term(u,s,y)):
            out[idx]+=sign*t
    # Values and each gradient component, including skipped crossing boxes.
    allowance=Box(-fixed('3e-8'),fixed('3e-8'))
    H,Ha,Hd,He=[x+allowance for x in out]
    p=V*H/b
    assert p.h<fixed(".349")
    print("Reference pressure",p,flush=True)
    grad=[Ha-p,Hd-p/V,He+p/V]
    assert max(map(nmax,grad))<fixed('5e-8'),grad
    print("Reference gradient",grad,flush=True)

def witness():
    radius=Box(-fixed('.0005'),fixed('.0005'))
    for y,s in [('.1',1),('.4',-1),('2',1)]:
        z=diff(B(y),a+radius,d+radius,e+radius)
        print("Witness",y,z,flush=True)
        assert (s*z).l>fixed('.0001')
if __name__=='__main__':
    witness()
    partition()
    quadrature()
