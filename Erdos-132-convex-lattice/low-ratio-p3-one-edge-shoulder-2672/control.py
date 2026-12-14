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

p=F(61,2000);D2=1+p;D=sr(D2);u=div(sr(p),D)
W=(0,0);R=(0,D);A=(neg(u),div(p,D));N=(u,A[1]);B=(u,inv(D));S=(neg(u),B[1])
def mirror(U):return U[0],sub(D,U[1])
V=(sub(sqrt_interval(sub(1,sq(div(1-p,mul(2,D))))),u),mul(F(1,2),D));g=F(13,125)
a=sub(V[0],sr(D2-g*g))
L=(a,add(V[1],g));M=mirror(L)
T=circle(S,D2,L,F(1)); P=mirror(T)
U=dict(W=W,N=N,T=T,V=V,P=P,B=B,R=R,S=S,L=L,M=M,A=A)
order='WNTVPBRSLMA'
for a,b,c in combinations(order,3): assert cr(U[a],U[b],U[c])[0]>0
Dpair={frozenset(e) for e in ('WR','AB','NS','ST','AP','VL','VM')}
unit={frozenset(e) for e in ('WB','WS','RA','RN','TL','VS','VA','PM')}
for name,ab in zip(('H0','H1','H2','H3'),('AW','WN','TV','VP')):
 a,b=ab; U[name]=jun(U[a],U[b]); unit.update([frozenset((a,name)),frozenset((b,name))])
for j,(support,t) in enumerate((('A',F(12,25)),('S',F(-12,25)),('A',F(59,100)),('S',F(-59,100)),('A',F(19,50)),('S',F(-19,50)))):
 r=t;name='E'+str(j)
 U[name]=pa(U[support],((1-r*r)/(1+r*r),2*r/(1+r*r)))
 unit.add(frozenset((support,name)))
assert len(U)==21 and len(Dpair)==7 and len(unit)==22 and not Dpair&unit

# Original half-period, followed by the exchanged first diameter.
cells=[('W','R'),('N','S'),('T','S'),('V','L'),('V','M'),('P','A'),('B','A'),('R','W')]
selected={frozenset(e) for e in ('AW','WN','TV','VP')}
assert all(frozenset(e) in Dpair for e in cells)
assert len({frozenset(e) for e in cells})==len(Dpair)
positions=[(order.index(a),order.index(b)+(len(order) if j==len(cells)-1 else 0)) for j,(a,b) in enumerate(cells)]
assert positions[0]==(0,6) and positions[-1]==(6,11)
assert all((c-a,d-b) in ((0,1),(1,0),(1,1)) for (a,b),(c,d) in zip(positions,positions[1:]))
jumps=0
for (a,b),(c,d) in zip(cells,cells[1:]):
 if a==c or b==d:continue
 jumps+=1
 assert frozenset((a,d)) in unit and frozenset((b,c)) in unit
 assert sum(s in selected for s in (frozenset((a,c)),frozenset((b,d))))==1
assert jumps==4
for j in range(6):
 name='E'+str(j)
 assert sum(name in e for e in unit)==1
assert all(any(h in edge and s in edge for edge in unit) for h,e in zip(('H0','H1','H2','H3'),('AW','WN','TV','VP')) for s in e)

# Exact rank brackets and positive complement control.
low=[]; dnames={frozenset(e) for e in ('TM','PL')}; lo,hi=F(98476,100000),F(98477,100000)
ml,mu=F(7704,100000),F(7705,100000)
minnames={frozenset(e) for e in ('TV','VP')}
for a,b in combinations(U,2):
 q=d2(U[a],U[b]); pair=frozenset((a,b))
 if pair in Dpair: assert q[0]<=D2<=q[1]
 elif pair in unit: assert q[0]<=1<=q[1]
 else:
  assert ml**2<q[0]<=q[1]<hi**2
  if pair in dnames: assert q[0]>lo**2
  else: assert q[1]<F(975,1000)**2
  if pair in minnames: assert q[1]<mu**2
  else: assert q[0]>mu**2
  low.append(q)
assert len(low)==181
assert F(991,1000)*p<1-hi**2<1-lo**2<F(992,1000)*p<p
assert D[1]+hi<2
assert add(sr(D2-F(1,4)),neg(sr(F(3,4))))[1]<ml
assert (1-lo**2)/ml+mu<F(1,2)
last=None;cert=0
for l,r in sorted(low,key=lambda t:t[1]):
 if last is None or l>last:last=r;cert+=1
assert cert>8
print('21 exact sites: 165 strict active triples, 7 diameters, 22 units; four original (2,1) jumps and six actual singles.')
print(f'181 strict lows, {cert} rigorously separated; two reflected d contacts TM and PL and two reflected minimum contacts TV and VP.')
print('0.98476 < d < 0.98477, 0.07704 < m < 0.07705, low ratio < 1/2, m>w, D+d<2, and 0.991 < delta/p < 0.992.')
