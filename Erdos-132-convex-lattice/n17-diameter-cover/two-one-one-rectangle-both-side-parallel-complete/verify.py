from sympy import QQ
from sympy.polys.rings import ring
from itertools import product,combinations
from collections import Counter
R,t,p=ring('t,p',QQ)
Q,q=ring('p',QQ)
L=1+p*p; U=1-p*p; V=2*p
def candidate(f,g):
 h=f.resultant(g)
 if not h:return None
 return [f0.monic().as_expr() for f0,e in h.factor_list()[1]]
def fields(typ,which,b):
 m,n=(U,V) if which=='H' else (V,U)
 A=(L+b*m)**2+n*n
 C=L+b*m if typ=='L' else n
 return A,C
def base(b):return 4*(U if b==1 else V)**2

import sympy as sp
from math import comb
from functools import lru_cache
def bern(v,l=QQ(1,4),h=QQ(7,20)):
 w=l+(h-l)*q;z=Q.zero
 for j in range(v.degree(),-1,-1):z=z*w+v.get((j,),QQ.zero)
 a=[sum(z.get((j,),QQ.zero)*QQ(comb(i,j),comb(v.degree(),j)) for j in range(i+1)) for i in range(v.degree()+1)]
 return min(a)>0 or max(a)<0
@lru_cache(None)
def pset(f,g):
 P=f.resultant(g);assert P
 return sorted({v.monic() for v,e in P.factor_list()[1] if v.monic()!=q*q-4*q+1 and not bern(v)},key=str)
@lru_cache(None)
def fielddata(p0):
 p1=sp.Poly(p0.as_expr(),p0.ring.symbols[0],domain=QQ).monic()
 D=sp.Dummy('rectangle_aspect');K=QQ.algebraic_field((p1,D))
 assert K.ext.root==D and [QQ.to_sympy(x) for x in K.mod.to_list()]==p1.all_coeffs()
 T,s=ring('shift',K);r=K.unit
 def im(F):
  out={}
  for (i,j),cc in F.items():out[(i,)]=out.get((i,),K.zero)+K.convert(cc)*r**j
  return T.from_dict(out)
 return K,T,s,im
def DS(P,Q):return (P[0]-Q[0])**2+(P[1]-Q[1])**2
def packet(Htyp,p0,f,g,centertype,meta):
 row=Counter()
 K,T,s,im=fielddata(p0)
 F,G=im(f),im(g)
 h=F.gcd(G)
 assert h,(Htyp,p0,centertype,meta)
 C0,C1,ss=im(U),im(V),im(L)
 H=[(s+ss,T.zero),(s-ss,T.zero)] if Htyp=='L' else [(ss,s),(-ss,s)]
 square=[(a0*C0,b0*C1) for a0,b0 in product((1,-1),repeat=2)]
 old=[DS(P,Q) for i,P in enumerate(square) for Q in square[i+1:]]
 old += [DS(P,Q) for P in H for Q in square]
 if centertype=='I':
  c,d=meta
  dx,dy=im(c[0])/im(c[1]),im(d[0])/im(d[1])
  centers=[(e*dx,f0*dy) for e,f0 in product((1,-1),repeat=2)]
 else:
  typ,n,d=meta
  shift=im(n)/im(d)
  centers=[(e*shift,T.zero) if typ=='T' else (T.zero,e*shift) for e in (1,-1)]
 row['lifted']+=1
 for g,e in h.factor_list()[1]:
  row['shift factors']+=1
  for a0,b0 in centers:
   J=[(a0,b0+ss),(a0,b0-ss)]
   dist=old+[DS(P,Q) for P,Q in product(J,square+H)]
   lev={v.rem(g) for v in dist}
   if T.zero in lev or len(lev)>8:continue
   dd=(4*ss*ss).rem(g)
   if any(v.rem(g)==dd for v in dist[6:]):continue
   raise AssertionError((Htyp,centertype,p0.as_expr(),g.as_expr(),list(map(str,(a0,b0)))))
 return row
interior=Counter();axial=Counter()
for Htyp,band in product('LT',(-1,1)):
 hb,hc=fields(Htyp,'H',band);qb,qc=fields('L','Q',band)
 f=hb+t*t-6*band*hc*t-base(band)
 g= U*U*qc*qc*(qb-hb-t*t+2*band*hc*t)+(U*U+qc*qc)*hc*hc*t*t
 F=pset(f,g)
 interior['factor']+=len(F)
 for p0 in F:interior.update(packet(Htyp,p0,f,g,'I',((hc*t,U),(hc*t,qc))))
for Htyp,Qtyp,band in product('LT','LT',(-1,1)):
 hb,hc=fields(Htyp,'H',band);qb,qc=fields(Qtyp,'Q',band)
 Hb,Hc=fields(Htyp,'H',-band);Qb,Qc=fields(Qtyp,'Q',-band)
 H=(hb+t*t-2*hc*t,hb+t*t+2*hc*t)
 HH=(Hb+t*t-2*Hc*t,Hb+t*t+2*Hc*t,base(-band))
 ordered=H+(base(band),) if band==-1 else (base(band),)+H
 for l,high in combinations(ordered,2):
  n=high-l; d=4*qc
  f=n*n+(qb*2-l-high)*d*d/2
  for m,sig in product(HH,(-1,1)):
   g=d*(2*Qb+high+l-2*qb-2*m)+4*sig*Qc*n
   F=pset(f,g)
   axial['factor']+=len(F)
   for p0 in F:axial.update(packet(Htyp,p0,f,g,'A',(Qtyp,n,d)))

assert interior=={'factor':3,'lifted':3,'shift factors':3},interior
assert axial=={'factor':48,'lifted':48,'shift factors':60},axial
print("nonaxial vertical: 4 tied-band models, 3 aspect factors, 3 shift factors, zero palette survivors")
print("axial vertical: 144 models, 48 aspect factors, 60 shift factors, zero palette survivors")

