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


CAP=1200
MLO,MHI,DHI=V(1,10).a,V(2,13).b,V(1143,1000).sq().b
boards=list(product(range(2),repeat=3))
counts=[0,0,0]
def asinlo(z):
    q=z.sq()
    return z*(one+q/V(6)+V(3,40)*q.sq()+V(5,112)*q.sq()*q)
def test(s,live):
    try:
        x=(one-s.sq()).rt()
        U=two*s*x
        W=one-two*s.sq()
        V2=two*U*W
        W2=one-two*U.sq()
        a=four*W.sq()-two*W-one
        u=(W,U)
        A=four*s.sq()-two*a*W2
        B=two*a*V2+four*s*x
        C=four*s.sq()-a.sq()
        h=A.sq()+B.sq()
        d=(h-C.sq()).rt()
        choices=[((A*C+B*d)/h,(B*C-A*d)/h),((A*C-B*d)/h,(B*C+A*d)/h)]
    except ArithmeticError:return live
    except ValueError:return []
    keep=[]
    for sig in sorted({b[0] for b in live}):
        group=[b for b in live if b[0]==sig]
        ce,se=choices[sig]
        if se.b<=0 or se.a>=U.b or ce.b<=V(1,2).a:
            counts[0]+=len(group);continue
        try:
            F=one+four*s.sq()-four*s*x*se-four*s.sq()*ce
            ang=cmul((W2,V2),(ce,se))
            Wr=one+a.sq()-two*a*ang[0]
            F=I(max(F.a,Wr.a),min(F.b,Wr.b))
            if F.a>F.b:
                counts[0]+=len(group);continue
            D2=one/F
            if D2.b<=S or D2.a>=DHI:
                counts[0]+=len(group);continue
            D=D2.rt()
            rho=(one-one/D).rt()/two.rt()
            if (V(8)*asinlo(s)+two*asinlo(se)+four*asinlo(rho)).a>V(22,7).b:
                counts[0]+=len(group);continue
            r=D*x
            h=(one-D2*s.sq()).rt()
            m=r-h
            if m.b<=MLO or m.a>=MHI:
                counts[0]+=len(group);continue
            R=D/(two*x)
            X=R-m
            h1=(x,s)
            h3=cmul(h1,u)
            h5=cmul(h3,u)
            def reflect(v):return (-v[0],v[1])
            def negconj(v):return (v[0],-v[1])
            Q=[scale(negconj(h5),V(-1)),negconj(h3),scale(negconj(h1),V(-1))]
            Q+=list(map(reflect,reversed(Q)))
            C1=[scale(q,R) for q in Q]
            P0=add(C1[0],scale(negconj(ang),D))
            P=[P0]+C1+[reflect(P0)]
            Y=[scale(q,X)for q in Q[1:5]]
            def axis(z):
                a=(one-z[0].sq()).rt()
                return [(V(0),z[1]+a),(V(0),z[1]-a)]
            L,Bb=axis(P[0]),axis(P[1])
        except ArithmeticError:
            keep.extend(group);continue
        except ValueError:
            counts[0]+=len(group);continue
        m2=m.sq()
        for sg,l,b in group:
            J=P+Y+[L[l],Bb[b]]
            ds=[];bad=False
            for i,k in combinations(range(len(J)),2):
                q=d2(J[i],J[k])
                if q.b<m2.a or q.a>D2.b or ((k>=8 or k-i>1) and q.a>S):
                    bad=True;break
                ds.append(q)
            if bad:counts[1]+=1
            elif distinct(ds)>=13:counts[2]+=1
            else:keep.append((sg,l,b))
    return keep
stack=[(I(0,V(3,10).b),0,boards)]
n=dep=0
while stack:
    z,k,live=stack.pop();n+=1;dep=max(dep,k);live=test(z,live)
    if not live:continue
    if n>=CAP or k>=22:
        print("OPEN",(z.a/S,z.b/S),live,n,dep,len(stack),counts)
        raise SystemExit(1)
    m=(z.a+z.b)//2
    stack.extend(((I(z.a,m),k+1,live),(I(m,z.b),k+1,live)))
print("CLOSED",len(boards),n,dep,counts)
