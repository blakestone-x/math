from fractions import Fraction as F
from itertools import product
class K:
 def __init__(self,a=0,b=0,c=0,d=0):self.v=tuple(map(F,(a,b,c,d)))
 def __add__(self,o):
  if not isinstance(o,K):o=K(o)
  return K(*(x+y for x,y in zip(self.v,o.v)))
 __radd__=__add__
 def __neg__(self):return K(*(-x for x in self.v))
 def __sub__(self,o):return self+-o
 def __rsub__(self,o):return -self+o
 def __mul__(self,o):
  if not isinstance(o,K):o=K(o)
  r=[F(0)]*4
  for j,x in enumerate(self.v):
   for k,y in enumerate(o.v):
    r[j^k]+=x*y*(2 if j&k&1 else 1)*(-1 if j&k&2 else 1)
  return K(*r)
 __rmul__=__mul__
 def __pow__(self,n):
  if n<0:return (1/self)**(-n)
  r=K(1)
  for _ in range(n):r=r*self
  return r
 def conj(self,a,b):return K(self.v[0],a*self.v[1],b*self.v[2],a*b*self.v[3])
 def __truediv__(self,o):
  if not isinstance(o,K):return K(*(x/F(o) for x in self.v))
  c=o.conj(-1,1)*o.conj(1,-1)*o.conj(-1,-1);n=o*c;assert n.v[1:]==(0,0,0) and n.v[0];return self*c/n.v[0]
 def __rtruediv__(self,o):return K(o)/self
 def __eq__(self,o):return self.v==(o.v if isinstance(o,K) else K(o).v)
 def __hash__(self):return hash(self.v)
 def __repr__(self):return str(tuple(str(x) for x in self.v))
I=K(0,0,1,0);R=K(0,1,0,0)
S=[]
for a in [K(0),2*I,-2*I]:S.append((a,K(0),K(0),K(0)))
for a in [K(2),K(-2),2*I*(R+1),-2*I*(R+1),2*I*(R-1),-2*I*(R-1)]:
 z=4*(3*a*a+4)**2/(a*(a*a+4));bs=[]
 for v in product(range(-3,4),repeat=4):
  b=K(*v)
  if b**4==z:bs.append(b)
 assert len(bs)==4,(a,z,len(bs))
 for b in bs:
  c=3*a*b*b/4-b**6/64;d=b**3/4
  assert c*c==a**3+4*a and 2*c*d==3*a*a*b+4*b and d*d+4*c==3*a*b*b and 4*d==b**3
  S.append((a,b,c,d))
assert len(S)==27 and len(set(S))==27
print('Positive-component minimal sections:',len(S))
# Gram in scaled units 1/3
G=[]
for i,(a,b,c,d) in enumerate(S):
 row=[]
 for j,(aa,bb,cc,dd) in enumerate(S):
  if i==j: row.append(4);continue
  n=int(b==bb)+int(a==aa and c==cc)
  if a!=aa and b!=bb:
   t=(bb-b)/(a-aa)
   if c*t*t+d*t==cc*t*t+dd*t:n+=1
  row.append(1-3*n)
 G.append(row)

# Standard-library exact elimination.
def rank(M):
 A=[list(map(F,row)) for row in M]; r=0
 if not A:return 0
 for j in range(len(A[0])):
  i=next((i for i in range(r,len(A)) if A[i][j]),None)
  if i is None:continue
  A[r],A[i]=A[i],A[r];v=A[r][j];A[r]=[z/v for z in A[r]]
  for i in range(r+1,len(A)):
   v=A[i][j]
   if v:A[i]=[z-v*w for z,w in zip(A[i],A[r])]
  r+=1
  if r==len(A):break
 return r
def determinant(M):
 A=[list(map(F,row)) for row in M];d=F(1)
 for j in range(len(A)):
  i=next((i for i in range(j,len(A)) if A[i][j]),None)
  if i is None:return F(0)
  if i!=j:A[i],A[j]=A[j],A[i];d=-d
  v=A[j][j];d*=v;A[j]=[z/v for z in A[j]]
  for i in range(j+1,len(A)):
   v=A[i][j]
   if v:A[i]=[z-v*w for z,w in zip(A[i],A[j])]
 return d
assert G==[list(r) for r in zip(*G)]
assert rank(G)==6
B=(0,1,3,4,7,11)
BG=[[G[i][j] for j in B] for i in B]
assert determinant(BG)==243
print('Scaled geometric Gram rank:',rank(G))
print('Geometric basis indices:',B)
print('Scaled basis Gram:',BG)
print('Scaled basis determinant:',determinant(BG))

def orbitgrams(group):
 O=[];seen=set()
 for i,v in enumerate(S):
  if i in seen:continue
  orb=sorted({S.index(tuple(x.conj(a,b) for x in v)) for a,b in group});seen.update(orb);O.append(orb)
 assert len(seen)==27
 H=[[sum(G[i][j] for i in o for j in p) for p in O] for o in O]
 return O,H
O,H=orbitgrams(list(product((-1,1),repeat=2)))
assert rank(H)==2
assert O[0]==[0] and O[5]==[9,10]
PS=[[H[i][j] for j in (0,5)] for i in (0,5)]
assert PS==[[4,-4],[-4,10]] and determinant(PS)==24
print('Galois orbits:',O)
print('Invariant scaled Gram:',H)
print('Rational rank:',rank(H))
print('Rational P,S scaled Gram:',PS,'determinant:',determinant(PS))
for a,b,name,r in [(-1,1,'Q(i)',4),(1,-1,'Q(sqrt2)',3),(-1,-1,'Q(sqrt-2)',3)]:
 _,Hq=orbitgrams([(1,1),(a,b)])
 assert rank(Hq)==r
 print(name,'rank:',r)
# Lattice/height enumeration for polynomial section possibilities.
solutions=[]
for a,b in product(range(-10,11), repeat=2):
 if (a,b)==(0,0):continue
 Iinf=0 if a%2 else 1 if b else 2
 if 4*(a-b)**2+6*b*b<=3*(2+2*Iinf):solutions.append((a,b))
assert set(solutions)=={(1,0),(-1,0),(2,0),(-2,0),(0,1),(0,-1),(1,1),(-1,-1),(2,1),(-2,-1)}
print('Polynomial lattice candidates:',solutions)
print('PASS: all exact algebraic/height arithmetic')
