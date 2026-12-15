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

# charts

import sys
K=int(sys.argv[1])
assert K in (1,2)
zero=V(0); half=V(1,2)
MIN=V(1,10).a
MAX=V(112,1000).b if K==1 else V(2,13).b
# (smaller-turn pair, terminal extra arc mode OR marked wrap+ordinary flags, midpoint mode)
if K==1:
    boards=[((1,3),5,0),((1,4),3,0),((1,4),5,0),((1,5),3,0)]
else:
    boards=[(pair,op,mid) for pair in [(2,4),(2,5)] for mid in pair
            for op in ([(0,u,v) for u,v in product(range(2),repeat=2)]+
                       ([(1,u,-1) for u in range(2)]+[(1,-1,v) for v in range(2)] if pair==(2,4) else []))]
def pars(m,s):
    c=(one-s.sq()).rt()
    D=m*c+(one-(m*s).sq()).rt()
    return c,D
def beta(m):
    return m*(one-(m*half).sq()).rt(),one-m.sq()*half
def qsc(m,s):
    sb,cb=beta(m)
    h=m*s;k=(one-h.sq()).rt()
    return sb*k+cb*h, cb*k-sb*h
def eq(m,s):
    c,D=pars(m,s);u,v=qsc(m,s)
    return V(8)*s*u*(c*v-s*u)-one+one/D.sq()
def bracket(m):
    a=V(146,1000).a; b=V(245,1000).b
    if eq(m,I(a,a)).a>0 or eq(m,I(b,b)).b<0:return None
    lo=a;hi=b
    for j in range(18):
        t=(lo+hi)//2
        if eq(m,I(t,t)).b<0:lo=t
        else:hi=t
    a=lo;lo=V(146,1000).a;hi=b
    for j in range(18):
        t=(lo+hi)//2
        if eq(m,I(t,t)).a>0:hi=t
        else:lo=t
    return I(a,hi)
def trigs(m):
    if K==1:
        u=m*half
        h=three*u-four*u*u.sq()
        g=(one-u.sq()).rt()*(one-four*u.sq())-m
        w=(h.sq()+g.sq()).rt()
        s=h/w;c=g/w
        D=m*c+(one-(m*s).sq()).rt()
        a=s+(D.sq()-one)/(four*D.sq()*s)
        b=(one-a.sq()).rt()
        sp=a*c-b*s;cp=b*c+a*s
        cp2=((one+cp)*half).rt()
    else:
        s=bracket(m)
        if s is None:raise ValueError
        c,D=pars(m,s)
        h,cp2=qsc(m,s)
        sp=two*h*cp2;cp=one-two*h.sq()
    return s,c,D,sp,cp,cp2
def around(P,i,j,rot):
    return add(P[i],cmul(sub(P[j],P[i]),rot))
def solve(m,live):
    try:
        s,c,D,sp,cp,cp2=trigs(m)
    except ArithmeticError:return live
    except ValueError:
        CT[0]+=len(live);return []
    if K==1 and D.a>=V(256,231).b or cp.b<((c.sq()-s.sq()).a) or sp.b<=0:
        CT[0]+=len(live);return []
    lo=m.sq().a; hi=D.sq().b
    S2=(c.sq()-s.sq(),two*s*c)
    tt=(cp,sp);rest=[]
    for pair in sorted({b[0] for b in live}):
        group=[b for b in live if b[0]==pair]
        P=[(zero,zero),(D,zero)];E=(D,zero)
        for j in range(1,7):
            r=tt if j in pair else S2
            E=cmul(E,(-r[0],-r[1]))
            P.append(add(P[-1],E))
        Y={}
        for j in range(1,7):
            if j not in pair:
                C=scale(add(P[j-1],P[j+1]),half)
                Y[j]=add(P[j],scale(sub(C,P[j]),m/(D*c)))
        for _,op,mid in group:
            try:
                extra=[]
                if K==1:
                    j=op
                    if j==5 and pair==(1,4):
                        # Old endpoint is the actual mixed minimum at P4 unit from P5.
                        a=add(P[4],scale(cmul(sub(P[5],P[4]),(c,-s)),m/D))
                        extra.append(a)
                    else:
                        a=Y[j-1]
                        if j==3 and pair==(1,4):
                            # Add the right arc endpoint, the actual mixed minimum of P4.
                            extra.append(add(P[4],scale(cmul(sub(P[3],P[4]),(c,s)),m/D)))
                    sb,cb=beta(m)
                    a1=add(P[j],cmul(sub(a,P[j]),(cb,sb)))
                    a2=add(P[j],cmul(sub(a1,P[j]),(cb,sb)))
                    extra.extend([a1,a2])
                else:
                    a=scale(add(sub(P[mid-1],P[mid]),sub(P[mid+1],P[mid])),one/(two*D*cp2))
                    extra.append(add(P[mid],a))
                    w,u,v=op
                    if w and (d2(P[0],P[6]).a>S or d2(P[0],P[6]).b<S):
                        CT[1]+=1;continue
                    if u>=0:extra.append(ints(P[0],P[7])[u])
                    if v>=0:extra.append(ints(P[6],P[1])[v])
                J=P+list(Y.values())+extra
                ds=[];bad=False
                for i,j in combinations(range(len(J)),2):
                    d=d2(J[i],J[j])
                    isdia=j<8 and j==i+1
                    b=hi if isdia else S
                    if d.b<lo or d.a>b:
                        bad=True;break
                    ds.append(I(max(d.a,lo),min(d.b,b)))
                if bad:CT[1]+=1
                elif distinct(ds)>=13:CT[2]+=1
                else:rest.append((pair,op,mid))
            except ArithmeticError:rest.append((pair,op,mid))
            except ValueError:CT[1]+=1
    return rest
CT=[0,0,0]
stack=[(I(MIN,MAX),0,boards)]
vis=dep=0
while stack:
    m,k,live=stack.pop()
    vis+=1;dep=max(dep,k)
    live=solve(m,live)
    if not live:continue
    if vis>=1700 or k>=23:
        print("OPEN",K,len(boards),vis,dep,CT,m,live)
        raise SystemExit(1)
    a=(m.a+m.b)//2
    stack.extend([(I(a,m.b),k+1,live),(I(m.a,a),k+1,live)])
print("CLOSED",K,len(boards),vis,dep,CT)
