from math import gcd,lcm
from itertools import product
def mm(A,B,n):return ((A[0]*B[0]+A[1]*B[2])%n,(A[0]*B[1]+A[1]*B[3])%n,(A[2]*B[0]+A[3]*B[2])%n,(A[2]*B[1]+A[3]*B[3])%n)
def mp(k,n):
 r=(1,0,0,1);a=(0,1,1,1)
 while k:
  if k&1:r=mm(r,a,n)
  a=mm(a,a,n);k//=2
 return r
def mv(A,v,n):return ((A[0]*v[0]+A[1]*v[1])%n,(A[2]*v[0]+A[3]*v[1])%n)
def pisano(n):
 a,b=0,1;k=0
 while True:
  a,b=b,(a+b)%n;k+=1
  if (a,b)==(0,1):return k
def cyc(v,w,mods):
 init=(v,w);seen={};k=0
 while True:
  if v in seen and seen[v]!=w:return False
  if v in seen:return True
  seen[v]=w
  v,w=w,tuple((a+b)%n for a,b,n in zip(v,w,mods));k+=1
def scalar(v,p,k):
 n=p**k;return cyc((v[0],),(v[1],),(n,))
def dphase(v,n,L):
 return next(i for i in range(1,L+1) if mv(mp(i,n),v,n)==v)
def derivative(v,p,L):
 x,y=tuple(z%p for z in v)
 for _ in range(L):
  if (2*y-x)%p==0:return False
  x,y=y,(x+y)%p
 return True
def eigen5(v):return (v[1]-3*v[0])%5==0
def scalar_pred(v,p,k):
 if p==2:return False
 if p==5:return k==1 and eigen5(v)
 L=pisano(p);e=1
 while mp(L,p**(e+1))==(1,0,0,1):e+=1
 if k<=e:return scalar(v,p,k)
 n0=p**e;v0=tuple(x%n0 for x in v)
 d=dphase(v0,n0,L)
 return scalar(v0,p,e) and derivative(v,p,d) and mv(mp(d*p**(k-e),p**k),v,p**k)==v
def rank2_pred(w,p,a,b):
 if a==b:return True
 if p==2:return False
 if p==5:return not eigen5(w) or a==b-1
 L=pisano(p);e=1
 while mp(L,p**(e+1))==(1,0,0,1):e+=1
 return b<=e or derivative(w,p,L)
ns=0;nr=0;nc=0
for p in (2,3,5,7,11,13,17,19,23,29,31):
 for k in range(1,4 if p<=5 else 3):
  n=p**k
  if p<=7:
   vs=product(range(n), repeat=2)
  else:
   vs=((x,y) for x,y in product(range(p),repeat=2))
  for v in vs:
   if all(x%p==0 for x in v):continue
   assert scalar(v,p,k)==scalar_pred(v,p,k),(p,k,v)
   ns+=1
for p in (2,3,5,7,11,13,17,19,23,29,31,47,233):
 for a,b in [(1,1),(1,2),(2,2),(1,3),(2,3)]:
  if p>31 and b==3:continue
  for w in [(1,z) for z in range(p)]+[(0,1)]:
   v=(0,1) if w[0] else (1,0)
   assert cyc((v[0],w[0]),(v[1],w[1]),(p**a,p**b))==rank2_pred(w,p,a,b),(p,a,b,w)
   nr+=1
# synchronized composite example exhaustive mod-p seed lines, selected representative lifts
# local high w arbitrary line, local low perpendicular; enumerate all choices, true iff predicted
def cr(vals,mods):
 n=1
 for m in mods:n*=m
 return sum(v*(n//m)*pow(n//m,-1,m) for v,m in zip(vals,mods))%n
def val(n,p):
 t=0
 while n%p==0:t+=1;n//=p
 return t
for ps,aa,bb in [((2,3),(1,1),(2,1)),((2,3),(1,1),(3,1)),((2,3),(1,1),(5,1)),((2,5),(1,1),(3,2)),((2,5),(1,1),(4,2)),((3,7),(1,1),(2,1)),((3,11),(1,1),(2,1)),((3,5),(1,1),(2,1)),((7,13),(1,1),(2,1)),((7,13),(1,1),(1,2)),((2,3,5),(1,1,1),(2,2,1))]:
 n=lcm(*(p**b for p,b in zip(ps,bb)));m=lcm(*(p**a for p,a in zip(ps,aa)))
 good=False
 for ws in product(*[[(1,z) for z in range(p)]+[(0,1)] for p in ps]):
  vs=[(0,1) if w[0] else (1,0) for w in ws]
  for a,b in [(0,0)]:
   x=tuple(cr([v[i] for v in vs],[p**a for p,a in zip(ps,aa)]) for i in range(2))
   y=tuple(cr([w[i] for w in ws],[p**b for p,b in zip(ps,bb)]) for i in range(2))
   good=cyc((x[0],y[0]),(x[1],y[1]),(m,n)) or good
   nc+=1
 bad=[p for p,a,b in zip(ps,aa,bb) if not any(rank2_pred(w,p,a,b) for w in [(1,z) for z in range(p)]+[(0,1)])]
 pred=all(val(pisano(p**bb[ps.index(p)]),p)<=max([val(pisano(q),p) for q in ps if q!=p]+[0]) for p in bad)
 assert good==pred,(ps,aa,bb,bad,good,pred)
 print('composite',ps,aa,bb,'bad',bad,'exist',good)
print('PASS scalar',ns,'rank2',nr,'composite seeds',nc)
