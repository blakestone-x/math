from sympy import QQ
from sympy.polys.rings import ring
from itertools import product
from functools import lru_cache
from collections import Counter
R,b,a=ring('b,a',QQ); T,u=ring('a',QQ)
@lru_cache(None)
def rf(F,G):
 V=F.resultant(G)
 if not V:return None
 assert V.ring.symbols==T.symbols
 return frozenset(p.monic() for p,j in V.factor_list()[1] if p.monic()!=u)
def ints(a,b):
 if a is None:return b
 if b is None:return a
 return a&b
import sympy as sp
def joint(pp,*eq):
 p=sp.Poly(pp.as_expr(),pp.ring.symbols[0],domain=QQ).monic()
 z=sp.Dummy('rational_projection_root')
 K=QQ.algebraic_field((p,z))
 assert K.ext.root==z and [QQ.to_sympy(c) for c in K.mod.to_list()]==p.all_coeffs()
 U,v=ring('minor_b',K)
 def im(F):
  dd={}
  for (i,j),c in F.items():dd[(i,)]=dd.get((i,),K.zero)+K.convert(c)*K.unit**j
  return U.from_dict(dd)
 g=im(eq[0])
 for f in eq[1:]:g=g.gcd(im(f))
 return p,g.monic()
for sig in (1,-1):
 L=2*a;A=b*(2+sig*b);B=A-2*sig*a*a
 M=(A,B);Y=(L*a,L*b)
 near=set((m-L)**2+(L+s*y)**2 for m,y in zip(M,Y) for s in (1,-1))
 far=set((m+L)**2+(L+s*y)**2 for m,y in zip(M,Y) for s in (1,-1))
 assert len(near)==len(far)==3
 opts=[]
 for n,f in product(sorted(near,key=str),sorted(far,key=str)):
  W=(f-n).exquo(4*L)
  G=(W-L)**2+L*L-n
  if not G:print('axis identity',sig,W,n,f,flush=True)
  opts.append((W,G))
 for eta in (1,-1):
  F=(A+B)**2+(Y[0]-eta*Y[1])**2-8*L**2
  count=Counter()
  for j,(m,y) in enumerate(zip(M,Y)):
   for W,G in opts:
    D=(W+m)**2+y*y-8*L*L
    p=ints(rf(F,G),rf(F,D))
    count[None if p is None else len(p)]+=1

    assert p is not None
    for pp in p:
     if pp in (u-2,u+2,u**3+2*u**2-3*u-2):continue
     assert pp==u**3-2*u**2-3*u+2
     p1,h=joint(pp,F,G,D)
     K=h.ring.domain;V=h.ring.gens[0];r=K.unit
     assert h==V+h.ring.ground_new(sig*(2+r-r*r)),(sig,eta,j,pp,h)
     print("physical a cubic",sig,eta,j,"b=-sign*(2+a-a^2)",flush=True)
  assert count=={0:13,2:4,3:1}
  print('ONE aggregate',sig,eta,sorted(count.items()),flush=True)
 Bs=[]
 for m,y in zip(M,Y):
  Bs.append([rf(G,(W+m)**2+y*y-8*L*L) for W,G in opts])
 count=Counter()
 for j,k in product(range(9),repeat=2):
  p=ints(Bs[0][j],Bs[1][k])
  count[None if p is None else len(p)]+=1
  assert p is not None
  assert all(v in (u-2,u+2,u**2-8) for v in p)
 assert count=={0:47,1:24,2:10}
 print('TWO aggregate',sig,sorted(count.items()),flush=True)
