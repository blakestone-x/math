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



m0=V(1,10).a;m1=V(2,13).b
upperD=V(1143,1000).b
masks=list(combinations(range(1,7),4))
counts=[0,0,0]
def longest(bucket):
    labels=list(bucket)
    X={(0,0,2):(0,0,7),(0,0,4):(0,0,5),(0,0,6):(0,0,3)}
    edges={i:{j for j in labels if bucket[i].b<bucket[j].a} for i in labels}
    for u,v in X.items(): edges[u].add(v)
    # Strict orders cannot contain a directed cycle. Score all acyclic chains.
    scores={}
    def visit(u,path):
        if u in path:return 13
        if u in scores:return scores[u]
        m=1
        for v in edges[u]:
            m=max(m,1+visit(v,path|{u}))
            if m>=13:return m
        scores[u]=m
        return m
    return max(visit(i,set()) for i in labels)

def test(x,live):
    sn=(one-x.sq()).rt()
    c=two*x.sq()-one
    w=two*x*sn
    a=x*(four*x.sq()-three)
    try:
        R=one/(two*a)
        X=(one-R.sq()*w.sq()).rt()-R*c
        m=R-X
        D=two*R*x
        if D.b<=S or D.a>=upperD or m.b<=m0 or m.a>=m1:return []
        U=[(one,V(0))]
        for _ in range(7):U.append(cmul(U[-1],(c,w)))
        A=[scale(u,R if j%2==0 else -R)for j,u in enumerate(U)]
        Y=[scale(u,X if j%2==0 else -X)for j,u in enumerate(U)]
    except ArithmeticError:return live
    except ValueError:return []
    keep=[]
    for which in live:
        P=[(0,j,a)for j,a in enumerate(A)]+[(1,j,Y[j])for j in masks[which]]
        ds={};bad=False
        for (f,i,v),(g,j,w) in combinations(P,2):
            d=d2(v,w)
            if d.b<m.sq().a or ((f or g or j-i>1) and d.a>S):bad=True;break
            k=(f,g,abs(j-i))
            if k in ds:
                p=ds[k];d=I(max(p.a,d.a),min(p.b,d.b))
                if d.a>d.b:bad=True;break
            ds[k]=d
        if bad:
            counts[0]+=1;continue
        if distinct(list(ds.values()))>=13:counts[1]+=1
        elif longest(ds)>=13:counts[2]+=1
        else:keep.append(which)
    return keep

stack=[(I(V(965,1000).a,V(991,1000).b),0,list(range(15)))]
n=dep=0
while stack:
    z,k,live=stack.pop();n+=1;dep=max(k,dep)
    live=test(z,live)
    if not live:continue
    if n>10000 or k>=35:
        print("OPEN",n,k,(z.a/S,z.b/S),[masks[i]for i in live],counts);break
    m=(z.a+z.b)//2
    stack.append((I(z.a,m),k+1,live))
    stack.append((I(m,z.b),k+1,live))
else:print("CLOSED",len(masks),n,dep,counts)
