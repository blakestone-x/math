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


CAP=1200
MLO,MHI,DHI=V(1,10).a,V(2,13).b,V(1143,1000).sq().b
counts=[0,0,0]
def test(s,live):
    try:
        x=(one-s.sq()).rt()
        U=two*s*x
        W=one-two*s.sq()
        V2=two*U*W
        W2=one-two*U.sq()
        u=(W,U)
        a=two*U*V2*W2+U.sq()
        b=two*U*(x.sq()-V2.sq())
        c=x.sq()*(one+four*s.sq())-U.sq()-V2.sq()
        h=a.sq()+b.sq()
        d=(h-c.sq()).rt()
        choices=[((a*c+b*d)/h,(b*c-a*d)/h),((a*c-b*d)/h,(b*c+a*d)/h)]
    except ArithmeticError:return live
    except ValueError:return []
    keep=[]
    for sig in sorted({b0[0] for b0 in live}):
        group=[b0 for b0 in live if b0[0]==sig]
        ce,se=choices[sig]
        if se.b<=0 or se.a>=U.b or ce.b<=V(1,2).a:
            counts[0]+=len(group);continue
        try:
            F=one+four*s.sq()-four*s*x*se-four*s.sq()*ce
            D2=one/F
            D=D2.rt()
            if D2.b<=S or D2.a>=DHI:
                counts[0]+=len(group);continue
            rho=D*x
            h=(one-D2*s.sq()).rt()
            m=rho-h
            if m.b<=MLO or m.a>=MHI:
                counts[0]+=len(group);continue
            fac=h/rho
        except ArithmeticError:
            keep.extend(group);continue
        except ValueError:
            counts[0]+=len(group);continue
        v=(ce,se)
        m2=m.sq()
        for j in sorted({q[1] for q in group}):
            subg=[g for g in group if g[1]==j]
            E=(D,V(0))
            P=[(V(0),V(0)),E]
            for t in range(1,7):
                E=scale(cmul(E,v if t==j else u),V(-1))
                P.append(add(P[-1],E))
            Y=[]
            for t in range(1,7):
                if t==j:continue
                C=scale(add(P[t-1],P[t+1]),V(1,2))
                Y.append(add(C,scale(sub(P[t],C),fac)))
            try:L=ints(P[0],P[7]);B=ints(P[6],P[1])
            except ArithmeticError:
                keep.extend(subg);continue
            except ValueError:
                counts[0]+=len(subg);continue
            for sg,jj,l,r in subg:
                J=P+Y+[L[l],B[r]]
                ds=[]; bad=False
                for i,k in combinations(range(len(J)),2):
                    q=d2(J[i],J[k])
                    if q.b<m2.a or q.a>D2.b or ((k>=8 or k-i>1) and q.a>S):
                        bad=True;break
                    ds.append(q)
                if bad:counts[1]+=1
                elif distinct(ds)>=13:counts[2]+=1
                else:keep.append((sg,jj,l,r))
    return keep
boards=list(product(range(2),range(2,4),range(2),range(2)))
stack=[(I(0,V(1,4).b),0,boards)]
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
