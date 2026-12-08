"""Independent exact replay of the two only critical fixed-ratio palettes."""
from fractions import Fraction as F
from itertools import combinations, product
def q(a,b=0):return F(a),F(b)
def plus(a,b):return tuple(x+y for x,y in zip(a,b))
def minus(a,b):return tuple(x-y for x,y in zip(a,b))
def times(a,b):return a[0]*b[0]+2*a[1]*b[1],a[0]*b[1]+a[1]*b[0]
def square(a):return times(a,a)
def sgn(x):return (x>0)-(x<0)
def sign(a):
 a,b=a
 if not a:return sgn(b)
 if not b or sgn(a)==sgn(b):return sgn(a)
 return sgn(a)*sgn(a*a-2*b*b)
def edge(a,b,S):
 x,h,e=a;z,k,f=b
 c=plus(square(minus(x,z)),plus(h,k))
 d=times(q(4),times(h,k))
 return any(sign(w:=minus(c,r))==e*f and square(w)==d for r in S)
def run(A,S):
 assert A[:2]==[q(0),q(1)]
 P=set()
 for r,s in product(S,repeat=2):
  x=times(q(F(1,2)),plus(minus(r,s),q(1)))
  h=minus(r,square(x))
  if sign(h)<=0:continue
  if any(plus(square(minus(x,a)),h) not in S for a in A):continue
  P.update((x,h,e) for e in [-1,1])
 P=sorted(P)
 E={(i,j) for i,j in combinations(range(len(P)),2) if edge(P[i],P[j],S)}
 def nc(k):return sum(all((i,j) in E for i,j in combinations(L,2)) for L in combinations(range(len(P)),k))
 result=(len(P),len(E),nc(3),nc(4))
 assert result==(14,11,4,0)
 print(result)
 return result
A=[q(0),q(1),q(2),q(2,1)]
S=[q(1),q(2),q(2,1),q(4),q(4,1),q(3,2),q(4,2),q(6,4)]
run(A,S)
B=[q(0),q(1),q(1,F(1,2)),q(2,1)]
T=[q(F(1,2)),q(1),q(1,F(1,2)),q(F(3,2),1),q(2,1),q(3,2),q(4,F(5,2)),q(6,4)]
run(B,T)
