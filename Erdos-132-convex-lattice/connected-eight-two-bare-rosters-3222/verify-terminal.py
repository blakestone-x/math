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

def test(c,live):
    try:
        cs=c.sq(); ss=(one-cs).rt()
        g=(four*cs-one)*ss
        a=c*(four*cs-three)
        R=one/(two*g)
        y=three.rt()*g-a
        if y.b<=0:return []
        r=R*y
        M=[(one,V(0))]
        for j in range(6):M.append(cmul(M[-1],(c,ss)))
        A=[None]+[scale(u,-r if i%2 else R) for i,u in enumerate(M)]
        D=d2(A[1],A[2])
        if D.b<=S or D.a>=V(1143,1000).sq().b:return []
        if any(d2(A[i],A[j]).b < V(1,100).a for i,j in combinations(range(1,8),2)):return []
        P=two_circle(A[1],A[6],D,one)
        X=ints(A[6],A[1])
    except ArithmeticError:return live
    except ValueError:return []
    ret=[]
    for sign in sorted({b[0] for b in live}):
        A[0]=P[sign]
        # P0 is not an original diameter neighbor of P3…P7 and is
        # not unit from P3 in this branch. Do not use strict unit
        # inequality unless interval establishes actual impossibility.
        if any(d2(A[0],A[j]).a>S for j in range(2,8)):
            continue
        try:Y=ints(A[0],A[7])
        except ArithmeticError:
            ret.extend(b for b in live if b[0]==sign);continue
        except ValueError:
            continue
        for pairidx in sorted({b[1] for b in live if b[0]==sign}):
            p,q=idx_pairs[pairidx]
            bs=[b for b in live if b[:2]==(sign,pairidx)]
            try:mp,U=selected(A,p,D);mq,VV=selected(A,q,D)
            except ArithmeticError:
                ret.extend(bs);continue
            except ValueError:
                continue
            lo,hi=max(mp.a,mq.a),min(mp.b,mq.b)
            if lo>hi or hi<=V(1,10).a or lo>=V(2,13).b:
                counts[0]+=len(bs);continue
            m=I(lo,hi).sq()
            for J,K,L,H in bs:
                Pts=A+[U,VV,Y[L],X[H]]
                ds=[]; bad=False
                for i,pt in enumerate(Pts):
                    for h in range(i):
                        d=d2(pt,Pts[h])
                        if d.b<m.a or (i>=8 and d.a>S) or d.a>D.b or (d.a>S and d.b<D.a):
                            bad=True;break
                        ds.append(d)
                    if bad:break
                if bad:counts[1]+=1
                elif distinct(ds)>=13:counts[2]+=1
                else:ret.append((J,K,L,H))
    return ret

stack=[(I(V(707,1000).a,V(985,1000).b),0,boards)]
n=dep=0
while stack:
    z,k,live=stack.pop(); n+=1; dep=max(dep,k)
    live=test(z,live)
    if not live:continue
    assert k<30,(z,live)
    m=(z.a+z.b)//2
    stack.append((I(z.a,m),k+1,live))
    stack.append((I(m,z.b),k+1,live))
print(n,dep,counts)
