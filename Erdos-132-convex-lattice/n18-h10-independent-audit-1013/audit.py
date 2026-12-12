from pathlib import Path
from fractions import Fraction as F
from collections import defaultdict
from itertools import combinations,permutations,product
import json,sympy as sp
import sys
ROOT=Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).resolve().parent.parent/'n18-eight-h10-forest-and-reduction-1012'
W=json.loads((ROOT/'forest-open.json').read_text());E=list(combinations(range(10),2));I={e:i for i,e in enumerate(E)}
PER=[(p,(-1)**sum(p[i]>p[j]for i in range(5)for j in range(i+1,5)))for p in permutations(range(5))]
def mul(A,B):
 C=defaultdict(int)
 for a,x in A.items():
  for b,y in B.items():C[tuple(sorted(a+b))]+=x*y
 return {m:c for m,c in C.items()if c}
def cm(w,Q):
 M=[[{}for _ in range(5)]for _ in range(5)]
 for i in range(4):M[i][4]=M[4][i]={():1}
 for i,j in combinations(range(4),2):M[i][j]=M[j][i]={(k,):1 for k in range(w[I[tuple(sorted((Q[i],Q[j])))]] )}
 P=defaultdict(int)
 for perm,sg in PER:
  v={():sg}
  for i,j in enumerate(perm):v=mul(v,M[i][j])
  for m,c in v.items():P[m]+=c
 return P
closed=[]
for name in ['gap-lp.json','recovered.json']:
 for r in json.loads((ROOT/name).read_text()):
  if not r['proof']:continue
  P=defaultdict(F)
  for Q,c in r['proof']:
   for m,a in cm(W[r['index']]['word'],Q).items():P[m]+=F(c)*a
  assert min(P.values())>=0 and max(P.values())>0
  closed.append(r['index'])
assert sorted(closed)==[0,1,3,4]
print('PASS independent 5x5 CM reconstruction',closed,flush=True)
w=W[2]['word'];R=dict(zip(E,w));assert len(set(w))==7
assert all(R[tuple(sorted(((i+2)%10,(j+2)%10)))]==r and R[tuple(sorted((-i%10,-j%10)))]==r for(i,j),r in R.items())
print('PASS symmetry and seven distinct used ranks',flush=True)
K=sp.QQ.algebraic_field(sp.sqrt(5));one=K.one;zero=K.zero;c=K.from_sympy((1+sp.sqrt(5))/4);q=one-c*c
C=[one,c];S=[zero,one]
for i in range(2,10):C.append(2*c*C[-1]-C[-2]);S.append(2*c*S[-1]-S[-2])
def norm(P):return P[0]*P[0]+q*P[1]*P[1]
def dist(P,Q):return norm((P[0]-Q[0],P[1]-Q[1]))
for g0 in [sp.Rational(21,20),sp.Rational(109,100),sp.Rational(6,5)]:
 g=K.convert(g0);V=[(C[i]*(g if i%2 else one),S[i]*(g if i%2 else one))for i in range(10)];old={dist(a,b)for a,b in combinations(V,2)};assert len(old)==7
 survivors=set();trials=0;provisional=0
 for ai,bi,ci in combinations(range(0,10,2),3):
  a,b,c=V[ai],V[bi],V[ci];A=2*(b[0]-a[0]);B=2*q*(b[1]-a[1]);D=2*(c[0]-a[0]);E=2*q*(c[1]-a[1]);det=A*E-B*D;assert det
  for r,s,t in product(old,repeat=3):
   trials+=1;f=norm(b)-norm(a)+r-s;h=norm(c)-norm(a)+r-t
   P=((f*E-B*h)/det,(A*h-f*D)/det)
   if dist(P,a)!=r:continue
   provisional+=1
   if P==(zero,zero)or P in V:continue
   if len({dist(P,z)for z in V}-old)<=1:survivors.add(P)
 assert not survivors
 print('PASS exact pointwise all-anchor audit',str(g0),'trials',trials,'provisional',provisional,'noncenter extras',len(survivors),flush=True)
