from fractions import Fraction as F
from math import factorial
class I:
 def __init__(self,a,b=None):
  if isinstance(a,I): self.a,self.b=a.a,a.b
  else:self.a,self.b=F(a),F(a if b is None else b)
 def __add__(x,y):
  y=I(y);return I(x.a+y.a,x.b+y.b)
 __radd__=__add__
 def __neg__(x):return I(-x.b,-x.a)
 def __sub__(x,y):return x+-I(y)
 def __rsub__(x,y):return I(y)+-x
 def __mul__(x,y):
  y=I(y);v=[a*b for a in (x.a,x.b) for b in (y.a,y.b)];return I(min(v),max(v))
 __rmul__=__mul__
 def __truediv__(x,y):
  y=I(y);assert y.a*y.b>0;return x*I(1/y.b,1/y.a)
 def __pow__(x,n):
  assert n>=0;r=I(1)
  for _ in range(n):r=r*x
  return r
 def ab(x):return max(abs(x.a),abs(x.b))
def trig(x,k):
 x=F(x);s=sum(((-1)**j*x**(2*j+k)/factorial(2*j+k) for j in range(20)),F(0));err=x**(40+k)/factorial(40+k)
 return I(s-err,s+err)
def atan_inv(q):
 x=F(1,q);s=sum(((-1)**j*x**(2*j+1)/(2*j+1) for j in range(40)),F(0));err=x**81/81;return I(s-err,s+err)
pi=16*atan_inv(5)-4*atan_inv(239);assert F('3.141592653589793238462643383279')<pi.a<=pi.b<F('3.141592653589793238462643383280')
rows=[
("01 02 03 04 05 06 12 13 14 15 16 23 24 35 46","0 1.266420 1.291059 1.291059 .882107 .882107 1.266420 1.291059 1.291059 .882107 .882107 .752824 .752824 .703011 .703011","0 .427272 .392696 .392696 .964458 .964458 .427272 .392696 .392696 .964458 .964458 1.143525 1.143525 1.212677 1.212677",".261055",".204710 .204710 .156160 .156316 .156316 .136721 .136721","7.461"),
("01 02 03 04 05 06 12 13 14 15 23 24 26 35 46","0 0 1.175743 1.175745 .844054 .844054 1.156942 1.031540 1.031536 .820453 1.031537 1.031538 .820453 .801398 .801399","0 0 .554148 .554144 1.016636 1.016637 .580486 .755893 .755899 1.049301 .755897 .755895 1.049301 1.075655 1.075655",".261908",".184696 .180034 .180034 .175724 .175724 .151226 .151226","7.548"),
("01 02 03 04 05 12 13 14 15 16 23 24 26 35 36","1.567052 1.201524 1.201525 .820572 .820572 1.567052 1.567052 .826267 .826267 .826267 1.201524 .820572 .820572 .820572 .820572",".005257 .518342 .518341 1.049826 1.049826 .005257 .005257 1.041941 1.041941 1.041941 .518342 1.049826 1.049826 1.049826 1.049826",".260959",".180069 .181262 .180069 .180069 .150426 .150426 .150426","7.498")]
for E,As,Bs,la,mu,target in rows:
 la=F(la);mu=list(map(F,mu.split()));A=list(map(F,As.split()));B=list(map(F,Bs.split()))
 bound=la*5*pi+sum(mu)*pi
 for uv,a,b in zip(E.split(),A,B):
  u,v=map(int,uv);m=mu[u]+mu[v]
  if not a:
   assert m*m>=((F(2,3)*(la+F(1,2)))**3)
   bound=bound-la*pi/2;continue
  assert a>0 and b>0 and a<pi.a/2 and b<pi.a/2 and a+b>pi.b/2
  ca=trig(a,0) # cosine
  sa=trig(a,1)
  cb=trig(b,0);sb=trig(b,1)
  u=ca/sa;v=cb/sb
  sin2a=2*sa*ca;cos2a=ca**2-sa**2
  G=sin2a*(1-u**2*v**2)/4
  Ga=cos2a*(1-u**2*v**2)/2+sin2a*u*(1+u**2)*v**2/2
  Gb=sin2a*u**2*v*(1+v**2)/2
  bound=bound+G-la*a-m*b+pi/2*((Ga-la).ab()+(Gb-m).ab())
 bound=4*bound
 print(float(bound.a),float(bound.b),'target',target)
 assert bound.b<F(target)
print("PASS")
# Enumerate triangulated 2-sphere graph types from all degree-3 reductions.
from itertools import combinations,permutations
T=[list(combinations(range(4),3))]
def stack(F,v):
 for a,b,c in F:
  yield [f for f in F if f!=(a,b,c)]+[tuple(sorted(t)) for t in [(a,b,v),(a,c,v),(b,c,v)]]
for v in (4,5,6):
 T=[t for Fs in T for t in stack(Fs,v)]
 if v==5:T.append([(a,b,c) for a in (0,1) for b in (2,3) for c in (4,5)])
T.append([(a,2+i,2+(i+1)%5) for a in (0,1) for i in range(5)])
known=[set(tuple(map(int,e)) for e in row[0].split()) for row in rows]
known.extend([set(tuple(map(int,e)) for e in "02 03 04 05 06 12 13 14 15 24 25 26 34 35 46".split()),set(tuple(map(int,e)) for e in "02 03 04 05 06 12 13 14 15 16 23 26 34 45 56".split())])
deg=lambda E:sorted(sum(v in e for e in E) for v in range(7))
counts=[0]*5
for Fs in T:
 E=set(tuple(sorted(e)) for f in Fs for e in combinations(f,2))
 js=[i for i,K in enumerate(known) if deg(K)==deg(E)]
 assert len(js)==1
 i=js[0];K=known[i]
 assert any(set(tuple(sorted((p[a],p[b]))) for a,b in E)==K for p in permutations(range(7)))
 counts[i]+=1
assert all(counts)
print("types:",counts)

