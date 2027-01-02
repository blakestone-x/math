import sympy as S
from sympy.matrices.normalforms import smith_normal_form
from collections import Counter
from itertools import combinations_with_replacement
x=S.symbols('x'); N=S.Matrix([[1,0,0,0,0],[0,1,x,0,0],[0,0,1,x*x,0],[0,0,0,1,x**3]])
M=S.Matrix([[0,-x**6,x**5,-x**3,1]])
E=S.Matrix([[(x-1)**3,1],[0,1]])
for sign in (-1,1):
 B=S.zeros(2).row_join(E).col_join((sign*E.T).row_join(S.zeros(2)))
 P=(N.T*B*N).applyfunc(S.expand)
 assert P.T==sign*P and (N*M.T).applyfunc(S.expand)==S.zeros(4,1)
 assert max(S.degree(v,x) for v in P)==5
 def smith(m):
  D=smith_normal_form(m,domain=S.QQ.poly_ring(x))
  return [S.Poly(D[i,i],x).monic().as_expr() for i in range(4)]
 print('smith', smith(P)); assert all(S.expand(a-b)==0 for a,b in zip(smith(P),[1,1,(x-1)**3,(x-1)**3]))
 R=P.applyfunc(lambda p:S.expand(p.subs(x,1/x)*x**5))
 d=smith(R)
 assert [min(k[0] for k in S.Poly(v,x).as_dict()) for v in d]==[0,0,1,1]
 print('PASS skew' if sign==-1 else 'PASS paired symmetric','finite and infinity Smith')
def maj(x,y):return sum(x)==sum(y) and all(sum(x[:k])<=sum(y[:k]) for k in range(1,len(x)))
N0=0
for n in range(1,5):
 for a in combinations_with_replacement(range(-2,4),n):
  for b in combinations_with_replacement(range(-2,4),n):
   x=a[::-1];y=b[::-1]
   assert maj(x,y)==maj([v for v in x for _ in range(2)],[v for v in y for _ in range(2)])
   N0+=1
print("PASS duplication majorization",N0)
