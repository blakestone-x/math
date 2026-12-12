from fractions import Fraction as Q
from math import comb,isqrt
import collections,json,sys
import sympy as S
t=S.symbols("t")
M=[]
for k in range(2,6):
 l=5-k
 C=[Q(0)]*(l+3)
 for i in range(l+1):
  for j,v in enumerate([4,4,1]):
   C[i+j]+=Q(5,2)**k*2**l*comb(l,i)*v
 B=[int(q) for q in C]
 M.append(B)
assert M==[[200,800,1250,950,350,50],[250,750,812,375,62],[312,625,390,78],[390,390,97]]
bound=max(max(a) for a in M)
sq=max(sum(q*q for q in a) for a in M)
assert bound==1250 and sq==3270000 and isqrt(sq)==1808 and isqrt(4*sq)==3616
A=json.load(sys.stdin);F=collections.defaultdict(set)
for k in ('rank','pair_above_one','pair_below_one'):
 for s in A[k]:
  p=S.Poly(S.sympify(s,locals={'t':t}),t,domain=S.ZZ)
  if p.degree()>2:continue
  c=tuple(map(int,p.primitive()[1].all_coeffs()))
  assert S.Poly.from_list(c,t).is_irreducible
  F[len(c)-1].add(c)
D={k:[len(L),max(abs(v) for p in L for v in p)] for k,L in F.items()}
assert D=={1:[28,14],2:[210,16]}
print(json.dumps({'coefficient_budgets':M,'rational_bound':bound,'l2_squared_bound':sq,'affine_linear_quadratic_maxima':D}))

def in_rect(u,v):
 return (u<=800 and v<=1250) or (u<=1250 and v<=950)
from math import gcd
def allowed(u,v):
 return 43*u>v and u<14*v and not (
   (86*u>=85*v and u<v) or (u>v and 100*u<=101*v) or
   (201*u>=401*v and u<2*v) or (u>2*v and 123*u<=247*v))
all_pairs=sum(in_rect(u,v) and gcd(u,v)==1 for u in range(1,1251) for v in range(1,1251))
tail_pairs=sum(in_rect(u,v) and gcd(u,v)==1 and allowed(u,v) for u in range(1,1251) for v in range(1,1251))
assert (all_pairs,tail_pairs)==(868522,816144)
print(json.dumps({'coprime_pairs_in_rectangles':all_pairs,'after_six_real_interval_exclusions':tail_pairs}))
