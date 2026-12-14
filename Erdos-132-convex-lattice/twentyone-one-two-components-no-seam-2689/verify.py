from fractions import Fraction as F
from itertools import product
assert 9*22+12==210
assert 63**2<24**2*19 # angle cosine negative at D=5/4
sat=[]
for h in (1,2):
 for beta in range(1,h+1):
  for r in range(h+1):
   score=(2 if r==0 else 1) if h==1 else 2
   if 1+beta<=score:sat.append((h,beta,r))
assert sat==[(1,1,0),(2,1,0),(2,1,1),(2,1,2)]
def pair(a,b):return frozenset((a,b))
def build(lengths,starts):
 moves=[[int((j+s)%2==0) for j in range(l-1)] for l,s in zip(lengths,starts)]
 a=sum(lengths)+len(lengths); y0=sum(map(sum,moves))+len(lengths)
 x=0;y=y0; blocks=[]
 for U in moves:
  B=[(x,y)]
  for m in U:
   x+=m;y+=1-m;B.append((x,y))
  blocks.append(B);x+=1;y+=1
 assert (x,y)==(y0,a)
 return a,blocks
N=0
for ell,b in product(range(3,14),range(1,14)):
 for s,t in product((0,1),repeat=2):
  a,B=build((ell,b),(s,t)); (W,R),(N0,S0)=B[0][-1],B[1][0]
  (Z,T)=B[1][-1]; N1,S1=B[0][0][1],B[0][0][0]
  assert len(set(B[0][0]+B[0][-1]))==4
  ordinary=[{pair(W,N0),pair(R,S0)},{pair(Z,N1),pair(T,S1)}]
  legs=[{pair(W,S0),pair(R,N0)},{pair(Z,S1),pair(T,N1)}]
  assert not ordinary[0]&legs[1] and not ordinary[1]&legs[0]
  N+=1
print('Abstract surviving (h,beta,occupied) rows:',sat)
print('Two-block terminal wrap/leg separation:',N,'actual alternating word orientations.')
print('Exact three-chord D<5/4 angle guard passed.')
