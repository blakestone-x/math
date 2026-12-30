from fractions import Fraction as Q
from itertools import product
# Q[z]/(z^4+1), z=exp(pi*i/4). Not the author's biquadratic basis.
Z=(0,1,0,0); O=(0,0,0,0); U=(1,0,0,0)
def C(x):return (x,0,0,0)
def add(a,b):return tuple(x+y for x,y in zip(a,b))
def scale(a,k):return tuple(x*k for x in a)
def sub(a,b):return add(a,scale(b,-1))
def mul(a,b):
 out=[0]*4
 for i,x in enumerate(a):
  for j,y in enumerate(b):
   k=i+j;out[k%4]+=x*y*(-1 if k>=4 else 1)
 return tuple(out)
def powr(a,n):
 r=U
 for _ in range(n):r=mul(r,a)
 return r
I=powr(Z,2); S=sub(Z,powr(Z,3)); IS=mul(I,S)
def fromcoord(a,b,c,d):return add(add(C(a),scale(S,b)),add(scale(I,c),scale(IS,d)))
def det(M):
 M=[list(map(Q,row)) for row in M];acc=Q(1)
 for i in range(len(M)):
  p=next((j for j in range(i,len(M)) if M[j][i]),None)
  if p is None:return Q(0)
  if p!=i:M[p],M[i]=M[i],M[p];acc=-acc
  v=M[i][i];acc*=v
  for j in range(i+1,len(M)):
   f=M[j][i]/v
   M[j]=[a-f*b for a,b in zip(M[j],M[i])]
 return acc
def rank(M):
 M=[list(map(Q,row)) for row in M];r=0
 for i in range(len(M[0])):
  p=next((j for j in range(r,len(M)) if M[j][i]),None)
  if p is None:continue
  M[p],M[r]=M[r],M[p]
  for j in range(r+1,len(M)):
   f=M[j][i]/M[r][i];M[j]=[a-f*b for a,b in zip(M[j],M[r])]
  r+=1
  if r==len(M):break
 return r
A=[C(2),C(-2),scale(add(I,IS),2),scale(add(I,IS),-2),scale(sub(IS,I),2),scale(sub(IS,I),-2)]
# Filter b by the eliminated polynomial relation; then verify all four coefficients independently.
Bs=[fromcoord(*v) for v in product(range(-3,4),repeat=4) if any(v)]
R=[(C(0),O,O,O),(scale(I,2),O,O,O),(scale(I,-2),O,O,O)]
for a in A:
 n=0
 for b in Bs:
  b2=powr(b,2);b4=powr(b,4)
  # b^4*a*(a²+4)=4(3a²+4)^2
  if mul(mul(b4,a),add(powr(a,2),C(4)))!=scale(powr(add(scale(powr(a,2),3),C(4)),2),4):continue
  d=scale(powr(b,3),Q(1,4))
  c=sub(scale(mul(a,b2),Q(3,4)),scale(powr(b,6),Q(1,64)))
  assert powr(c,2)==add(powr(a,3),scale(a,4))
  assert scale(mul(c,d),2)==add(scale(mul(powr(a,2),b),3),scale(b,4))
  assert add(powr(d,2),scale(c,4))==scale(mul(a,b2),3)
  assert scale(d,4)==powr(b,3)
  R.append((a,b,c,d));n+=1
 assert n==4,n
def ip(r,s):
 if r==s:return 4
 a,b,c,d=r;A,B,Cc,D=s
 # cleared denominator: (c-Cc)*(B-b) + (d-D)*(a-A)=0 at unique nonzero finite root
 k=int(b==B)+int(a==A and c==Cc)
 if a!=A and b!=B and add(mul(sub(c,Cc),sub(B,b)),mul(sub(d,D),sub(a,A)))==O:k+=1
 return 1-3*k
M=[[ip(r,s) for s in R] for r in R]
idx=[0,1,3,4,7,11]; assert rank(M)==6 and det([[M[i][j] for j in idx] for i in idx])==243
# automorphism z->z^k (k=1,3,5,7), no author's conjugation code
def aut(a,k):
 r=O
 for i,x in enumerate(a):r=add(r,scale(powr(Z,k*i),x))
 return r
def orbits(K):
 todo=set(range(len(R)));out=[]
 while todo:
  i=min(todo);o=sorted({R.index(tuple(aut(x,k) for x in R[i])) for k in K});out.append(o);todo.difference_update(o)
 return out
def orbit_rank(K):
 Qs=orbits(K);return rank([[sum(M[i][j] for i in a for j in b) for b in Qs] for a in Qs])
assert orbit_rank([1,3,5,7])==2
assert sorted(orbit_rank([1,k]) for k in [3,5,7])==[3,3,4]
p=[0];s=[9,10]
G=[[sum(M[i][j] for i in a for j in b) for b in (p,s)] for a in (p,s)]
assert G==[[4,-4],[-4,10]]
print('PASS independent Q(zeta8) check: 27 sections, 6 geometric rank, determinant 243, rational rank 2 and basis Gram, quadratic ranks 3/3/4.')
