from fractions import Fraction as Q
from math import isqrt
from itertools import combinations
from functools import lru_cache
import sympy as s
z,r=s.symbols('z r'); C=[s.Integer(2),z]; U=[s.Integer(1),z]
for k in range(2,11):C.append(s.expand(z*C[-1]-C[-2]));U.append(s.expand(z*U[-1]-U[-2]))
L=list(map(s.expand,[r*r*(2-C[2*k]) for k in range(1,5)]+[2-C[2*k] for k in range(1,4)]+[r*r+1+r*C[2*k+1] for k in range(4)]))
F=L[3]-L[8]
def iv(a):return (Q(a),Q(a))
def add(a,b):return(a[0]+b[0],a[1]+b[1])
def mul(a,b):
 w=[x*y for x in a for y in b];return(min(w),max(w))
def div(a,b):assert b[0]*b[1]>0;return mul(a,(1/b[1],1/b[0]))
def sqrti(a):
 K=10**18
 return (Q(isqrt(a[0].numerator*K*K//a[0].denominator),K),Q(1+isqrt(a[1].numerator*K*K//a[1].denominator),K))
def ev(P,X):
 out=iv(0)
 for c in s.Poly(P,z).all_coeffs():out=add(mul(out,X),iv(c))
 return out
def numDistinct(V):
 last=None;n=0
 for a,b in sorted(V,key=lambda w:w[1]):
  if last is None or a>last:n+=1;last=b
 return n
def exclude(V):
 if numDistinct(V)>=9:return 'nine'
 if any(V[i][0]>V[8][1] for i in [0,1,2,3,4,5,6,9,10]):return 'large'
 if numDistinct(V)>=8 and min(x for x,y in V)*10000>169*V[7][1]:return 'short'
 return ''
@lru_cache(None)
def roots(h):
 out=[]
 for (a,b),mult in s.polys.polytools.intervals(h,eps=s.Rational(1,10**16)):
  if b<=s.Rational(9,5) or a>=2:continue
  out.append((Q(a),Q(b)))
 return out
@lru_cache(None)
def factors(p):return tuple(s.Poly(f,z).monic().as_expr() for f,n in s.factor_list(p)[1])
for i in range(1,4):
 for j in range(1,5):
  if i==j:continue
  q,v=U[i-1],U[j-1]
  ls=[s.expand(a.subs(r,q/v)*v**2).cancel().expand() for a in L];unique=list(dict.fromkeys(ls));assert len(unique)>=9
  fs={h for a,b in combinations(unique[:9],2) for h in factors(s.expand(a-b))}
  from collections import Counter
  outs=Counter()
  for h in fs:
   for X in roots(h):
    if not s.rem(q-v,h,z):outs['equal']+=1;continue
    V=[ev(t,X) for t in ls];why=exclude(V)
    if not why and any(not s.rem(ls[k]-ls[8],h,z) for k in [0,1,2,4,5,6]):why='short-path-d'
    assert why,(i,j,h,X);outs[why]+=1
  print('ratio',i,j,len(fs),sum(outs.values()),sorted(outs.items()),flush=True)
@lru_cache(None)
def resultant(i,j):return s.resultant(F,L[i]-L[j],r).expand()
ix=[0,1,2,3,4,5,6,7,9];assert all(resultant(i,j)!=0 for i,j in combinations(ix,2))
fs={h for i,j in combinations(ix,2) for h in factors(resultant(i,j))}
outs=Counter()
for h in fs:
 for X in roots(h):
  if not s.rem(F.subs(r,1),h,z):outs['equal']+=1;continue
  A=ev(1-C[8],X);B=ev(C[3],X)
  if A[1]<=0 or not s.rem(1-C[8],h,z):outs['no-positive']+=1;continue
  assert A[0]>0
  W=div(add(B,sqrti(add(mul(B,B),mul(iv(4),A)))),mul(iv(2),A))
  V=[]
  for t in L:
   val=iv(0)
   for coeff in s.Poly(t,r).all_coeffs():val=add(mul(val,W),ev(coeff,X))
   V.append(val)
  why=exclude(V);assert why,(h,X,W)
  outs[why]+=1
print('d=8-step',len(fs),sum(outs.values()),sorted(outs.items()))
