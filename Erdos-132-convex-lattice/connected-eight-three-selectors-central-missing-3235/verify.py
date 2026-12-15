from dataclasses import dataclass
from math import isqrt
from itertools import combinations, product
from sys import argv
K=int(argv[1])
assert K in (1,2)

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

idx_pairs=list(combinations(range(1,7),2))
boards=list(product(range(2),range(len(idx_pairs)),range(2),range(2)))
counts=[0,0,0]
def two_circle(a,b,rs,ss):
    l=d2(a,b); h=sub(b,a)
    s=(rs-ss+l)/(two*l)
    t=(rs/l-s.sq()).rt()
    A=add(a,scale(h,s)); B=scale((-h[1],h[0]),t)
    return add(A,B),sub(A,B)

def selected(A,j,D):
    L,U,R=A[j-1:j+2]
    c=d2(L,R)/four
    radial=(D-c).rt()
    unit=(one-c).rt()
    return radial-unit,add(scale(add(L,R),V(1,2)),scale(sub(U,scale(add(L,R),V(1,2))),unit/radial))


m0=V(1,10).a;m1=V(2,13).b
maxds=V(1143,1000).sq().b
cnt=[0,0,0]
def enough(ds,keys):
    # Two original strict inequalities not requiring separated intervals:
    # A>B makes P1P3 shorter than P0P2; missing P2P5 is shorter than marked P0P3.
    E=[[] for _ in ds]; deg=[0]*len(ds)
    special={((1,3),(0,2)),((2,5),(0,3))}
    for i,p in enumerate(ds):
        for j,q in enumerate(ds):
            if p.b<q.a or (keys[i],keys[j]) in special:
                E[i].append(j);deg[j]+=1
    stack=[i for i,g in enumerate(deg) if not g]; h=[1]*len(ds); used=0
    while stack:
        i=stack.pop();used+=1
        for j in E[i]:
            h[j]=max(h[j],1+h[i]);deg[j]-=1
            if not deg[j]:stack.append(j)
    return used<len(ds) or max(h)>=13

def test(v,live):
    try:
        c=(one-v.sq()).rt()
        alpha=((three.rt()*c+v)/two,(c-three.rt()*v)/two)
        beta=(one-two*v.sq(),two*v*c)
        ds=one/(one-two*v+four*v.sq())
        if ds.b<=S or ds.a>=maxds:return []
        D=ds.rt()
        A=[(V(0),V(0)),(D,V(0))]
        E=(D,V(0))
        for t in [alpha,beta,alpha,alpha,beta,alpha]:
            E=scale(cmul(E,t),V(-1))
            A.append(add(A[-1],E))
    except ArithmeticError:
        return live
    except ValueError:
        return []
    ret=[]
    for pivots in live:
        try:
            chosen=[selected(A,p,ds) for p in pivots[:3]]
            lo=max(t[0].a for t in chosen); hi=min(t[0].b for t in chosen)
            if lo>hi or hi<=m0 or lo>=m1:
                cnt[0]+=1;continue
            m=I(lo,hi).sq()
        except ArithmeticError:
            ret.append(pivots);continue
        except ValueError:
            continue
        try:
            o=(ints(A[0],A[7]),ints(A[6],A[1]))
            site=[o[pivots[3]][pivots[4]]] if K==1 else [o[0][pivots[3]],o[1][pivots[4]]]
        except ArithmeticError:
            ret.append(pivots);continue
        except ValueError:continue
        pts=A+[t[1] for t in chosen]+site
        bad=False; lengths=[]; keys=[]
        for j,p in enumerate(pts):
            for i in range(j):
                v=d2(p,pts[i])
                if v.b<m.a or ((j>=8 or j-i>1) and v.a>S) or v.a>ds.b:
                    bad=True;break
                lengths.append(v);keys.append((i,j))
            if bad:break
        if bad:cnt[1]+=1
        elif distinct(lengths)>=13 or (K==1 and enough(lengths,keys)):cnt[2]+=1
        else:ret.append(pivots)
    return ret

stack=[(I(0,V(1,2).b),0,[p+(j,h) for p in combinations((1,3,4,6),3) for j,h in product(range(2),repeat=2)])]
n=dep=0
while stack:
    z,k,live=stack.pop();n+=1;dep=max(dep,k)
    live=test(z,live)
    if not live:continue
    assert k<30,(z,live)
    m=(z.a+z.b)//2
    stack.append((I(z.a,m),k+1,live))
    stack.append((I(m,z.b),k+1,live))
print(K,n,dep,cnt)
