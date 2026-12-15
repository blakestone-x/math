from dataclasses import dataclass
from math import isqrt
from itertools import combinations, product

S=1<<44
def ceildiv(a,b): return -((-a)//b)
@dataclass(frozen=True)
class I:
    a:int
    b:int
    def __add__(x,y):return I(x.a+y.a,x.b+y.b)
    def __neg__(x):return I(-x.b,-x.a)
    def __sub__(x,y):return x+-y
    def __mul__(x,y):
        z=[x.a*y.a,x.a*y.b,x.b*y.a,x.b*y.b]
        return I(min(z)//S,ceildiv(max(z),S))
    def __truediv__(x,y):
        if y.a<=0:raise ArithmeticError
        hit=[(z*S,w) for z in (x.a,x.b) for w in (y.a,y.b)]
        return I(min(v//w for v,w in hit),max(ceildiv(v,w) for v,w in hit))
    def sq(x):
        a=0 if x.a<=0<=x.b else min(abs(x.a),abs(x.b))
        b=max(abs(x.a),abs(x.b))
        return I(a*a//S,ceildiv(b*b,S))
    def rt(x):
        if x.b<0:raise ValueError
        return I(isqrt(max(0,x.a)*S),isqrt(x.b*S)+1)
def V(a,b=1):return I(a*S//b,ceildiv(a*S,b))
one,two,three,four=map(V,range(1,5))
def add(a,b):return (a[0]+b[0],a[1]+b[1])
def sub(a,b):return (a[0]-b[0],a[1]-b[1])
def scale(a,s):return (a[0]*s,a[1]*s)
def cmul(a,b):return (a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0])
def d2(a,b):
    x,y=sub(a,b);return x.sq()+y.sq()
def ints(a,b):
    h=sub(b,a);l=d2(a,b)
    if l.b<V(1,100).a:raise ValueError
    l=I(max(l.a,V(1,100).a),l.b)
    z=((one-l/four).rt()/l.rt())
    m=scale(add(a,b),V(1,2)); k=scale((-h[1],h[0]),z)
    return add(m,k),sub(m,k)

def distinct(ds):
    # Greedy maximum disjoint interval subset by smallest right endpoint.
    n=0; top=-1
    for u in sorted(ds,key=lambda x:x.b):
        if u.a>top:
            n+=1;top=u.b
    return n

# actual-cut multipin scalar fronts

import sys
K=int(sys.argv[1])
assert K in (1,2)
zero=V(0); half=V(1,2)
MIN=V(1,10).a
MAX=V(112,1000).b
CT=[0,0,0]
boards=[(exc,j) for exc in ((2,4),(2,5)) for j in range(1,7)
        if j not in exc and (K==1 or j in (1,6))]
assert len(boards)==(8 if K==1 else 4)
def beta(m):
    return m*(one-(m*half).sq()).rt(),one-m.sq()*half
def trigs(m):
    u=m*half
    H=three*u-four*u*u.sq()
    G=(one-u.sq()).rt()*(one-four*u.sq())
    if K==1:
        g=G-m
        w=(H.sq()+g.sq()).rt()
        s=H/w;c=g/w
    else:
        s,c=H,G
    D=m*c+(one-(m*s).sq()).rt()
    a=s+(D.sq()-one)/(four*D.sq()*s)
    b=(one-a.sq()).rt()
    sp=a*c-b*s;cp=b*c+a*s
    return s,c,D,sp,cp

def check(m,live):
    try:
        s,c,D,sp,cp=trigs(m)
    except ArithmeticError:return live
    except ValueError:
        CT[0]+=len(live);return []
    if D.a>=V(256,231).b or cp.b<(c.sq()-s.sq()).a or sp.b<=0:
        CT[0]+=len(live);return []
    lo=m.sq().a;hi=D.sq().b
    tt=(cp,sp);SS=(c.sq()-s.sq(),two*s*c)
    sb,cb=beta(m)
    rest=[]
    for exc in ((2,4),(2,5)):
        group=[b for b in live if b[0]==exc]
        if not group:continue
        P=[(zero,zero),(D,zero)]
        E=(D,zero)
        for i in range(1,7):
            R=tt if i in exc else SS
            E=cmul(E,(-R[0],-R[1]))
            P.append(add(P[-1],E))
        Y={}
        for i in range(1,7):
            if i not in exc:
                C=scale(add(P[i-1],P[i+1]),half)
                Y[i]=add(P[i],scale(sub(C,P[i]),m/(D*c)))
        for _,j in group:
            Q=[]
            first=None
            for k in (j-1,j+1):
                if k in Y:
                    R=Y[k]
                else:
                    # Inward: for predecessor use -z, for successor use +z.
                    # Only the true terminal is outward in mode 2.
                    a=-s if k<j else s
                    if K==2 and k in (0,7):a=-a
                    R=add(P[k],scale(cmul(sub(P[j],P[k]),(c,a)),m/D))
                    Q.append(R)
                if k<j:first=R
            p1=add(P[j],cmul(sub(first,P[j]),(cb,sb)))
            p2=add(P[j],cmul(sub(p1,P[j]),(cb,sb)))
            J=P+list(Y.values())+Q+[p1,p2]
            ds=[]
            for i,k in combinations(range(len(J)),2):
                d=d2(J[i],J[k])
                cap=hi if k<8 and k==i+1 else S
                if d.a>cap or d.b<lo:
                    CT[1]+=1
                    break
                ds.append(I(max(lo,d.a),min(cap,d.b)))
            else:
                if distinct(ds)>=13:
                    CT[2]+=1
                else:
                    rest.append((exc,j))
    return rest

stack=[(I(MIN,MAX),0,boards)]
vis=dep=0
while stack:
    m,k,live=stack.pop()
    vis+=1;dep=max(dep,k)
    live=check(m,live)
    if not live:continue
    if vis>=1000 or k>=22:
        print("OPEN",K,len(boards),vis,dep,CT,m,live)
        raise SystemExit(1)
    a=(m.a+m.b)//2
    stack.extend([(I(a,m.b),k+1,live),(I(m.a,a),k+1,live)])
print("CLOSED",K,len(boards),vis,dep,CT)
