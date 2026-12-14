from fractions import Fraction as F
from itertools import combinations
from math import isqrt
Q=10**9
def I(x):
 return x if isinstance(x,tuple) else (F(x),F(x))
def add(x,y):
 a,b=I(x); c,d=I(y); return a+c,b+d
def neg(x):
 a,b=I(x); return -b,-a
def sub(x,y):return add(x,neg(y))
def mul(x,y):
 a,b=I(x);c,d=I(y);t=(a*c,a*d,b*c,b*d);return min(t),max(t)
def sq(x):
 a,b=I(x);t=max(a*a,b*b);return (0 if a<=0<=b else min(a*a,b*b)),t
def sr(x):
 v=F(x)*Q*Q;k=isqrt(v.numerator//v.denominator)
 return F(k,Q),F(k+1,Q)
def pa(A,B):return tuple(add(x,y) for x,y in zip(A,B))
def ps(A,B):return tuple(sub(x,y) for x,y in zip(A,B))
def sc(A,q):return tuple(mul(x,q) for x in A)
def d2(A,B):
 x,y=ps(A,B);return add(sq(x),sq(y))
def cr(A,B,C):
 ax,ay=ps(B,A);bx,by=ps(C,A);return sub(mul(ax,by),mul(ay,bx))
def sign(x):
 a,b=I(x)
 assert a>0 or b<0
 return 1 if a>0 else -1
u=sr(F(1,10));v=mul(u,F(1,3));D=mul(u,F(10,3))
W=(0,0);R=(0,D)
A=(neg(u),v);N=(u,v);B=(u,mul(3,u));S=(neg(u),mul(3,u))
X=sc((mul(sub(sr(35),3),u),mul(add(1,mul(3,sr(35))),u)),F(1,6))
def mirror(P):return P[0],sub(D,P[1])
Y=mirror(X)
P=(mul(sub(mul(sr(559),F(1,8)),1),u),mul(u,F(15,8)))
T=mirror(P)
H=(sub(sr(F(37,45)),u),mul(D,F(1,2)))
h=(W,N,T,P,B,R,S,A)
for a,b,c in combinations(h,3):assert sign(cr(a,b,c))==1
boards=dict(W=W,R=R,A=A,N=N,B=B,S=S,X=X,Y=Y,P=P,T=T,H=H)
diam={frozenset(e) for e in ('WR','AB','NS','AP','ST')}
unit={frozenset(e) for e in ('WB','WS','RA','RN','WX','AX','RY','SY','AT','PS','AH','SH')}
for j in range(7,12):
 t=(F(53,100) if j==11 else F(j,25));v=((1-t*t)/(1+t*t),2*t/(1+t*t))
 a,b=f"L{j}",f"M{j}"
 boards[a]=pa(A,v);boards[b]=mirror(boards[a])
 unit.update((frozenset(("A",a)),frozenset(("S",b))))
assert len(boards)==21 and len(diam)==5 and len(unit)==22
low=[]
for a,b in combinations(boards,2):
 q=d2(boards[a],boards[b]);m=frozenset((a,b))
 if m in diam:
  assert q[0]<=F(10,9)<=q[1] # Equality is algebraic, described in proof.
 elif m in unit:
  assert q[0]<=1<=q[1]
 else:
  assert F(1,15)**2<q[0]<=q[1]<F(193,200)**2, (a,b,float(q[0]))
  low.append(q)
selected=[d2(boards[a],boards[b]) for a,b in
          [('P','H'),('P','T'),('L7','L10'),('A','W'),('A','N'),('W','B')]]
assert selected[0][1]<4*F(1,15)**2
assert all(x[1]<y[0] and y[1]<4*x[0] for x,y in zip(selected,selected[1:]))
assert d2(boards['W'],boards['L11'])[0]>F(24,25)**2
assert F(1)-F(24,25)**2==F(49,625)<F(1,9)
assert 15*F(49,625)+F(2,15)<F(17,10)
last=None;chain=0
for l,r in sorted(low,key=lambda t:t[1]):
 if last is None or l>last:last=r;chain+=1
assert chain>8
print("21 sites: 56 strict active hull triples, 5 explicit D pairs, 22 explicit unit pairs.")
print(f"183 other pairs strictly between 1/15 and 193/200; {chain} rigorously disjoint low lengths.")
print("Explicit increasing six-length chain certifies factor-two ratios through one.")
print("WL11 > 24/25: strict low deficit and delta/m+m < sqrt(3).")
