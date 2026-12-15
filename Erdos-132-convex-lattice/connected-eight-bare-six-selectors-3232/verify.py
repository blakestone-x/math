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


from sys import argv
K=int(argv[1])
def test(x,live):
    s=(one-x.sq()).rt()
    c=two*x.sq()-one
    w=two*x*s
    c3=x*(four*x.sq()-three)
    g3=(four*c.sq()-one)*w
    try:
        R=one/(two*(c3 if K==1 else g3))
        X=(one-R.sq()*w.sq()).rt()-R*c
        m=R-X
        D=two*R*x
        if D.b<=S or D.a>=V(1143,1000).b or m.b<=V(1,10).a or m.a>=V(2,13).b:return []
        U=[(one,V(0))]
        for _ in range(7):U.append(cmul(U[-1],(c,w)))
        A=[scale(u,R if i%2==0 else -R)for i,u in enumerate(U)]
        Y=[scale(u,X if i%2==0 else -X)for i,u in enumerate(U)if 1<=i<=6]
        Ls,Rs=ints(A[0],A[7]),ints(A[6],A[1])
    except ArithmeticError:return live
    except ValueError:return []
    keep=[]
    for l,r in live:
        P=A+Y+([] if K==1 else [Ls[l],Rs[r]])
        # Original switch-unit branch: wrap = A6 is strictly below unit
        # (equality is already excluded by the regular-nine theorem).
        # Thus it suffices to separate the 11 displayed low distances.
        if K==1:
            ordered=[(1,8),(8,10),(0,9),(0,2),(8,12),(0,11),(0,4),(8,11),(8,9),(0,13),(0,6)]
            L=[d2(P[i],P[j]) for i,j in ordered]
            if all(a.b<b.a for a,b in zip(L,L[1:])):continue
        ds=[];bad=False
        for i,j in combinations(range(len(P)),2):
            q=d2(P[i],P[j])
            if q.b<m.sq().a or ((j>=8 or j-i>1) and q.a>S):bad=True;break
            ds.append(q)
        if not bad and distinct(ds)<13:keep.append((l,r))
    return keep
stack=[(I(V(965,1000).a,V(991,1000).b),0,list(product(range(1 if K==1 else 2),repeat=2)))]
n=dep=0
while stack:
    z,k,live=stack.pop();n+=1;dep=max(dep,k)
    live=test(z,live)
    if not live:continue
    if k>=35:print("OPEN",K,(z.a/S,z.b/S),live);break
    m=(z.a+z.b)//2
    stack.append((I(z.a,m),k+1,live))
    stack.append((I(m,z.b),k+1,live))
else:print("CLOSED",K,n,dep)
