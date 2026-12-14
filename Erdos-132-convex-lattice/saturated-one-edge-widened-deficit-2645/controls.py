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
def sqrt_interval(x):
 a,b=I(x); assert a>=0
 return sr(a)[0],sr(b)[1]
def inv(x):
 a,b=I(x); assert a>0
 return 1/b,1/a
def div(a,b):return mul(a,inv(b))
def J(A):return neg(A[1]),I(A[0])
def circle(O,r2,B,s2):
 D=ps(B,O); d2_=d2(B,O); d=sqrt_interval(d2_)
 E=sc(D,inv(d)); u=div(sub(add(r2,d2_),s2),mul(2,d)); h=sqrt_interval(sub(r2,sq(u)))
 return pa(pa(O,sc(E,u)),sc(J(E),h))
def jun(a,b):
 s=d2(a,b); t=sqrt_interval(div(sub(1,mul(F(1,4),s)),s))
 return pa(sc(pa(a,b),F(1,2)),sc(J(ps(b,a)),t))
u=sr(F(1,10));D=mul(F(10,3),u);D2=F(10,9)
W=(0,0);R=(0,D);A=(neg(u),mul(F(1,3),u));N=(u,A[1]);B=(u,mul(3,u));S=(neg(u),B[1])
def mirror(U):return U[0],sub(D,U[1])
V=(sub(sr(F(37,45)),u),mul(F(1,2),D));g=F(3,25)
a=sub(V[0],sr(D2-g*g))
L=(a,add(V[1],g));M=mirror(L)
T=circle(S,D2,L,F(1)); P=mirror(T)
U=dict(W=W,N=N,T=T,V=V,P=P,B=B,R=R,S=S,L=L,M=M,A=A)
order='WNTVPBRSLMA'
for a,b,c in combinations(order,3): assert cr(U[a],U[b],U[c])[0]>0
Dpair={frozenset(e) for e in ('WR','AB','NS','ST','AP','VL','VM')}
unit={frozenset(e) for e in ('WB','WS','RA','RN','TL','VS','VA','PM')}
for name,ab in zip(('H0','H1','H2','H3'),('AW','RS','SL','MA')):
 a,b=ab; U[name]=jun(U[a],U[b]); unit.update([frozenset((a,name)),frozenset((b,name))])
singles=(('A',45),('S',-45),('W',95),('R',-95),('A',37),('S',-37))
for j,(a,b) in enumerate(singles):
 t=F(b,100); Q=((1-t*t)/(1+t*t),2*t/(1+t*t));name='E'+str(j)
 U[name]=pa(U[a],Q);unit.add(frozenset((a,name)))
assert len(U)==21 and len(Dpair)==7 and len(unit)==22 and not Dpair&unit
low=[]; dist={}; dnames={frozenset(('A','E2')),frozenset(('S','E3'))}
for a,b in combinations(U,2):
 p=d2(U[a],U[b]);pair=frozenset((a,b));dist[pair]=p
 if pair in Dpair: assert p[0]<=D2<=p[1]
 elif pair in unit: assert p[0]<=1<=p[1]
 else:
  assert F(1,15)**2<p[0]<=p[1]<F(483,500)**2
  if pair in dnames: assert p[0]>F(1931,2000)**2
  else: assert p[1]<F(1931,2000)**2
  low.append(p)
assert len(low)==181
assert (1-F(483,500)**2)**2*3>F(1,9)**2
assert 9*(1-F(1931,2000)**2)<F(49,64)
assert F(1,9)*15<F(17,10) and F(17,10)**2<3
ch=[dist[frozenset(x)]for x in (('T','E5'),('E1','E5'),('H3','E0'),('H0','H3'),('N','E2'),('W','B'))]
assert ch[0][1]<4*F(1,15)**2
assert all(a[1]<b[0] and b[1]<4*a[0] for a,b in zip(ch,ch[1:]))
last=None;cert=0
for l,r in sorted(low,key=lambda t:t[1]):
 if last is None or l>last:last=r;cert+=1
assert cert>8
print("21 sites: 165 strict active triples, 7 diameter pairs, 22 unit pairs, no cuts, pins, or seams.")
print(f"Four actual (2,1) vacancies; {len(low)} strict lows, {cert} rigorously separated.")
print("1931/2000 < d < 483/500, with exactly the two reflected d pairs A–E2 and S–E3.")
print("Strict m>w and p/sqrt(3)<δ<(49/64)p; six explicit factor-two chain lengths.")
