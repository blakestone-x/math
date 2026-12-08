"""Independent terminal audit for the four larger projected profiles.
Run with Python and SymPy. The main projection certificate provides this short list.
This script overcounts negative heights or nonreal roots, which is safe for the bound.
"""
from sympy import Poly, QQ, sqrt, Symbol, Rational
from itertools import combinations
u=Symbol("u")
for t in [sqrt(5)-2,Rational(1,2),sqrt(5)/5,Rational(1,3)]:
 K=QQ if t.is_Rational else QQ.algebraic_field(t)
 def P(x):return Poly(x,u,domain=K)
 A=[P(1-t),P(1+t),P(2),P(2*t),P(u+1),P(u-1),P(u+t),P(u-t)]
 S=[x*x for x in A]
 uniq=set(S)
 if len(uniq)!=8:
  assert t==Rational(1,3)
  print(t,"anchor palette identically collides"); continue
 factors={}
 def add(Ds,N,H):
  for H0 in Ds:
   if H0.degree()<=0:continue
   for Q,e in H0.factor_list()[1]:
    Q=Q.monic()
    if any(not W.rem(Q) for W in S):continue
    if any(not (W-V).rem(Q) for W,V in combinations(S,2)):continue
    Hr=H.rem(Q)
    if not Hr:continue
    factors.setdefault(Q,set()).add((N.rem(Q),Hr))
 for r in S:
  for s in S:
   N=r-s
   H=16*r-(N+P(4))**2
   c=[P(-t),P(t),P(u)]
   target=[P(4)*r+(v+1)*(P(4)*(v-1)-2*N) for v in c]
   ds=[[x-4*w for w in S] for x in target]
   old=[None]
   for vals in ds:
    nxt=set()
    for q in old:
     for f in vals:
      z=q if not f else f.monic() if q is None else q.gcd(f).monic()
      if z is None or z.degree()>0:nxt.add(z)
    old=list(nxt)
   if None in old:raise ValueError("unexpected generic profile")
   add(old,N,H)
 m=max(map(len,factors.values()),default=0)
 assert (m,len(factors))==((1,2) if t==sqrt(5)-2 else (0,0))
 print("t=",t,"profiles",m,"factors",len(factors),"counts", sorted([len(x) for x in factors.values()],reverse=True),flush=True)
