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
K=int(argv[1]) # 1 actual cut, 2 no cuts
assert K in (1,2)
MLO,MHI,BASE_DHI=V(1,10).a,V(2,13).b,V(1143,1000).sq().b
DHI=V(256,231).sq().b if K==1 else BASE_DHI
CAP=1200
masks=list(combinations(range(1,6),4))
boards=[(j,0,0,0) for j in range(len(masks))] if K==1 else list(product(range(len(masks)),range(2),range(2),range(2)))
counts=[0,0,0]
def cross(a,b):return a[0]*b[1]-a[1]*b[0]
def test(x,live):
    try:
        s=(one-x.sq()).rt()
        c=two*x.sq()-one
        w=two*x*s
        g=x*(four*x.sq()-three)
        R=one/(two*g)
        D=two*R*x
        D2=D.sq()
        X=(one-R.sq()*w.sq()).rt()-R*c
        m=R-X
        if D2.b<=S or D2.a>=DHI or m.b<=MLO or m.a>=MHI:return []
        m2=m.sq()
        span2=(two*R*w).sq()
        U=[(one,V(0))]
        for _ in range(6):U.append(cmul(U[-1],(c,w)))
        A=[scale(u,R if k%2==0 else -R)for k,u in enumerate(U)]
        Y=[scale(u,X if k%2==0 else -X)for k,u in enumerate(U)]
        P0=two_circle(A[0],A[5],D2,one) if K==2 else []
        B=ints(A[5],A[0]) if K==2 else []
    except ArithmeticError:return live
    except ValueError:return []
    keep=[]
    for j,u,l,r in live:
        if K==1:
            P=A+[Y[k] for k in masks[j]]
            nact=7
        else:
            Z=P0[u]
            try:
                if cross(sub(A[0],Z),sub(A[0],A[1])).b<=0 or d2(Z,A[1]).b<=span2.a:
                    counts[0]+=1;continue
                L=ints(Z,A[6])
            except ArithmeticError:
                keep.append((j,u,l,r));continue
            except ValueError:
                counts[0]+=1;continue
            P=[Z]+A+[Y[k]for k in masks[j]]+[L[l],B[r]]
            nact=8
        ds=[]; bad=False
        for a,b in combinations(range(len(P)),2):
            q=d2(P[a],P[b])
            if q.b<m2.a or q.a>D2.b or ((b>=nact or b-a>1) and q.a>S):
                bad=True;break
            ds.append(q)
        if bad:counts[1]+=1
        elif distinct(ds)>=13:counts[2]+=1
        else:keep.append((j,u,l,r))
    return keep
stack=[(I(V(965,1000).a,V(991,1000).b),0,boards)]
n=dep=0
while stack:
    z,k,live=stack.pop();n+=1;dep=max(k,dep);live=test(z,live)
    if not live:continue
    if n>=CAP or k>=24:
        print("OPEN",K,(z.a/S,z.b/S),live,n,dep,len(stack),counts)
        raise SystemExit(1)
    m=(z.a+z.b)//2
    stack.extend(((I(z.a,m),k+1,live),(I(m,z.b),k+1,live)))
print("CLOSED",K,len(boards),n,dep,counts)
