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

def two_circle(a,b,rs,ss):
    l=d2(a,b); h=sub(b,a)
    if l.b<V(1,100).a:raise ValueError
    l=I(max(l.a,V(1,100).a),l.b)
    s=(rs-ss+l)/(two*l)
    t=(rs/l-s.sq()).rt()
    A=add(a,scale(h,s)); B=scale((-h[1],h[0]),t)
    return add(A,B),sub(A,B)


# larger-terminal mixed chart

MLO,MHI,DHI=V(1,10).a,V(2,13).b,V(1143,1000).sq().b
counts=[0,0,0]
CAP=3000
def choices(a,b,c):
    h=a.sq()+b.sq()
    d=(h-c.sq()).rt()
    return [((a*c+b*d)/h,(b*c-a*d)/h),
            ((a*c-b*d)/h,(b*c+a*d)/h)]
def test(s,live):
    x=(one-s.sq()).rt()
    U=two*s*x
    W=one-two*s.sq()
    V2=two*U*W
    W2=one-two*U.sq()
    if not live:return []
    keep=[]
    for j in (3,4,5):
        cur=[b for b in live if b[0]==j]
        if not cur:continue
        try:
            if j==4:
                k=(two*W-one).sq()
                a=two*(k*(U.sq()-W.sq())-W+one)
                b=four*k*U*W+two*U
                c=three-two*(k+W)
            else:
                a=two*U*V2*W2+U.sq()
                b=two*U*(x.sq()-V2.sq())
                c=x.sq()*(one+four*s.sq())-U.sq()-V2.sq()
            lines=choices(a,b,c)
        except ArithmeticError:
            keep.extend(cur);continue
        except ValueError:
            counts[0]+=len(cur);continue
        for sig in (0,1):
            group=[b for b in cur if b[1]==sig]
            if not group:continue
            ev=lines[sig];ce,se=ev
            try:
                if se.b<=0 or se.a>=U.b or ce.b<=V(1,2).a:
                    counts[0]+=len(group);continue
                den=one+four*s.sq()-four*s*x*se-four*s.sq()*ce
                if den.b<V(3,4).a:
                    counts[0]+=len(group);continue
                D2=one/I(max(den.a,V(3,4).a),den.b)
                if D2.b<=S or D2.a>=DHI:
                    counts[0]+=len(group);continue
                D=D2.rt()
                r=D*x
                h=(one-D2*s.sq()).rt()
                m=r-h
                if m.b<=MLO or m.a>=MHI:
                    counts[0]+=len(group);continue
                m=I(max(m.a,MLO),min(m.b,MHI))
                fac=h/r
                E=(D,V(0));P=[None,(V(0),V(0)),E]
                for t in range(2,7):
                    E=scale(cmul(E,ev if t==j else (W,U)),V(-1))
                    P.append(add(P[-1],E))
                if d2(P[1],P[7]).a>S or d2(P[1],P[7]).b<S:
                    counts[1]+=len(group);continue
                Y=[]
                for t in range(2,7):
                    if t==j:continue
                    T=scale(add(P[t-1],P[t+1]),V(1,2))
                    Y.append(add(T,scale(sub(P[t],T),fac)))
                Z=two_circle(P[1],P[6],D2,one)
                O=ints(P[6],P[1])
            except ArithmeticError:
                keep.extend(group);continue
            except ValueError:
                counts[0]+=len(group);continue
            lo=m.sq().a;hi=D2.b
            for q in (0,1):
                curq=[b for b in group if b[2]==q]
                if not curq:continue
                P[0]=Z[q]
                if P[0][1].a>=0 or P[0][0].b<=(D*V(1,2)).a or P[0][0].a>=(D*W).b:
                    counts[1]+=len(curq);continue
                try:
                    N=ints(P[0],P[7])
                except ArithmeticError:
                    keep.extend(curq);continue
                except ValueError:
                    counts[1]+=len(curq);continue
                for jj,k,qq,l,r in curq:
                    J=P+Y+[N[l],O[r]]
                    ds=[]
                    for u,v in combinations(range(len(J)),2):
                        d=d2(J[u],J[v])
                        cap=hi if v<8 and v==u+1 else S
                        if d.a>cap or d.b<lo:
                            counts[1]+=1
                            break
                        ds.append(I(max(lo,d.a),min(cap,d.b)))
                    else:
                        if distinct(ds)>=13:
                            counts[2]+=1
                        else:
                            keep.append((jj,k,qq,l,r))
    return keep

boards=list(product((3,4,5),range(2),range(2),range(2),range(2)))
stack=[(I(V(146,1000).a,V(245,1000).b),0,boards)]
vis=dep=0
while stack:
    s,k,live=stack.pop()
    vis+=1;dep=max(dep,k)
    live=test(s,live)
    if not live:continue
    if vis>=CAP or k>=22:
        print("OPEN",len(boards),vis,dep,counts,s,live)
        raise SystemExit(1)
    a=(s.a+s.b)//2
    stack.extend([(I(a,s.b),k+1,live),(I(s.a,a),k+1,live)])
print("CLOSED",len(boards),vis,dep,counts)
