"""Find, then verify a sign-definite planar Gram consequence in length-gap variables."""
import itertools as it
import functools as ft
import math,sys
from sympy.polys.matrices import DomainMatrix
from sympy import ZZ, Matrix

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

if __name__=='__main__':
 import subprocess,json,sys
 from fractions import Fraction
 W=json.load(open(sys.argv[1]));data='10 '+str(len(W))+'\n'+'\n'.join(' '.join(w['word']) for w in W)+'\n'
 out=subprocess.check_output([sys.argv[2],'0','1009','1'],input=data,text=True)
 for i,line in enumerate(out.splitlines()):
  ii,r,d,unused,*p=map(int,line.split());w=W[i];assert ii==i and r==w['rank'] and d==w['dimension'] and len(p)==2*r
  if w['kind']=='regular':
   assert w['word']=='135777531246786422456864234686124681357246242';print(i,'separate octagon');continue
  if w['kind']=='full':
   assert r==d;print(i,'full',r);continue
  f=build(10,list(map(int,w['word'])))
  mx=DomainMatrix.from_list([f(j,k) for j,k in zip(p[::2],p[1::2])],ZZ)
  rr,den,piv=mx.rref_den(method='FF');R=rr.to_list()
  if den<0:R=[[-int(x) for x in row] for row in R]
  if w['kind']=='single': z=R[w['row']]
  else:
   assert w['kind']=='combination'
   z=[sum(Fraction(s)*int(R[j][c]) for j,s in w['comb']) for c in range(d)]
  assert all(y>=0 for y in z) and any(y>0 for y in z);print(i,'strictly positive cubic',r)
