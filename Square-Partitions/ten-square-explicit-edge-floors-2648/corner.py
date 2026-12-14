"""Directed rational interval certificate for the two three-interface H cap branches."""
from fractions import Fraction as Q
from math import factorial

S=10**45
N=30
BINS=2048
ceil=lambda x,y:-(-x//y)
def const(x):
    x=Q(x); n=x.numerator*S; d=x.denominator
    return n//d,ceil(n,d)
def span(a,b): return const(a)[0],const(b)[1]
def add(a,b):return a[0]+b[0],a[1]+b[1]
def neg(a):return -a[1],-a[0]
def sub(a,b):return add(a,neg(b))
def mul(a,b):
    p=[x*y for x in a for y in b]
    return min(p)//S,ceil(max(p),S)
def sq(a):
    lo,hi=a
    return (0 if lo<=0<=hi else min(lo**2,hi**2)//S),ceil(max(lo**2,hi**2),S)
def div(a,b):
    assert b[0]>0,(a,b)
    return min(S*x//y for x in a for y in b),max(ceil(S*x,y) for x in a for y in b)

def atan_bracket(d):
    z=Q(1,d); k=33
    l=sum(((-1)**j*z**(2*j+1)/Q(2*j+1) for j in range(k+1)),Q(0))
    u=l+z**(2*k+3)/Q(2*k+3)
    return l,u
a0,a1=atan_bracket(5)
b0,b1=atan_bracket(239)
PIQ=(16*a0-4*b1,16*a1-4*b0)
assert Q(157,50)<PIQ[0]<PIQ[1]<Q(22,7)
PI=span(*PIQ)

COS=[const(Q((-1)**j,factorial(2*j))) for j in range(N+1)]
SINC=[const(Q((-1)**j,factorial(2*j+1))) for j in range(N+1)]
BG=[const(Q((-1)**(j+1),factorial(2*j+1))) for j in range(1,N+1)]
FG=[const(Q((-1)**(j+1)*4**j,factorial(2*j+1))) for j in range(1,N+1)]
# Uniform on |x|<=3, use twice the first omitted absolute term;
# the ratio of each following absolute term to its predecessor is <1/2.
tail=(Q(2*3**(2*N+2),factorial(2*N+2)),
      Q(2*3**(2*N+2),factorial(2*N+3)),
      Q(2*3**(2*N),factorial(2*N+3)),
      Q(2*4**(N+1)*3**(2*N),factorial(2*N+3)))
assert Q(36,(2*N+2)*(2*N+3))<Q(1,2)
TAIL=[const(t)[1] for t in tail]
assert all(t<=10**11 for t in TAIL)
def pol(x,coefs,error):
    assert -3*S<=x[0]<=x[1]<=3*S
    z=sq(x)
    a=coefs[-1]
    for c in coefs[-2::-1]:a=add(c,mul(z,a))
    return a[0]-error,a[1]+error
def cos(x):return pol(x,COS,TAIL[0])
def sinc(x):return pol(x,SINC,TAIL[1])
def sin(x):return mul(x,sinc(x))
def tan(x):return div(sin(x),cos(x))
def B(x):
    a=mul(x,pol(x,BG,TAIL[2]))
    return div(a,mul(const(2),sq(sinc(mul(const(Q(1,2)),x)))))
def F(x):
    a=mul(x,pol(x,FG,TAIL[3]))
    return div(a,mul(const(2),sq(sinc(x))))

Q1=const(1); QH=const(Q(1,2))
P6=mul(PI,const(Q(1,6)));P3=mul(PI,const(Q(1,3)))
def capped_metrics(mode,box):
    if mode=='DD zero':
        x=mul(PI,box); qr=add(x,P6);ql=sub(x,P6)
        d=sub(tan(mul(QH,qr)),tan(mul(QH,ql)))  # wall width / height
        p=add(d,add(div(Q1,sinc(qr)),div(Q1,sinc(ql)))) # perimeter / height
        a=sub(F(qr),F(ql)) # signed area / height**2
        return d,p,a
    v=mul(PI,box);sv=sin(v);cv=cos(v)
    p=add(add(Q1,v),div(cv,sinc(sub(P6,v)))) # perimeter / wall width
    a=add(mul(QH,mul(sv,cv)),add(mul(sq(cv),B(sub(P3,add(v,v)))),mul(sq(sv),B(add(v,v)))))
    return Q1,p,a

from fractions import Fraction as R
from collections import Counter
def imul(a,n):return (n*a[0],n*a[1]) if n>=0 else (n*a[1],n*a[0])
def inter(a,b):
    z=max(a[0],b[0]),min(a[1],b[1])
    return z if z[0]<=z[1] else None
def isum(a):return (sum(x[0]for x in a),sum(x[1]for x in a))
def tests_per(p,a,threshold):
    return sub(sq(p),mul(const(10*threshold**2),a))
M=const(-1);Z=const(0)


EPS=R(3,10**4)
Alo=R(1,10)-2*EPS
Ahi=R(1,10)+2*EPS
Astar=span(Alo,Ahi)
T6=span(-19*EPS,19*EPS)
W6=span(-4,4)
Qlim=span(-4,3+19*EPS)
G0=span(-5*EPS,4)
assert Alo>R(2,25)
def corner_geometry(X):
    x,r=X
    t=imul(x,6)
    q=mul(PI,x)
    z=inter(add(add(t,Q1),T6),W6)
    if z is None:return None
    w=mul(P6,z);phi=mul(QH,q);psi=mul(QH,w);s=sub(Q1,r)
    cw=cos(psi);sw=sin(psi);cq=cos(phi);sq0=sin(phi)
    m=mul(r,cq); n=mul(s,cw); u=mul(r,sq0); v=mul(s,sw)
    g=add(n,u);h=sub(m,v)
    J=[inter(m,(0,4*S)),inter(n,(0,4*S)),inter(g,G0),inter(h,G0)]
    if any(k is None for k in J):return None
    c2=add(B(q),mul(QH,mul(cq,sq0)))
    c1=mul(cq,cw)
    c0=neg(add(B(w),mul(QH,mul(cw,sw))))
    def bform(A,B):
        C=sub(Q1,A);D=sub(Q1,B)
        return isum((mul(mul(A,B),c2),mul(mul(QH,add(mul(A,D),mul(B,C))),c1),mul(mul(C,D),c0)))
    Rl=(r[0],r[0]);Ru=(r[1],r[1])
    bars=(bform(Rl,Rl),bform(Rl,Ru),bform(Ru,Ru))
    ar=(min(z[0]for z in bars),max(z[1]for z in bars))
    if ar[1]<=0:return None
    p1=div(r,sinc(phi));p2=div(s,sinc(psi)); ep=[p1,p2]
    if any(sub(mul(sq(p),Astar),mul(ar,const(R(694,1000)**2)))[0]>0 for p in ep):return None
    turns=[t,z]
    for p,t,(qneg,qpos) in zip(ep,turns,((R(13843,1000),R(10836,1000)),(R(3174,1000),R(18514,1000)))):
        for v,c in [(t,qpos),(neg(t),qneg)]:
            if v[0]>0 and sub(mul(sq(v),ar),mul(mul(sq(p),Astar),const(c*c)))[0]>0:return None
    return div(ar,Astar),(p1,p2,g,h),q,w,(cq,sq0,cw,sw)
from functools import lru_cache
from math import isqrt
def sqrtint(z):
    lo,hi=z;assert hi>=0
    a=isqrt(max(0,lo)*S);b=isqrt(hi*S)
    return a,b+(b*b<hi*S)
def check_corner(lo,hi,C,U0,maxdepth=43):
    U=const(U0)
    ci=[const(x)for x in C]
    X0=(span(R(lo)/6,R(hi)/6),span(0,1))
    stack=[(X0,0)]
    good=skip=depth=0; worst=None
    while stack:
        X,d=stack.pop();depth=max(depth,d)
        val=corner_geometry(X)
        if val is None:skip+=1;continue
        pos,terms,q,w,(cq,sq0,cw,sw)=val
        b0=isum((div(ci[1],sinc(mul(QH,w))),mul(ci[2],cw),neg(mul(ci[3],sw))))
        b1=isum((div(ci[0],sinc(mul(QH,q))),mul(ci[2],sq0),mul(ci[3],cq)))
        D=add(b0,mul(X[1],sub(b1,b0)))
        z=sub(mul(U,sqrtint(pos)),D)
        if z[0]>0:
            good+=1;worst=z[0] if worst is None else min(worst,z[0]);continue
        assert d<maxdepth,('failed exact corner profile',lo,hi,d,[t[0]/S for t in X],z[0]/S,z[1]/S)
        i=max(range(2),key=lambda j:X[j][1]-X[j][0])
        l,r=X[i];m=(l+r)//2
        T=list(X);T[i]=(l,m);stack.append((tuple(T),d+1))
        T[i]=(m,r);stack.append((tuple(T),d+1))
    print('profile',str(lo),str(hi),good,skip,depth,None if worst is None else worst//10**35,flush=True)

def check_absent():
    stack=[((span(R(-2,3),R(-11,24)),span(0,1)),0)]
    skip=depth=0
    while stack:
        X,d=stack.pop();depth=max(depth,d)
        if corner_geometry(X) is None:skip+=1;continue
        assert d<34,(X,d)
        i=max(range(2),key=lambda j:X[j][1]-X[j][0]);a,b=X[i];m=(a+b)//2
        T=list(X);T[i]=(a,m);stack.append((tuple(T),d+1));T[i]=(m,b);stack.append((tuple(T),d+1))
    print('No q6 in [-4,-11/4]:',skip,'infeasible leaves, depth',depth)
