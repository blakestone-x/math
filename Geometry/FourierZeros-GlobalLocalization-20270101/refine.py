"""Rigorous low-frequency refinement after localize.py."""
from localize import *
from harmonics import envelope,limits,mean_cf
from symmetric import kernel
def a(j):return I(1)/(4*j*j-1)
def upper(x):return Box(x.b,x.b)
def lower(x):return Box(x.a,x.a)
def largest(*values):return upper(max(values,key=lambda x:x.b))
def smallest(*values):return upper(min(values,key=lambda x:x.b))
def zero_to(v):
    assert v.b>=0
    return Box(0,v.b)

def gram(x,m):
    return 1+largest(*(sum(x[abs(i-j)]/a(abs(i-j)) for j in range(m) if j!=i)
                        for i in range(m)))

@lru_cache(None)
def cross(m,j):
    return 2*sum(a(m*r)*a(m*r+j)for r in range(1,101))+2*a(m)**2/(3*100**3)

def variance(x):
    return smallest(*(2*sum(t*t for t in x[1:m])+gram(x,m)*block(m)for m in range(2,8)))

def range_x(x):
    hi=[];lo=[]
    for n in range(2,8):
        c,d=poly(n,0),poly(n,1)
        def error(p):return sum(absbox(p[j])*x[j]/a(j) for j in range(1,n))
        hi.append(1-c[0]+error(c))
        lo.append(d[0]-1+error(d))
    return smallest(*lo),smallest(*hi)

def init():
    v=dec(3700)
    y0,y1=dec(927000),dec(1153000)
    _,r,_,A=constants(927000,1153000,3700,4)
    x=[I(0)]+[a(j) for j in range(1,16)]
    for j in range(1,4):x[j]=upper(A[j-1]*v)
    below((1+r*v)**2,1004,1000)
    below(1-1/(1+r*v)/y1.sqrt(),71,1000)
    below(1/y0.sqrt()-1,39,1000)
    below(qr(y0)[0]**2*v,104,100000)
    for i in range(927,1153):
        below(v*P(0,Box(i*S//1000,(i+1)*S//1000)),130,10**6)
    return x,dec(130),dec(1040),dec(39*1000),dec(71*1000),dec(74)

def summary(state):
    x,T,W,l,h,P3=state
    print("mean, variance, range radii, cubic, X[1..5], all x 10^9",
          *[units(t*1000)for t in [T,W,l,h,P3]+x[1:6]])

def contract(state,m,high=None,better=None):
    x,T,W,l,h,P3=state
    W=smallest(W,variance(x))
    G=upper(gram(x,m))
    if high is not None:
        w0,p0=high(x,m)
        W=smallest(W,w0+2*sum(z*z for z in x[1:m]))
    u=zero_to(smallest(dec(4000),(3-2*h)/(1-h)**2*W))
    y=1/(1-h)**2
    C=[None]+[envelope(j,u,h) for j in range(1,7)]
    def angular(j,T):
        if j<3:return T
        below(z*y/((4*j+1)*(4*j+2)),1,2)
        tail=4*y*(z*y)**(2*j)/factorial(4*j)/(2*j+1)
        return smallest(T,(T+tail)/2)
    def fourth(P):
        assert l.a>0 and h.a>=l.b
        return smallest(h*h*W,(h-l)*P+l*h*W)
    E4=fourth(P3)
    E3=(E4*W).sqrt()
    def residual(j,T):
        c,b,d,e=C[j]
        return upper(angular(j,T)/c+absbox(d)*E3+e*E4)
    row=lambda j:6*sum((a(i+j) if i+j>=m else 2*x[i+j])for i in range(1,m))
    pen=largest(*(row(j) for j in range(1,m)))
    Pmax=G*G*kernel(2*m)[2][3]
    if high is not None:Pmax=smallest(Pmax,p0)
    for j in range(1,m):
        weight=6/C[j][1]
        above(weight-pen,0)
        Pmax+=weight**2*residual(j,T)**2/(4*(weight-pen))
    P3=smallest(P3,Pmax,h*W)
    E4=fourth(P3)
    E3=(E4*W).sqrt()
    T=smallest(T,-I(1318)/10**9+W/10**5+I(1972)/1000*P3+I(82)/10*E4)
    if better is not None:T=smallest(T,better(W,l,h,P3))
    above(T,0)
    new=x[:]
    for j in range(1,m+1):
        square=sum(x[i]*x[j-i]for i in range(1,j))+2*sum(x[i]*x[i+j]for i in range(1,m))+G*cross(m,j)
        new[j]=smallest(x[j],residual(j,T)+absbox(C[j][1])*smallest(square,W))
    lnew,hnew=range_x(new)
    return new,T,smallest(W,variance(new)),smallest(l,lnew),smallest(h,hnew),P3

def refine():
    limits()
    s=init()
    summary(s)
    for m in (4,4,4,4,5,5,5,5,5,5,5,5,5):
        s=contract(s,m)
        summary(s)
    return s
if __name__=="__main__":
    refine()
    print("PASS")
