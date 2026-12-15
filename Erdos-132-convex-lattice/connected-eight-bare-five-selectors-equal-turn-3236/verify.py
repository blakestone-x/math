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


MLO=V(1,10).a
MHI=V(2,13).b
DHI=V(1143,1000).b
types=[("AY",0),("YY",2),("AY",2),("AA",2),("YY",4),("AY",4),
       ("AA",4),("YY",3),("YY",1),("AY",6),("AA",6)]
def index_pairs(mask):
    atoms=[("A",j) for j in range(8)]+[("Y",j) for j in range(1,7) if j!=mask]
    table={}
    for a,b in combinations(range(len(atoms)),2):
        ka,i=atoms[a]
        kb,j=atoms[b]
        table.setdefault((ka+kb,abs(i-j)),(a,b))
    return [table[t] for t in types]
ordered={j:index_pairs(j) for j in range(1,7)}
counts=[0,0,0]
def test(x,live):
    try:
        s=(one-x.sq()).rt()
        c=two*x.sq()-one
        w=two*x*s
        c3=x*(four*x.sq()-three)
        R=one/(two*c3)
        X=(one-R.sq()*w.sq()).rt()-R*c
        m=R-X
        D=two*R*x
        if D.b<=S or D.a>=DHI or m.b<=MLO or m.a>=MHI:return []
        U=[(one,V(0))]
        for _ in range(7):U.append(cmul(U[-1],(c,w)))
        A=[scale(u,R if i%2==0 else -R) for i,u in enumerate(U)]
        Y={j:scale(U[j],X if j%2==0 else -X) for j in range(1,7)}
    except ArithmeticError:return live
    except ValueError:return []
    keep=[]
    m2=m.sq()
    D2=D.sq()
    for mask in live:
        P=A+[Y[j] for j in range(1,7) if j!=mask]
        L=[d2(P[i],P[j]) for i,j in ordered[mask]]
        if all(a.b<b.a for a,b in zip(L,L[1:])):
            counts[0]+=1;continue
        ds=[];bad=False
        for i,j in combinations(range(len(P)),2):
            q=d2(P[i],P[j])
            if q.b<m2.a or ((j>=8 or j-i>1) and q.a>S) or q.a>D2.b:
                bad=True;break
            ds.append(q)
        if bad:counts[1]+=1
        elif distinct(ds)>=13:counts[2]+=1
        else:keep.append(mask)
    return keep
stack=[(I(V(965,1000).a,V(991,1000).b),0,list(range(1,7)))]
n=dep=0
while stack:
    z,k,live=stack.pop();n+=1;dep=max(dep,k)
    live=test(z,live)
    if not live:continue
    if k>=35 or z.b-z.a<2:
        print("OPEN",(z.a/S,z.b/S),live,n,dep,counts)
        raise SystemExit(1)
    m=(z.a+z.b)//2
    stack.append((I(z.a,m),k+1,live))
    stack.append((I(m,z.b),k+1,live))
print("CLOSED",len(ordered),n,dep,counts)
