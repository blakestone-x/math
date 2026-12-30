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

# use exact polynomial arithmetic in K[s], rational pairs without cancellation, only twice doubling
class Pol:
 def __init__(self,a):
  if isinstance(a,Pol):self.a=a.a
  elif isinstance(a,(list,tuple)):self.a=tuple(a)
  else:self.a=(a if isinstance(a,K) else K(a),)
  while len(self.a)>1 and self.a[-1]==0:self.a=self.a[:-1]
 def __add__(self,b):
  b=Pol(b);return Pol([(self.a[j] if j<len(self.a) else K(0))+(b.a[j] if j<len(b.a) else K(0)) for j in range(max(len(self.a),len(b.a)))])
 __radd__=__add__
 def __neg__(self):return Pol([-a for a in self.a])
 def __sub__(self,b):return self+-Pol(b)
 def __mul__(self,b):
  b=Pol(b);r=[K(0)]*(len(self.a)+len(b.a)-1)
  for j,x in enumerate(self.a):
   for k,y in enumerate(b.a):r[j+k]=r[j+k]+x*y
  return Pol(r)
 __rmul__=__mul__
 def ord(self):return next(i for i,x in enumerate(self.a)if x!=0)
class Rat:
 def __init__(self,a,b=1):self.a=Pol(a);self.b=Pol(b)
 def __add__(self,o):
  if not isinstance(o,Rat):o=Rat(o)
  return Rat(self.a*o.b+self.b*o.a,self.b*o.b)
 __radd__=__add__
 def __neg__(self):return Rat(-self.a,self.b)
 def __sub__(self,o):return self+-o
 def __mul__(self,o):
  if not isinstance(o,Rat):o=Rat(o)
  return Rat(self.a*o.a,self.b*o.b)
 __rmul__=__mul__
 def __truediv__(self,o):
  if not isinstance(o,Rat):o=Rat(o)
  return Rat(self.a*o.b,self.b*o.a)
 def series(self,n):
  p=self.a.ord();q=self.b.ord();k=p-q; assert k>=1
  A=self.a.a[p:];B=self.b.a[q:];R=[K(0)]*(n+1)
  for j in range(n-k+1):R[k+j]=((A[j] if j<len(A) else K(0))-sum((B[i]*R[k+j-i] for i in range(1,min(j+1,len(B)))),K(0)))/B[0]
  return R

def dbl(x,y):
 m=(3*x*x+4)/(2*y);xx=m*m-x-x;yy=m*(x-xx)-y;return xx,yy

# Exact truncated local series via two rational doubling operations.
B=(0,1,3,4,7,11)
first=[]
for j,i in enumerate(B):
 a,b,c,d=S[i];x=Rat([a,b]);y=Rat([c,d,K(2)]);x,y=dbl(*dbl(x,y));z=(-x/y).series(6 if j<2 else 1)
 first.append(z[1])
 if j==0:assert z[1:]==[K(0),K(2),K(0),K(0),K(0),K(0)]
 if j==1:assert z[1:]==[K(0),K(-1),K(0),K(0),K(0),-I/2]
 if j<2:print('Formal coefficients s^1..6 basis',j,z[1:])
assert first==[K(0),K(0),-R,I*R,1-I,1-R/2+I*R/2]
assert rank([[v.v[i] for v in first[2:]] for i in range(4)])==4
print('Formal first coefficients:',first)

B=(0,1,3,4,7,11);GG=[[4,-2,-2,-2,-2,1],[-2,4,1,1,1,-2],[-2,1,4,1,1,1],[-2,1,1,4,1,1],[-2,1,1,1,4,1],[1,-2,1,1,1,4]]
def add(P,Q):
 if P is None:return Q
 if Q is None:return P
 x,y=P;u,v=Q
 if x==u and y==-v:return None
 m=(3*x*x+4)/(2*y) if P==Q else (v-y)/(u-x)
 X=m*m-x-u;Y=m*(x-X)-y;return X,Y
def mul(P,k):
 r=None
 for _ in range(k):r=add(r,P)
 return r
C=[(S[i][0],S[i][2]) for i in B]
A=C[2];B0=C[-1];D={add(mul(A,i),mul(B0,j)):(i,j) for i,j in product(range(4),repeat=2)}
assert len(D)==16 and mul(A,4)==mul(B0,4)==None
U=[D[x] for x in C];print('fiber coordinate mod4',U)
# exact bound for coordinate cases with generic order1: h<=4, scaled <=12, coordinate max4 or2 (sqrt(12*4/3)=4, sqrt(12*2/3)<3)
pts=[]
def test(x):
 h=sum(x[i]*GG[i][j]*x[j] for i in range(6) for j in range(6));
 if h>42:return
 o=all(sum(u[j]*v for u,v in zip(U,x))%4==0 for j in range(2))
 if not o:k=0
 elif any(x[2:]):k=1
 elif 2*x[0]!=x[1]:k=2
 else:k=6
 c=0 if sum(x)%3==0 else 2
 # scaled height equals 6+6k-c iff no finite O intersection
 if h==6+6*k-c and any(x):pts.append((x,k,h))
for x in product(range(-4,5),range(-2,3),range(-2,3),range(-2,3),range(-2,3),range(-4,5)):
 if any(x[2:]):test(x)
for a,b in product(range(-7,8),range(-5,6)):test((a,b,0,0,0,0))
from collections import Counter
counts=Counter((k,h) for _,k,h in pts)
assert counts=={(0,4):54,(0,6):72,(1,10):48,(1,12):24,(2,16):6}
print('Geometric polynomial count:',len(pts),'by Iinf, scaled height:',sorted(counts.items()))

assert U==[(2,0),(0,2),(1,0),(3,0),(3,2),(0,1)]
# Rational inverse via row elimination. G remains the original 27x27 Gram.
def inverse(M):
 n=len(M);A=[list(map(F,row))+[F(i==j) for j in range(n)] for i,row in enumerate(M)]
 for j in range(n):
  i=next(i for i in range(j,n) if A[i][j]);A[j],A[i]=A[i],A[j];v=A[j][j];A[j]=[z/v for z in A[j]]
  for i in range(n):
   if i!=j:
    v=A[i][j];A[i]=[z-v*w for z,w in zip(A[i],A[j])]
 return [row[n:] for row in A]
inv=inverse(GG)
assert [inv[j][j] for j in range(6)]==[F(4,3),F(2,3),F(2,3),F(2,3),F(2,3),F(4,3)]
B=(0,1,3,4,7,11);Ts=[]
for a,b,name,ex,eu in [(-1,1,'Q(i)',44,28),(1,-1,'Q(sqrt2)',16,12),(-1,-1,'Q(sqrt-2)',16,12)]:
 M=[[G[i][S.index(tuple(z.conj(a,b) for z in S[j]))] for j in B] for i in B]
 T=[[sum(inv[i][k]*M[k][j] for k in range(6)) for j in range(6)] for i in range(6)]
 assert all(v.denominator==1 for row in T for v in row)
 Ts.append(T)
 def fixed(x,T=T):return tuple(sum(a*b for a,b in zip(row,x)) for row in T)==x
 z=sum(fixed(x) for x,_,_ in pts);u=sum(fixed(x) and sum(x)%3!=0 for x,_,_ in pts)
 assert (z,u)==(ex,eu)
 print(name,'polynomial X,Y and u,v:',z,u)
fixedQ=[x for x,_,_ in pts if all(tuple(sum(a*b for a,b in zip(row,x)) for row in T)==x for T in Ts)]
assert len(fixedQ)==10 and sum(sum(x)%3!=0 for x in fixedQ)==8
assert sum(sum(x)%3!=0 for x,_,_ in pts)==108
print('Q polynomial X,Y and u,v: 10 8')
print('Qbar polynomial X,Y and u,v: 204 108')
print('PASS: full geometric polynomial point classification')
