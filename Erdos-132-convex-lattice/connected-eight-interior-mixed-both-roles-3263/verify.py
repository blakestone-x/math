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

# both strict mixed interior roles

from itertools import product
zero=V(0); half=V(1,2)
L0,L1=0,S
S0,S1=V(146,1000).a,V(245,1000).b
M0,M1=V(1,10).a,V(2,13).b
CT=[0,0,0]
def algebra(s,l,role):
    x=(one-s.sq()).rt()
    W=one-two*s.sq()
    U=two*s*x
    wz=s/x
    if role:
        w=wz+l*(U/W-wz)
    else:
        w=l*wz
    cr=one/(one+w.sq()).rt()
    sr=w*cr
    tt=(U-W*w)/(two-W-U*w)
    ct=one/(one+tt.sq()).rt()
    st=tt*ct
    C=cmul(cmul((W,U),(cr,sr)),(ct,st))[0]
    B=cr*ct+sr*st
    E=four*s.sq()*(one+four*C.sq()+four*C*B)
    y,k=(st,ct) if role else (sr,cr)
    F=one-V(8)*s*y*(x*k-s*y)
    return E-F if not role else F-E,F,x,(W,U),(cr,sr),(ct,st)
def bracket(s,role):
    a,b=L0,L1
    if algebra(s,I(a,a),role)[0].a>0 or algebra(s,I(b,b),role)[0].b<0:
        return None
    l,r=a,b
    for _ in range(19):
        t=(l+r)//2
        if algebra(s,I(t,t),role)[0].b<0:l=t
        else:r=t
    lo=l;l,r=a,b
    for _ in range(19):
        t=(l+r)//2
        if algebra(s,I(t,t),role)[0].a>0:r=t
        else:l=t
    return I(lo,r)
def double(v):
    c,s=v
    return one-two*s.sq(),two*c*s
def check(s,live):
    rest=[]
    for role in (0,1):
        group=[a for a in live if a[0]==role]
        if not group:continue
        try:
            l=bracket(s,role)
            if l is None:
                CT[0]+=len(group);continue
            _,F,x,U,R,T=algebra(s,l,role)
            if F.b<V(3,4).a:
                CT[0]+=len(group);continue
            D2=one/I(max(F.a,V(3,4).a),F.b)
            D=D2.rt()
            m=D*x-(one-(D*s).sq()).rt()
            if m.b<=M0 or m.a>=M1 or D.b<=S or D.a>=V(1143,1000).b:
                CT[0]+=len(group);continue
            m=I(max(M0,m.a),min(M1,m.b))
            E=(D,zero);P=[(zero,zero),E]
            for i in range(1,7):
                Q=double(R) if i==2 else double(T) if i==4 else U
                E=cmul(E,(-Q[0],-Q[1]))
                P.append(add(P[-1],E))
            A=d2(P[0],P[6]);B=d2(P[1],P[7])
            if not A.a<=S<=A.b or not B.a<=S<=B.b:
                CT[1]+=len(group);continue
            Y=[]
            for i in (1,3,5,6):
                C=scale(add(P[i-1],P[i+1]),half)
                Y.append(add(P[i],scale(sub(C,P[i]),m/(D*x))))
            N=ints(P[0],P[7]);O=ints(P[6],P[1])
        except ArithmeticError:
            rest.extend(group);continue
        except ValueError:
            CT[1]+=len(group);continue
        lo=m.sq().a;hi=D2.b
        for w,a,b in group:
            J=P+Y+[N[a],O[b]]
            ds=[]
            for i,j in combinations(range(len(J)),2):
                d=d2(J[i],J[j])
                cap=hi if j<8 and j==i+1 else S
                if d.a>cap or d.b<lo:
                    CT[1]+=1
                    break
                ds.append(I(max(lo,d.a),min(cap,d.b)))
            else:
                if distinct(ds)>=13:CT[2]+=1
                else:rest.append((w,a,b))
    return rest
stack=[(I(S0,S1),0,list(product(range(2),repeat=3)))]
vis=dep=0
while stack:
    s,k,live=stack.pop()
    vis+=1;dep=max(dep,k)
    live=check(s,live)
    if not live:continue
    if vis>=1900 or k>=23:
        print("OPEN",8,vis,dep,CT,s,live)
        raise SystemExit(1)
    a=(s.a+s.b)//2
    stack.extend([(I(a,s.b),k+1,live),(I(s.a,a),k+1,live)])
print("CLOSED",8,vis,dep,CT)
