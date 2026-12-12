"""Replay exact Gram-monomial certificates on lexicographically ordered hull chords.

No numerical solver is used. Each positive gap is a difference of consecutive
squared distances after dropping any rank absent from the hull.
"""
import json
import math
import functools as ft
import itertools as it
from fractions import Fraction
from pathlib import Path
from sympy import ZZ, GF
from sympy.polys.matrices import DomainMatrix

@ft.lru_cache(maxsize=24000)
def cube(A,B,C):
 r=len(A)
 return tuple(sum(math.prod(D[p] for p,D in zip(f,(A,B,C))) for f in set(it.permutations(w))) for w in it.combinations_with_replacement(range(r),3))

def build(n,r,anchor=0):
 labs=sorted(set(r))
 I={tuple(e):v for e,v in zip(it.combinations(range(n),2),r)}
 I.update({(b,a):v for (a,b),v in tuple(I.items())})
 I.update({(a,a):0 for a in range(n)})
 idx=[i for i in range(n) if i!=anchor]
 def gap(v):return tuple(int(q<=v) for q in labs)
 def g(i,j):
  a,b,c=I[anchor,i],I[anchor,j],I[i,j]
  return tuple(u+v-w for u,v,w in zip(gap(a),gap(b),gap(c)))
 G={(a,b):g(a,b) for a in idx for b in idx}
 tri=list(it.combinations(idx,3))
 def row(i,j):
  h=[0]*(len(labs)*(len(labs)+1)*(len(labs)+2)//6)
  for sigma in it.permutations(range(3)):
   sign=(-1)**sum(sigma[e]>sigma[f] for e in range(3) for f in range(e+1,3))
   A,B,C=sorted(G[a,tri[j][f]] for a,f in zip(tri[i],sigma))
   for k,v in enumerate(cube(A,B,C)):h[k]+=sign*v
  return h
 return row
def run(rows):
 n=9
 totals={}
 for j,word,r,d,E,code in rows:
  assert len(word)==36 and len(E)==r
  assert all('1'<=q<='8' for q in word)
  if code=='mixed terminal separately verified':
   assert word in ('248876422678874347887135682347124132','257886522578875256887246781457346142')
   tag='mixed terminal (separate certificate)'
  else:
   fn=build(n,list(map(int,word)))
   M=[fn(a,b) for a,b in E]; assert all(len(row)==d for row in M)
   if code=='full':
    assert r==d
    # A nonzero integer determinant modulo a prime is nonzero over Q.
    assert DomainMatrix.from_list(M,GF(1009)).rank()==d
    tag='full cubic span'
   else:
    tag=code[0]
    RR,den,piv=DomainMatrix.from_list(M,ZZ).rref_den(method='FF')
    assert len(piv)==r and den!=0
    A=RR.to_list()
    if den<0:A=[[-v for v in row] for row in A]
    if tag=='single':
     t=A[code[1]]
    else:
     assert tag=='combination'
     ids,weights=code[1:]
     c=[Fraction(f) for f in weights]
     t=[sum(q*A[k][i] for q,k in zip(c,ids)) for i in range(d)]
    assert min(t)>=0 and max(t)>0
  totals[tag]=totals.get(tag,0)+1
 return totals

if __name__=='__main__':
 import sys
 here=Path(__file__).resolve().parent
 if len(sys.argv)>1:
  paths=[here/f'gram-ledger-{sys.argv[1]}.json']
 else:
  paths=sorted(here.glob('gram-ledger-*.json'))
 rows=[r for path in paths for r in json.loads(path.read_text())]
 if len(paths)==3:
  assert sorted(r[0] for r in rows)==list(range(90))
  assert len(set(r[1] for r in rows))==90
 print(json.dumps(run(rows),sort_keys=True))
