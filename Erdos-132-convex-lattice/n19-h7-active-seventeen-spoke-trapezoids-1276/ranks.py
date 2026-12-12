"""Two trapezoids with one common diagonal. Exact intervals in units 2^(-40)."""
from math import isqrt
from collections import Counter
S=2**40
class I:
    def __init__(self,l,h=None):
        self.l=l
        self.h=l if h is None else h
    def __add__(a,b):
        if type(b)==int:b=I(b*S)
        return I(a.l+b.l,a.h+b.h)
    __radd__=__add__
    def __neg__(a):return I(-a.h,-a.l)
    def __sub__(a,b):return a+-b
    def __rsub__(a,b):return -a+b
    def __mul__(a,b):
        if type(b)==int:b=I(b*S)
        p=a.l*b.l,a.h*b.h,a.l*b.h,a.h*b.l
        return I(min(p)//S,-(-max(p)//S))
    __rmul__=__mul__
    def __truediv__(a,b):
        if type(b)==int:b=I(b*S)
        assert b.l>0
        return a*I(S*S//b.h,-(-S*S//b.l))
    def __lt__(a,b):return a.h<b.l
    def __repr__(a):return str((a.l/S,a.h/S))
def root(a):return I(isqrt(max(0,a.l)*S),isqrt(max(0,a.h)*S)+1)
def sq(a):
    b=a*a
    return I(max(b.l,0),b.h)
def dist(p,q):return z*sq(p[0]-q[0])+sq(p[1]-q[1])
def neg(p):return (p[0],-p[1])
def stretch(j,p):return (j*p[0],j*p[1])
def check(x,r,swap):
 global z
 z=sq(r)
 D=root(1+x*z)
 H=(1+x)/(2*D);k=root(1-z*sq(H))
 L=root(1-z*sq(1-x)/4)
 e=H,k
 def near(u):return (H/2+u*k,k/2-z*u*H)
 l=(2-x)/(4*(L+root(1-z/4)))
 m=(2*x-1)/(4*(L+root(1-z*sq(x)/4)))
 y=near(l);w=near(m)
 A=stretch(x,e)
 B=I(0),I(0)
 Y=stretch(x,y)
 P=neg(e if swap else A)
 W=neg(w if swap else Y)
 C=e;F=B;X=w
 Q=neg(A if swap else e)
 Z=neg(Y if swap else w)
 def far(p,q):
    u,v=p[0]+q[0],p[1]+q[1]
    return 2*D*u-x-z*sq(u)-sq(v)
 # The coordinates are offsets from B or F in units (z,r); C,F,X,Q,Z
 # on the F side are stored with both offsets subtracted.
 # pair distances close (divided by z) and far (deficit divided by z).
 N=[dist(A,B),dist(B,Y),dist(Y,W),dist(A,W),dist(A,P),dist(C,F),dist(X,F),dist(X,Z),dist(C,Z),dist(C,Q)]
 T=[far(A,Q),far(C,P),far(A,Z),far(P,X),far(C,W),far(Q,Y),far(X,W),far(Z,Y),far(X,Y)]
 R=1-z*T[-1]
 if any(R<z*v for v in N) or any(v<T[-1] for v in T):return 'ceiling'
 if x.h<=S//8:
    if not swap:
        if (dist(y,B)<I(S)<dist(e,neg(y))<dist(e,neg(e)) and
              N[4]<N[6]<N[5]<N[8]<N[9]):return 'small same'
    else:
        # BY < AB < BW < YW < AW < CF < AP and an eighth.
        # (YW² - BW²)/(xz) = x |y|² - 2 <y,W>.
        # (AW² - YW²)/(xz) = x (1-|y|²) - 2 <e-y,W>.
        # (AP² - CF²)/(xz) = x - 2 <e,P>.
        def dot(p,q):return z*p[0]*q[0]+p[1]*q[1]
        if (dist(y,B)<I(S) and N[0]<N[6] and
             (x*dist(y,B)-2*dot(y,W)).l>0 and
             (x*(1-dist(y,B))-2*dot((e[0]-y[0],e[1]-y[1]),W)).l>0 and
             N[3]<N[5] and (x-2*dot(e,P)).l>0 and
             (z*N[4]<R or z*N[3]<1-z*T[6]<z*N[5])):return 'small swapped'
 # Guaranteed ranks: sort mutually disjoint intervals. When blocks
 # separate by type, N and T may each be tested at their native scale.
 def count(L):
    p=None;c=0
    for q in sorted(L,key=lambda a:a.h):
        if p is None or p<q:p=q;c+=1
    return c
 n=[z*v for v in N]; t=[1-z*v for v in T]
 if max(v.h for v in n)<min(v.l for v in t) and count(N)+count(T)>=8:return 'separate'
 if count(n+t)>=8:return 'ordinary'
 return None

def go(s,depth):
 c=Counter();bad=[]
 def visit(x,r,h):
    ans=check(x,r,s)
    if ans:c[ans]+=1;return
    if h==0:
        c['bad']+=1
        if len(bad)<5:bad.append((x,r))
        return
    a=(x.l+x.h)//2;b=(r.l+r.h)//2
    for u in (I(x.l,a),I(a,x.h)):
        for v in (I(r.l,b),I(b,r.h)):
            visit(u,v,h-1)
 visit(I(0,S),I(0,S),depth)
 print('swapped',s,'leaves',sum(c.values()),sorted(c.items()),flush=True)
 assert not bad
 assert sum(c.values())==(721 if s else 307)
for s in [False,True]:go(s,9)

