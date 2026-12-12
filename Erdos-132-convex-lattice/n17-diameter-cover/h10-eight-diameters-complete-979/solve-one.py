from pathlib import Path
from itertools import combinations,combinations_with_replacement,permutations
from sympy import Matrix,ZZ, factor
from sympy.polys.matrices import DomainMatrix
from collections import defaultdict
L=[list(map(int,l.split())) for l in Path('residual.in').read_text().splitlines()[1:]]
n=10;G={e:k for e,k in zip(combinations(range(n),2),L[3])};z=Path('residual.pivots').read_text().splitlines()[3]
def d(a,b):return 0 if a==b else G[tuple(sorted((a,b)))]
def lin(a,b):
 v=defaultdict(int);v[d(0,a)]+=1;v[d(0,b)]+=1;v[d(a,b)]-=1
 return [(i,z) for i,z in v.items() if i and z]
_,rr,dd,_,*e=map(int,z.split());I=list(combinations(range(1,n),3));C=list(combinations_with_replacement(range(1,9),3))
M={q:i for i,q in enumerate(C)}
R=[]
for a,b in zip(e[::2],e[1::2]):
 v=[0]*len(C)
 for p in permutations(range(3)):
  sg=(-1)**sum(p[i]>p[j] for i,j in combinations(range(3),2))
  for i,x in lin(I[a][0],I[b][p[0]]):
   for j,y in lin(I[a][1],I[b][p[1]]):
    for k,z in lin(I[a][2],I[b][p[2]]):
     v[M[tuple(sorted((i,j,k)))]]+=sg*x*y*z
 R.append(v)
m=DomainMatrix.from_list(R,ZZ).convert_to(__import__('sympy').QQ)
K=m.nullspace().to_list()

assert len(K)==4
# Each identity is checked on a basis for the nullspace of actual mixed minor rows.
from fractions import Fraction as F
def ident(target,rule):
 def idx(w):return M[tuple(map(int,w))]
 for v in K:
  assert F(str(v[idx(target)]))==sum(F(str(v[idx(w)]))*a for w,a in rule.items()), (target,rule,v)
ident('378',{'778':-2,'788':2})
ident('388',{'778':-F(13,2),'788':6})
ident('678',{'778':-F(3,2),'788':2})
ident('288',{'788':-1,'888':1})
ident('488',{'688':2,'888':-1})
ident('188',{'688':1,'778':-F(13,2),'788':5})
ident('578',{'778':F(1,2)})
print('Verified all seven moment identities from 116 exact rational Gram rows.')
