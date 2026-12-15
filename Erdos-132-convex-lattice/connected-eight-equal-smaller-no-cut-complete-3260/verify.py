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

# no-cut multipin chart

from itertools import product
zero=V(0); half=V(1,2)
H0,H1=V(146,1000).a,V(471,1000).b
T0,T1=V(146,1000).a,V(245,1000).b
M0,M1=V(1,10).a,V(2,13).b
CT=[0,0,0]

def trigo(x):
    c=(one-x.sq()).rt()
    return (one-two*x.sq(),two*x*c),c

def residual(h,s):
    (c,v),_=trigo(h)
    x=(one-s.sq()).rt()
    return four*s.sq()*((one+two*c).sq()-one)+four*s*(v*x-c*s)-one

def bracket(h):
    a,b=T0,T1
    if residual(h,I(a,a)).a>0 or residual(h,I(b,b)).b<0:
        return None
    l,r=a,b
    for _ in range(21):
        t=(l+r)//2
        if residual(h,I(t,t)).b<0:l=t
        else:r=t
    lo=l;l,r=a,b
    for _ in range(21):
        t=(l+r)//2
        if residual(h,I(t,t)).a>0:r=t
        else:l=t
    return I(lo,r)

def check(h,live):
    s=bracket(h)
    if s is None:
        CT[0]+=len(live);return []
    try:
        (c,j),x=trigo(s)
        (cv,hv),y=trigo(h)
        t=h*x-y*s
        if t.b<=0 or t.a>=s.b:
            CT[0]+=len(live);return []
        t=I(max(0,t.a),min(t.b,s.b))
        u=y*x+h*s
        (d,k)=(one-two*t.sq(),two*t*u)
        den=one-V(8)*s*t*y
        if den.b<V(3,4).a:
            CT[0]+=len(live);return []
        D=(one/I(max(den.a,V(3,4).a),den.b)).rt()
        m=D*x-(one-(D*s).sq()).rt()
        if m.b<=M0 or m.a>=M1 or D.b<=S or D.a>=V(1143,1000).b:
            CT[0]+=len(live);return []
        m=I(max(M0,m.a),min(M1,m.b))
        E=(D,zero);P=[(zero,zero),E]
        for i in range(1,7):
            R=(d,k) if i in (2,4) else (c,j)
            E=cmul(E,(-R[0],-R[1]))
            P.append(add(P[-1],E))
        W=d2(P[0],P[6])
        if W.a>S or W.b<S:
            CT[1]+=len(live);return []
        Y=[]
        for i in (1,3,5,6):
            C=scale(add(P[i-1],P[i+1]),half)
            Y.append(add(P[i],scale(sub(C,P[i]),m/(D*x))))
        N=ints(P[0],P[7])
        O=ints(P[6],P[1])
    except ArithmeticError:
        return live
    except ValueError:
        CT[1]+=len(live);return []
    low=m.sq().a;high=D.sq().b
    rest=[]
    for a,b in live:
        J=P+Y+[N[a],O[b]]
        ds=[]
        for i,j in combinations(range(len(J)),2):
            d=d2(J[i],J[j])
            cap=high if j<8 and j==i+1 else S
            if d.a>cap or d.b<low:
                CT[1]+=1
                break
            ds.append(I(max(low,d.a),min(cap,d.b)))
        else:
            if distinct(ds)>=13:
                CT[2]+=1
            else:
                rest.append((a,b))
    return rest

stack=[(I(H0,H1),0,list(product(range(2),repeat=2)))]
vis=dep=0
while stack:
    h,k,live=stack.pop()
    vis+=1;dep=max(dep,k)
    live=check(h,live)
    if not live:continue
    if vis>=1500 or k>=22:
        print("OPEN",4,vis,dep,CT,h,live)
        raise SystemExit(1)
    a=(h.a+h.b)//2
    stack.extend([(I(a,h.b),k+1,live),(I(h.a,a),k+1,live)])
print("CLOSED",4,vis,dep,CT)
