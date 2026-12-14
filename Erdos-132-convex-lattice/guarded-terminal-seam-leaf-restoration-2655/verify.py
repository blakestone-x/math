from fractions import Fraction as F
from math import isqrt
N=10**12
def add(a,b):return a[0]+b[0],a[1]+b[1]
def neg(a):return -a[1],-a[0]
def sub(a,b):return add(a,neg(b))
def mul(a,b):
 t=[r*s for r in a for s in b];return min(t),max(t)
def scal(a,r):return mul(a,(F(r),F(r)))
def sq(a):
 l,r=a
 return (0 if l<=0<=r else min(l*l,r*r),max(l*l,r*r))
def sqrt(a):
 assert 0<=a[0]<=a[1]
 def bucket(q):
  z=F(q)*N*N
  return isqrt(z.numerator//z.denominator)
 return F(bucket(a[0]),N),F(bucket(a[1])+1,N)
def inv(a):
 assert 0<a[0]
 return 1/a[1],1/a[0]

def why(box):
 D,k,l=box
 if 3*D[0]**2>4:return 1
 p=sub(sq(D),(F(1),F(1)));p=(p[0],min(p[1],F(1,3)))
 de=mul(l,p)
 d2=sub((F(1),F(1)),de)
 if k[0]*k[0]>d2[1]:return 2
 sg=scal(k,F(1,2))
 se=add(sg,scal(mul(de,inv(k)),F(1,2)))
 if se[0]>1:return 3
 se=(se[0],min(1,se[1]))
 cg=sqrt(sub((F(1),F(1)),sq(sg)))
 ce=sqrt(sub((F(1),F(1)),sq(se)))
 sumc=sub(mul(cg,ce),mul(sg,se))
 sums=add(mul(cg,se),mul(sg,ce))
 L2=scal(mul(sq(k),add((F(1),F(1)),sumc)),2)
 if L2[0]>d2[1]:return 4
 denom=add(sqrt(sub(sq(D),sq(sg))),cg)
 X=mul(scal(mul(k,sums),2),inv(denom))
 if X[1]<1-l[1]:return 5
 return 0

def run(l):
 assert F(1,2)**2 < F(3,9) # k <= 1/4 gives 2k/sqrt(3) < 1/3
 todo=[(((F(1),F(7,6)),(F(1,4),F(1)),(F(0),l)),0)]
 reasons=[0]*6
 mx=nn=0
 while todo:
  B,d=todo.pop()
  nn+=1
  mx=max(mx,d)
  y=why(B)
  if y:
   reasons[y]+=1
   continue
  assert d<40,(B,d)
  j=max(range(3),key=lambda k:B[k][1]-B[k][0])
  a,b=B[j];m=(a+b)/2
  todo.extend([(B[:j]+((a,m),)+B[j+1:],d+1),(B[:j]+((m,b),)+B[j+1:],d+1)])
 expected={F(2,3):(65,14,[0,0,0,0,12,21]),F(139,200):(273,23,[0,3,0,0,49,85])}
 assert (nn,mx,reasons)==expected[l] and nn==2*sum(reasons)-1
 print(f'lambda <= {l}: {nn} exact nodes, depth {mx}, leaf counts {reasons[1:]}; no open boxes.')

if __name__=='__main__':
 if not __debug__:
  raise RuntimeError('assertions must be enabled')
 for l in (F(2,3),F(139,200)):
  run(l)
