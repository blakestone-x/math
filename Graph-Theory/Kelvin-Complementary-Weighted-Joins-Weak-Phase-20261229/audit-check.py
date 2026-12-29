from itertools import combinations
from fractions import Fraction as Q
from collections import defaultdict
import sympy as S
# Independent enumeration of all labelled simple graphs by edge count and degree-square sum.
stats={}; total=0
for n in range(1,7):
 es=list(combinations(range(n),2)); d=[0]*n; e=0; last=0; counts=defaultdict(int)
 for j in range(1<<len(es)):
  mask=j^(j>>1)
  if j:
   i=(last^mask).bit_length()-1
   a,b=es[i]; s=1 if mask&(1<<i) else -1
   d[a]+=s;d[b]+=s;e+=s
  last=mask; counts[e,sum(x*x for x in d)]+=1;total+=1
 stats[n]=counts
cases=0
for a in range(1,7):
 for b in range(a,7):
  best=None; opts=[]
  for (e,d2),count in stats[a].items():
   for (f,h2),count2 in stats[b].items():
    u=Q(2*e,a)-Q(a-1,2);v=Q(2*f,b)-Q(b-1,2)
    h=Q(d2,a)-Q(2*e,a)**2;k=Q(h2,b)-Q(2*f,b)**2
    B=2*(h+k)+(u-v)**2/2+Q((a-b)**2,8); cases+=1
    if best is None or B>best:best=B;opts=[]
    if B==best:opts.append((e,d2,f,h2,count*count2))
  ce=Q((a-1)**2+(b-1)**2,4)
  good=b-a<=3 and (a,b) not in [(1,4),(2,5)]
  assert (best==ce)==good
  if good:
   expected=1 if a==b==1 else 4 if (a,b) in [(1,3),(3,6)] else 2
   assert len(opts)==expected,(a,b,opts)
  print(a,b,'max',best,'ties',len(opts))
print('labelled graphs',total,'distinct statistics comparisons',cases)
# Direct sympy determinant, coefficients through perturbation of TRUE quotient in t.
z,t=S.symbols('z t')
for a,b,G in [(3,6,True),(1,3,False)]:
 s=S.sqrt(a*b)
 X=S.Matrix([[(a-1)*t,S.sqrt(a)/s,S.sqrt(a*(b-1))/s],[S.sqrt(a)/s,0,S.sqrt(b-1)*t],[S.sqrt(a*(b-1))/s,S.sqrt(b-1)*t,0]])
 Y=S.Matrix([[0,S.sqrt(a)/s,S.sqrt(a*(b-1))/s],[S.sqrt(a)/s,0,0],[S.sqrt(a*(b-1))/s,0,(b-2)*t]])
 cc=[]
 for M in (X,Y):
  p=S.expand((z*S.eye(3)-M).det()); cs=S.symbols('c1:4'); expr=S.Poly(S.expand(p.subs(z,1+sum(cs[i]*t**(i+1) for i in range(3)))),t)
  sol={}
  for j,c in enumerate(cs,1):sol[c]=S.solve(expr.nth(j).subs(sol),c)[0]
  cc.append(tuple(sol.values()));print('poly',a,b,p,'coeff',sol)
 print('sum cubic',cc[0][2]+cc[1][2]);assert cc[0][2]+cc[1][2] in [-S.Rational(10,3),-S.Rational(1,9)]
