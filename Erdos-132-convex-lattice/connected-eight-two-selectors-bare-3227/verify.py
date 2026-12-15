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

idx_pairs=list(combinations(range(1,7),2))
boards=list(product(range(2),range(len(idx_pairs)),range(2),range(2)))
counts=[0,0,0]
def two_circle(a,b,rs,ss):
    l=d2(a,b); h=sub(b,a)
    if l.b<V(1,100).a:raise ValueError
    l=I(max(l.a,V(1,100).a),l.b)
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


C0=V(899,1000).a
C1=V(962,1000).b
Y0=V(1,10).a
Y1=V(10).b
M0=V(1,10).a
M1=V(2,13).b
QLO=V(1,100).a
DSHI=V(1143,1000).sq().b
def flag_d(d, D, diameter=False, unit=False, isolated=False, low=QLO):
    if d.b<low:return True
    if diameter:return d.b<D.a or d.a>D.b
    if unit:return d.b<S or d.a>S
    return d.a>S or (d.a>D.b)
def base(c,y,j):
    cs=c.sq(); ss=(one-cs).rt()
    a=c*(four*cs-three)
    a=I(max(-S,a.a),min(S,a.b))
    rad=one+y.sq()+two*y*a
    if rad.b<V(1,4).a:return None
    R=one/I(max(rad.a,V(1,4).a),rad.b).rt()
    r=R*y
    if (two*ss*R).a>S or (two*ss*r).a>S:return None
    D=(one+y.sq()+two*y*c)*R.sq()
    if D.b<=S or D.a>=DSHI:return None
    M=[(one,V(0))]
    for i in range(7-j):M.append(cmul(M[-1],(c,ss)))
    A=[None]*j+[scale(u,-r if i%2 else R) for i,u in enumerate(M)]
    if any(flag_d(d2(A[i],A[h]),D,diameter=i-h==1,unit=i-h==3) for i,h in product(range(j,8),repeat=2) if i>h):
        return None
    return A,D
def test(c,y,j,live):
    try:
        init=base(c,y,j)
        if init is None:return []
        A,D=init
        P=ints(A[3],A[6])
        Q=two_circle(A[2],A[7],D,one) if j==2 else ints(A[4],A[7])
    except ArithmeticError:return live
    except ValueError:return []
    ret=[]
    for L,H,Z in sorted({b[:3] for b in live}):
        phases=[b for b in live if b[:3]==(L,H,Z)]
        A[0],A[1]=P[L],Q[H]
        if flag_d(d2(A[0],A[1]),D,diameter=True):continue
        if any(flag_d(d2(A[i],A[h]),D,diameter=i-h==1) for i in range(j,8) for h in (0,1)):
            continue
        if j==3:
            try:A[2]=two_circle(A[1],A[3],D,D)[Z]
            except ArithmeticError:
                ret.extend(phases);continue
            except ValueError:continue
            if any(flag_d(d2(A[i],A[2]),D,diameter=i==3) for i in range(3,8)):continue
            if flag_d(d2(A[0],A[2]),D):continue
        try:Y=ints(A[0],A[7]);X=ints(A[6],A[1])
        except ArithmeticError:
            ret.extend(phases);continue
        except ValueError:continue
        for K in sorted({b[3] for b in phases}):
            p,q=idx_pairs[K]
            bs=[b for b in phases if b[3]==K]
            try:mp,U=selected(A,p,D);mq,VV=selected(A,q,D)
            except ArithmeticError:
                ret.extend(bs);continue
            except ValueError:
                continue
            lo,hi=max(mp.a,mq.a),min(mp.b,mq.b)
            if lo>hi or hi<=M0 or lo>=M1:
                counts[0]+=len(bs);continue
            m=I(lo,hi).sq()
            for row in bs:
                Pts=A+[U,VV,Y[row[4]],X[row[5]]]
                ds=[]; bad=False
                for i,pt in enumerate(Pts):
                    for h in range(i):
                        d=d2(pt,Pts[h])
                        if d.b<m.a or ((i>=8 or i-h>1) and d.a>S) or d.a>D.b:
                            bad=True;break
                        ds.append(d)
                    if bad:break
                if bad:counts[1]+=1
                elif distinct(ds)>=13:counts[2]+=1
                else:ret.append(row)
    return ret

j=2
boards=list(product(range(2),range(2),range(1 if j==2 else 2),range(len(idx_pairs)),range(2),range(2)))
stack=[(I(C0,C1),I(Y0,Y1),0,boards)]
n=dep=0
while stack:
    c,y,k,live=stack.pop(); n+=1; dep=max(dep,k)
    live=test(c,y,j,live)
    if not live:continue
    if n%1024==1: print("checkpoint",j,n,k,len(live),len(stack),flush=True)
    if k>=44:
        print("OPEN",j,c,y,k,live,flush=True);break
    if (c.b-c.a)*20>=y.b-y.a:
        m=(c.a+c.b)//2
        stack.append((I(c.a,m),y,k+1,live))
        stack.append((I(m,c.b),y,k+1,live))
    else:
        m=(y.a+y.b)//2
        stack.append((c,I(y.a,m),k+1,live))
        stack.append((c,I(m,y.b),k+1,live))
else:print("CLOSED",j,n,dep,counts)
