import sympy as s
from itertools import combinations
q,J,K=s.symbols('q J K');A=2-J+K;B=2-J-K
U=[1,A,B,1-2*J+q,q*A,q*B,1-(q-1)*(2*J-q)]
I=[(0,4),(3,4),(1,5),(1,6),(2,6),(4,6),(5,6),(1,3),(3,5)]
rows=[tuple(s.expand(U[i]-U[j]).coeff(a) for a in (J,K))+(s.expand(U[i]-U[j]).subs({J:0,K:0}),) for i,j in I]

for g,pair in [(q**4-5*q**3+5*q**2+3*q-1,[(0,4),(2,6)]),(q**5-8*q**4+19*q**3-12*q**2+1,[(0,4),(3,5)])]:
 (a,b,c),(d,e,f)=[rows[I.index(p)] for p in pair];D=a*e-b*d;X=b*f-c*e;Y=c*d-a*f
 G=s.Poly(g,q);sub={J:X/D,K:Y/D}
 lo_hi=[(l,h) for (l,h),m in G.intervals(eps=s.Rational(1,10**10)) if 3<l<h<s.Rational(313,100)]
 def ev(P,L,H):
  lo=hi=s.Integer(0)
  for k in P.all_coeffs():
   v=[a*b for a in (lo,hi) for b in (L,H)]
   lo,hi=min(v)+k,max(v)+k
  return lo,hi
 for L,H in lo_hi:
  for idx in [(1,6),(3,1)]:
   a,b=idx;n,d=s.fraction(s.cancel((U[a]-U[b]).subs(sub)))
   v=ev(s.Poly(s.rem(n*d,g,q),q),L,H)
   print(g,idx,v[0]>0)
   assert v[0]>0
