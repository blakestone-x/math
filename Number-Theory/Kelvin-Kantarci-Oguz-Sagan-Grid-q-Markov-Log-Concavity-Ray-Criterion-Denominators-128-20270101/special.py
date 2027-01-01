from itertools import product
from fractions import Fraction as Q
def add(a,b):
 c=[0]*max(len(a),len(b))
 for i,x in enumerate(a):c[i]+=x
 for i,x in enumerate(b):c[i]+=x
 while len(c)>1 and not c[-1]:c.pop()
 return c
def mul(a,b):
 c=[0]*(len(a)+len(b)-1)
 for i,x in enumerate(a):
  for j,y in enumerate(b):c[i+j]+=x*y
 while len(c)>1 and not c[-1]:c.pop()
 return c
E=(((0,1,1),(1,)),((0,1),(1,)))
G=(((0,1,2,1,1),(1,1)),((0,1,1),(1,)))
I=(((1,),(0,)),((0,),(1,)))
def mm(A,B):return tuple(tuple(add(mul(A[i][0],B[0][j]),mul(A[i][1],B[1][j])) for j in range(2)) for i in range(2))
def lc(a):return min(a)>0 and all(a[i]**2>=a[i-1]*a[i+1]for i in range(1,len(a)-1))
def check(T,B,k):
 F=mul(T,T);center=len(T)-1
 grid={}
 for z in product(range(3),repeat=k):
  P=B
  for i in z:
   a=F.copy();a[center]-=2*i;P=mul(P,a)
  grid[z]=[Q(p)for p in P]+[Q(P[i]**2-P[i-1]*P[i+1])for i in range(1,len(P)-1)]
 for j in range(k):
  for z in product(range(3),repeat=k):
   if z[j]!=1:continue
   a=z[:j]+(0,)+z[j+1:];b=z[:j]+(2,)+z[j+1:]
   grid[z]=[2*x-(y+w)/2 for x,y,w in zip(grid[z],grid[a],grid[b])]
 return min(min(v)for v in grid.values())
for name,w in [('G',(G,)),('EG',(E,G)),('EGG',(E,G,G))]:
 M=I
 for a in w:M=mm(M,a)
 T=add(M[0][0],M[1][1]);B=list(M[0][1]);BT=mul(B,T)
 assert lc(BT)
 H=I
 for d in range(1,5):
  H=mm(H,M)
  assert lc(H[0][1])==(name=='G' or d>=2)
 if name in ('G','EG'):
  for k in (2,3):
   v=check(T,[1],k);assert v>0
   print(name,'group',k,'min Bernstein',v)
 if name=='EG':
  for k in (1,2):
   v=check(T,B,k);assert v>0
   print(name,'base times group',k,'min Bernstein',v)
 if name=='EGG':
  for p in ([1],B):
   v=check(T,p,1);assert v>0
   print(name,'pair or base times pair min Bernstein',v)
print('PASS all special G, EG, EGG ray certificates and first 4 direct powers')
