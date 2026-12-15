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


from sys import argv
K=int(argv[1]);assert K in (1,2)
MLO,MHI,DHI=V(1,10).a,V(2,13).b,V(1143,1000).sq().b
counts=[0,0,0]
CAP=1200
def test(z,live):
    try:
        if K==1:
            s=z;x=(one-s.sq()).rt()
            U=two*s*x
            W=one-two*s.sq()
            V2=two*U*W
            W2=one-two*U.sq()
            a=two*U*V2*W2+U.sq()
            b=two*U*(x.sq()-V2.sq())
            c=x.sq()*(one+four*s.sq())-U.sq()-V2.sq()
            h=a.sq()+b.sq()
            d=(h-c.sq()).rt()
            choices=[((a*c+b*d)/h,(b*c-a*d)/h),((a*c-b*d)/h,(b*c+a*d)/h)]
        else:
            v=z
            if (three*v-four*v*v.sq()).a>=V(1,2).b:return []
            h=(one-v.sq()).rt()
            W=(three.rt()*h+v)/two
            U=(h-three.rt()*v)/two
            x=((one+W)/two).rt()
            s=((one-W)/two).rt()
            D2=one/(one-two*v+four*v.sq())
            choices=[(one-two*v.sq(),two*v*h)]
        u=(W,U)
    except ArithmeticError:return live
    except ValueError:return []
    keep=[]
    for sig in sorted({b[0] for b in live}):
        group=[b for b in live if b[0]==sig]
        ev=choices[sig]
        try:
            if K==1:
                ce,se=ev
                if se.b<=0 or se.a>=U.b or ce.b<=V(1,2).a:
                    counts[0]+=len(group);continue
                D2=one/(one+four*s.sq()-four*s*x*se-four*s.sq()*ce)
            if D2.b<=S or D2.a>=DHI:
                counts[0]+=len(group);continue
            D=D2.rt()
            r=D*x; h=(one-D2*s.sq()).rt()
            m=r-h
            if m.b<=MLO or m.a>=MHI:
                counts[0]+=len(group);continue
            fac=h/r
        except ArithmeticError:
            keep.extend(group);continue
        except ValueError:
            counts[0]+=len(group);continue
        m2=m.sq()
        for j in sorted({b[1] for b in group}):
            subgroup=[b for b in group if b[1]==j]
            miss=(1,j) if K==1 else (2,5)
            E=(D,V(0)); P=[(V(0),V(0)),E]
            for t in range(1,7):
                E=scale(cmul(E,ev if t in miss else u),V(-1))
                P.append(add(P[-1],E))
            Y=[]
            for t in range(1,7):
                if t in miss:continue
                T=scale(add(P[t-1],P[t+1]),V(1,2))
                Y.append(add(T,scale(sub(P[t],T),fac)))
            try:
                if K==1:L=ints(P[0],P[7]);B=ints(P[6],P[1])
            except ArithmeticError:
                keep.extend(subgroup);continue
            except ValueError:
                counts[0]+=len(subgroup);continue
            for sg,jj,l,r in subgroup:
                J=P+Y+([L[l],B[r]] if K==1 else [])
                if K==2:
                    L=[d2(J[i],J[j])for i,j in [(6,11),(8,9),(1,9),(5,7),(8,11),(5,8),(1,5),(8,10),(9,10),(7,8),(2,5)]]
                    if all(a.b<b.a for a,b in zip(L,L[1:])):
                        counts[2]+=1;continue
                ds=[];bad=False
                for a,b in combinations(range(len(J)),2):
                    d2ab=d2(J[a],J[b])
                    if d2ab.b<m2.a or d2ab.a>D2.b or ((b>=8 or b-a>1) and d2ab.a>S):
                        bad=True;break
                    ds.append(d2ab)
                if bad:counts[1]+=1
                elif distinct(ds)>=13:counts[2]+=1
                else:keep.append((sg,jj,l,r))
    return keep
boards=list(product(range(2),(3,5),range(2),range(2))) if K==1 else [(0,0,0,0)]
stack=[(I(0,V(3,10).b if K==1 else V(174,1000).b),0,boards)]
n=dep=0
while stack:
    z,k,live=stack.pop();n+=1;dep=max(dep,k);live=test(z,live)
    if not live:continue
    if n>=CAP or k>=24:
        print("OPEN",K,(z.a/S,z.b/S),live,n,dep,len(stack),counts)
        raise SystemExit(1)
    m=(z.a+z.b)//2
    stack.extend(((I(z.a,m),k+1,live),(I(m,z.b),k+1,live)))
print("CLOSED",K,len(boards),n,dep,counts)
