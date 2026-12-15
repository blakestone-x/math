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

pairs=list(combinations((2,4,6),2))
boards=list(product(range(3),range(2),range(2)))
totals=[0,0,0]
def test(c, live):
    try:
        cs=c.sq(); ss=(one-cs).rt()
        g=(four*cs-one)*ss
        a=c*(four*cs-three)
        R=one/(two*g)
        y=three.rt()*g-a
        if y.b<=0 or y.a>=S:return [],0
        r=R*y
        z=(one-R.sq()*ss.sq()).rt()-R*c
        m=r-z
        if m.b<=V(1,10).a or m.a>=V(2,13).b:return [],0
        U=[(one,V(0))]
        for j in range(7):U.append(cmul(U[-1],(c,ss)))
        A=[scale(u,-R if i%2 else r)for i,u in enumerate(U)]
        D=d2(A[0],A[1])
        if D.b<=S or D.a>=V(1143,1000).sq().b:return [],0
        L,B=ints(A[0],A[7]),ints(A[6],A[1])
    except ArithmeticError:
        return live,0
    except ValueError:
        return [],0
    keep=[]
    for j,k,t in live:
        p,q=pairs[j];X=A+[scale(U[p],z),scale(U[q],z),L[k],B[t]]
        m2=m.sq()
        bad=False; ds=[]
        for i,u in enumerate(X):
            for h in range(i):
                d=d2(u,X[h])
                if d.b<m2.a or (i>=8 and d.a>S) or d.a>D.b or (d.a>S and d.b<D.a):
                    bad=True;break
                ds.append(d)
            if bad:break
        if bad:totals[0]+=1
        elif distinct(ds)>=13:totals[1]+=1
        else:keep.append((j,k,t))
    return keep,1
lo,hi=V(939,1000).a,V(985,1000).b
stack=[(I(lo,hi),0,boards)]
n=depth=0
while stack:
    z,k,live=stack.pop();n+=1;depth=max(k,depth)
    live,kind=test(z,live)
    if not live:continue
    assert k<40,(z,live)
    m=(z.a+z.b)//2
    stack.append((I(z.a,m),k+1,live))
    stack.append((I(m,z.b),k+1,live))
print("all closed; interval nodes",n,"maximum depth",depth,"board rejects geometry/ranks",totals[:2])
