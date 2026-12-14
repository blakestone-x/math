#!/usr/bin/env python3
"""Necessary rational linear inequalities for the nine-chamber fork networks."""
from boxes import F,PI,ERR,WALL,SIDE
from math import factorial
PREC=10**39
TE=F(1,10**36)
def clean(v):return F(round(PREC*v),PREC)

def series(x,name):
    # value, derivative.  Names H=sinc, A=wall area, S=sin, C=cos.
    assert abs(x)<=2 and (name!='A' or abs(x)<=1)
    y=z=F(0)
    for n in range(23):
        e=2*n+int(name in ('A','S'))
        den=factorial(e+{'A':2,'H':1,'S':0,'C':0}[name])
        c=F((-1)**n*(2**e if name=='A' else 1),den)
        y+=c*x**e
        if e:z+=c*e*x**(e-1)
    return y,z


class Vec(dict):
    def __add__(self,b):
        v=Vec(self)
        for i,x in b.items():v[i]=v.get(i,0)+x
        return v
    def __neg__(self):return self*(-1)
    def __sub__(self,b):return self+(-b)
    def __mul__(self,s):return Vec({i:x*s for i,x in self.items()})
    __rmul__=__mul__
    def __truediv__(self,d):return self*F(1,d)


def point(t,w):
    return sum(v*t[i]for i,v in w.items())

def chord(c,r,a,A,b,B):
    # angle (1-s)(a+A.w)+s(b+B.w), at turn center c and radii r
    v0=a+point(c,A);v1=b+point(c,B)
    r0=sum(abs(v)*r[i]for i,v in A.items())
    r1=sum(abs(v)*r[i]for i,v in B.items())
    err=(r0*r0+r0*r1+r1*r1)/6
    z=(v1-v0)/2;m=(v1+v0)/2
    h,dh=series(z,'H')
    for name in ('C','S'):
        t,dt=series(m,name)
        yield h*t,((B-A)*(t*dh)+(A+B)*(h*dt))/2,err

def relaxation(obj,l,u):
    rows=[]
    def add(V,t):rows.append((V,F(t)))
    def eq(V,t=0,err=0):
        add(V,t+err);add(-V,-t+err)
    n=0
    def new():
        nonlocal n
        n+=1
        return Vec({n-1:F(1)})
    var=[new()for _ in range(48)]
    for v,a,b in zip(var,l,u):
        assert -3<a<b<3
        add(v,b);add(-v,-a)
    x,w,K=var[:16],var[16:32],var[32:48]
    add(sum(x,Vec()),F(3901,1000))
    c=[(l[i]+u[i])/2 for i in range(16,32)]
    r=[(u[i]-l[i])/2 for i in range(16,32)]
    assert max(abs(a)+b for a,b in zip(c,r))<1
    def feature(val,grad,err):
        v=new()
        val=clean(val)
        grad=Vec({i:clean(a)for i,a in grad.items()})
        eq(v-sum((w[i]*a for i,a in grad.items()),Vec()),
           val-point(c,grad),err+TE)
        rad=err+TE+sum(abs(a)*r[i]for i,a in grad.items())
        return v,val-rad,val+rad
    def mult(S,T,z=None):
        x0,a,b=S;y0,g,h=T
        if z is None:z=new()
        add(a*y0+g*x0-z,a*g);add(b*y0+h*x0-z,b*h)
        add(z-b*y0-g*x0,-b*g);add(z-a*y0-h*x0,-a*h)
        Q=(a*g,a*h,b*g,b*h)
        return z,min(Q),max(Q)
    def neg(S):
        v,a,b=S
        return -v,-b,-a
    def total(L):
        return tuple(sum(g,z) for g,z in zip(zip(*L),(Vec(),F(0),F(0))))
    st=obj.st;cyc=obj.cyc
    for i in range(8):
        eq(sum((b*v for b,v in zip(obj.B[i],w)),Vec()),PI*obj.load[i]/6,ERR)
    q={i:K[j]for i,j in cyc.items()}
    for i in obj.cut:q[i]=q[i-1]+K[i]
    for i in cyc:eq(K[i]-q[i]+q[(i-1)%8])
    for i,j in st.items():eq(K[j]-q[i]+q[(i-2)%8])
    lengths=[(v,l[i],u[i]) for i,v in enumerate(x)]
    hat=[];cor=[]
    for i in range(16):
        p,a,b=lengths[i]
        mult(lengths[i],(K[i],l[32+i],u[32+i]),w[i])
        sq=new()
        add(sq-(a+b)*p,-a*b)
        for t in (a,(a+b)/2,b):add(-sq+2*t*p,t*t)
        if i<8:
            h,dh=series(c[i],'H')
            hat.append(mult(lengths[i],feature(h,{i:dh},r[i]**2/6)))
        g=1 if i<8 else 2
        v,dv=series(c[i]/g,'A')
        err=(abs(c[i])+r[i])*r[i]**2/(5*g**4)
        act=feature(v/g,{i:dv/(g*g)},err)
        cor.append(mult((sq,a*a,b*b),act)[0])
    U=[Vec({i:F(1)})for i in range(16)]
    def link(e,a,A,b,B):
        return [mult(lengths[e],feature(v,u,err)) for v,u,err in chord(c,r,a,A,b,B)]
    stems={i:link(e,PI/6,U[i],PI/6,U[i]+U[e])for i,e in st.items()}
    sums=[Vec() for _ in range(4)]
    for i in range(8):
        j=(i+1)%8;k=(i+2)%8
        parts=[];arc=Vec()
        if i in cyc:
            a=PI/6;A=U[i];b=(-1+3*WALL[i])*PI/6;B=U[j]
            if i in st:
                e=st[i]
                a-=PI/3;A=A+U[e]
                parts.append(stems[i]);arc+=cor[e]
            if j in obj.cut:
                e=st[k]
                b+=PI/3;B=B+U[e]
            e=cyc[i]
            parts.append(link(e,a,A,b,B));arc+=cor[e]
            if j in obj.cut:
                assert WALL[i]==0
                # Reverse stem k, whose positive wall frame is one quarter-turn ahead.
                p,t=stems[k]
                parts.append([t,neg(p)]);arc-=cor[st[k]]
            for v,(X,Y) in enumerate(parts):
                for P,Q in parts[:v]:
                    arc+=(mult(P,Y)[0]-mult(Q,X)[0])/2
        h=hat[i];g=hat[j]
        if parts:
            X=total([a[0]for a in parts]);Y=total([a[1]for a in parts])
        else:
            X=Y=(Vec(),F(0),F(0))
        def prod(X,Y):return mult(X,Y)[0]
        if WALL[i]:
            sums[SIDE[i]]+=g[0]+X[0]
            sums[SIDE[j]]+=h[0]+Y[0]
            base=prod(h,g)
            if parts:base+=prod(h,X)+prod(g,Y)+prod(X,Y)/2
        else:
            eq(h[0]+Y[0]-g[0])
            sums[SIDE[i]]+=X[0]
            base=(prod(h,X)+prod(g,X))/2
        eq(base+cor[j]-cor[i]-arc,F(1,9))
    for t in sums:eq(t,1)
    return rows,n
