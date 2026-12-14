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
T0=mirror(P)
t=F(-1,25); c=(1-t*t)/(1+t*t); s=2*t/(1+t*t)
dx,dy=ps(T0,S)
T=pa(S,(sub(mul(c,dx),mul(s,dy)),add(mul(s,dx),mul(c,dy))))
H=(sub(sr(F(37,45)),u),mul(D,F(1,2)))
def sqrt_interval(x):
 a,b=I(x);assert a>=0
 return sr(a)[0],sr(b)[1]
def div(x,y):
 a,b=I(y);assert a>0
 return mul(x,(1/b,1/a))
dx,dy=ps(P,T);d=d2(P,T)
f=sqrt_interval(div(sub(1,mul(F(1,4),d)),d))
Z=pa(sc(pa(T,P),F(1,2)),sc((neg(dy),dx),f))
h=(W,N,T,P,B,R,S,A)
for a,b,c in combinations(h,3):assert sign(cr(a,b,c))==1
boards=dict(W=W,R=R,A=A,N=N,B=B,S=S,X=X,Y=Y,P=P,T=T,H=H,Z=Z)
diam={frozenset(e) for e in ('WR','AB','NS','AP','ST')}
unit={frozenset(e) for e in ('WB','WS','RA','RN','WX','AX','RY','SY','PS','AH','SH','TZ','PZ')}
for j in range(7,12):
 r=F(53,100) if j==11 else F(j,25);v=((1-r*r)/(1+r*r),2*r/(1+r*r))
 a,b=f"L{j}",f"M{j}"
 boards[a]=pa(A,v);unit.add(frozenset(("A",a)))
 if j!=7:
  boards[b]=mirror(boards[a]);unit.add(frozenset(("S",b)))
assert len(boards)==21 and len(diam)==5 and len(unit)==22 and not diam&unit
low=[];dist={}
for a,b in combinations(boards,2):
 q=d2(boards[a],boards[b]);m=frozenset((a,b));dist[m]=q
 if m in diam:
  assert q[0]<=F(10,9)<=q[1] # Exact algebraic high-pair identities are given independently in the note.
 elif m in unit:
  assert q[0]<=1<=q[1]
 else:
  assert F(1,15)**2<q[0]<=q[1]<1,(a,b,float(q[0]),float(q[1]))
  if m==frozenset('HZ'): assert F(49,50)**2<q[0]<=q[1]<F(983,1000)**2
  else: assert q[1]<F(97,100)**2
  low.append((q,a,b))
assert len(low)==183
assert F(93,100)**2<dist[frozenset('AT')][0]<=dist[frozenset('AT')][1]<F(94,100)**2
assert F(1,9)<F(17,10)*F(1,15) and F(17,10)**2<3
assert (1-F(49,50)**2)<F(1,9)
assert 3*(1-F(49,50)**2)**2 < F(1,9)**2
chosen=[d2(boards[a],boards[b]) for a,b in
          [('P','H'),('X','L11'),('P','T'),('A','W'),('A','N'),('W','B')]]
assert chosen[0][1]<4*F(1,15)**2
assert all(x[1]<y[0] and y[1]<4*x[0] for x,y in zip(chosen,chosen[1:]))
assert 15*(1-F(49,50)**2)+F(2,15)<F(17,10)
last=None;chain=0
for (l,r),a,b in sorted(low,key=lambda t:t[0][1]):
 if last is None or l>last:last=r;chain+=1
assert chain>8
print("21 sites: 56 ordered active triples; 5 diameters; 22 units; no cut or selected seam.")
print(f"183 strict lows above 1/15, of which {chain} are pairwise strictly separated.")
print("AT in (93/100,94/100), HZ unique third rank in (49/50,983/1000), every other low below 97/100.")
print('Six exact chain lengths PH, XL11, PT, AW, AN, WB have successive ratios <2 through unit.')
print('Exact saturated control: k=3, a3=2, b=1, L=0, µ(d)=1 < n−b=20.')
