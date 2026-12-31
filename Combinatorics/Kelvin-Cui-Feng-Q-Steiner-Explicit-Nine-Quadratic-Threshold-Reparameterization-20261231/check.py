from fractions import Fraction as F
from math import prod
def h_i(q,i):
 if q in (3,4,5):return {3:(25,27),4:(49,45),5:(97,93)}[q][i==3]
 Q=q*q+q+1
 return next(h for h in range(3*Q+6,3*Q+18) if h%4==1 and h%6==i)
def vals(q,h,m):
 J=q*q+q+1; G=(q+1)*J; A=(q+1)*(q*q+1)
 P0=G**(J-1); P=prod(range(G-J+1,G+1)); a0=F(P,A*G); S=(q**3-q)*(q**3-q*q)
 R0=A*(q**3 if q>=5 else 1)
 h0=4*((h-1)//4)
 N=A*sum(q**(n-12 if q>=5 and n>=20 else n) for n in range(0,h0,4))+(3**12 if (q,h)==(3,27) else 0)
 Q0=q**(6*m)-q**12; B=(J-2)*q**(3*m)+q**12
 B1=q**9*S*(F(q**(6*m),G**(J-3))+2*J*q**(3*m)+q**12)
 C1sq=F(B*P0,Q0)**2/a0
 C2=(N*q**18+B1)*P0/a0/Q0
 C3=F(2*R0*q**9*P0,S*Q0)
 return C1sq,C2,C3
def ok(q,h,m):
 a,b,c=vals(q,h,m);d=1-b-c
 return d>0 and a<d*d
print("q i h m new_v0 old_m old_v0 exact_sufficient")
for q in [3,4,5,7,8,9,11,13,16,17,19,23]:
 Q=q*q+q+1
 for i in [1,3]:
  h=h_i(q,i);lower=(h+(13 if q==3 else 11)+5)//6
  if (q,h)==(3,27):lower=max(lower,9)
  m=lower
  while not ok(q,h,m):m+=1
  assert ok(q,h,m)
  assert m==lower or not ok(q,h,m-1)
  a,b,c=vals(q,h,m)
  assert 1-b-c>0 and a<(1-b-c)**2
  old=(next(v for v in range(10*Q,10*Q+6) if v%6==i)-h)//12
  print(q,i,h,m,h+12*m,old,h+12*old,"PASS")

