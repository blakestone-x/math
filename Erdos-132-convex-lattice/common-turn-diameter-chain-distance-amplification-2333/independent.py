# Independent arithmetic checks. Analytic proof controls the continuous variables.
from fractions import Fraction as F
from itertools import combinations
from math import isqrt
assert __debug__
profiles=0
for L in range(6,129):
 for Q in range(L+4,3*L+17):
  if not Q%2: continue
  step=(Q-1)//2
  def key(i):
   k=i*step%Q
   return min(k,Q-k)
  # Residue classes of actual chords, not angular band indices.
  actual={('outer',key(j)) for j in range(1,L)}|{('mixed',key(j)) for j in range(L-1)}|{('inner',key(j)) for j in range(1,L-2)}
  actual.remove(('outer',key(1)));actual.remove(('outer',key(3)));actual.remove(('mixed',key(1)))
  B=len(actual)
  assert B==sum(min(L-i,step) for i in (1,2,3))-2 and B>=3*(L//2)+1
  profiles+=1
print('odd-cycle actual residue counts',profiles)
def test(P,R):
 D=F(P,R)
 da=D-1
 c=(1+1/D)/2
 # Direct signed recurrence: the j-th vector with first unit horizontal,
 # second coordinate in units of sin(theta), normalized edge lengths D.
 x,y=F(1),F(0)
 A=B=F(0)
 u=1-c*c
 outer=[0]
 for j in range(13):
  A+=x;B+=y
  outer.append(D*D*(A*A+B*B*u))
  x,y=-c*x-y*u,x-c*y
 assert outer[1]==D*D and outer[2]==D*da and outer[3]==1
 # Enclose gamma from the mixed unit equation, not the t identity.
 rho2=D*D/(2*(1+c))
 # rho^2(1+g^2+2gc)=1, positive root.
 rad=1/rho2-u
 q=2**112
 z=isqrt((q*q*rad.numerator)//rad.denominator)
 lo=F(z,q)-c;hi=lo+F(1,q)
 assert F(3,4)<lo<hi<1
 # evaluate squared labels from mixed unit equation
 def a(j):return (outer[j],)*2
 def b(j):
  v=outer[j]-D*D
  return tuple(sorted((1+v*lo,1+v*hi)))
 def f(j):return (lo*lo*outer[j],hi*hi*outer[j])
 chain=[(0,0),b(0),f(2),b(2),a(2),b(4),a(4),a(5),f(3),f(1),b(3),(1,1)]
 assert all(v[1]<w[0] for v,w in zip(chain,chain[1:]))
 return a,b,f
for i in range(1,1200):
 test(10000+i,10000)
print('direct-vector short chains',1199)
for j,k,left,right in [(10,11,224,240),(11,10,223,203)]:
 for arg,sign in [(left,-1),(right,1)]:
  a,b,f=test(10000,10000-arg)
  assert a(j)[0]>a(k)[0]
  for p,q in [(b(j),a(k)),(f(j),a(k)),(f(j),b(k))]:
   assert (p[1]<q[0]) if sign<0 else (q[1]<p[0])
print('strict dyadic collision-bracket signs',12)
for b in range(1,401):
 for n in range(1,2*b+5):
  assert n*(n-1)//2<(b+1)*(n+1)+5
print('pair-count budget checked')
