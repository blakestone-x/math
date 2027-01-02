#!/usr/bin/env python3
"""Exact rational radical and quotient-pencil checks; independent diagnostic."""
import sympy as S
from itertools import product
Q=S.Rational
J2=S.Matrix([[0,1],[-1,0]])
Z=S.diag(-1,1)
def J(n):return S.diag(*([J2]*n)) if n else S.zeros(0)
def symp(M):return M.T*J(M.rows//2)*M==J(M.rows//2)
# Mode-mixing shears in paired coordinates, exact rational symplectic.
def shear(n,coeff):
 M=S.eye(2*n)
 for (i,j),a in coeff.items(): M[2*i,2*j+1]+=a
 assert symp(M)
 return M
def gain(types):
 return S.diag(*[c*(Z if p else S.eye(2)) for c,p in types])
def check(t1,t2):
 n=len(t1); Jn=J(n)
 Xin=shear(n,{(0,0):Q(1,2),(0,n-1):Q(1,3),(n-1,0):Q(1,3)})
 O1=shear(n,{(0,0):2})
 O2=shear(n,{(n-1,n-1):-3,(0,n-1):Q(2,5),(n-1,0):Q(2,5)})
 D1,D2=gain(t1),gain(t2)
 X1=Xin*D1*O1; X2=Xin*D2*O2
 K=X1.inv()*X2
 d1=Jn-X1.T*Jn*X1; d2=Jn-X2.T*Jn*X2; dc=Jn-K.T*Jn*K
 source=K.T*d1*K
 assert d2==source+dc
 # Check actual radical inclusion in general original coordinates.
 inc=all(source*w==S.zeros(2*n,1) and dc*w==S.zeros(2*n,1) for w in d2.nullspace())
 # Use O2^{-1} section of the physical target defect quotient.
 tdiag=O2.inv().T*d2*O2.inv()
 sdiag=O2.inv().T*source*O2.inv()
 cdiag=O2.inv().T*dc*O2.inv()
 inds=[j for j in range(n) if tdiag[2*j,2*j+1]!=0]
 rad=[j for j in range(n) if j not in inds]
 assert inc==all(sdiag[2*j,2*j+1]==0 and cdiag[2*j,2*j+1]==0 for j in rad)
 if not inc:return "radical",None
 ix=[i for j in inds for i in (2*j,2*j+1)]
 if ix:
  Mt=tdiag.extract(ix,ix).inv()*sdiag.extract(ix,ix)
  vals=[sdiag[2*j,2*j+1]/tdiag[2*j,2*j+1] for j in inds]
  assert Mt==S.diag(*[v*S.eye(2) for v in vals])
 else: vals=[]
 if any(x<0 or x>1 for x in vals):return "spectrum",None
 r1,r2,rc=d1.rank()//2,d2.rank()//2,dc.rank()//2
 sizes=(r2-rc,r2-r1,r1+rc-r2)
 assert sizes==(sum(x==1 for x in vals),sum(x==0 for x in vals),sum(bool(0<x<1) for x in vals))
 return "allowed",sizes
# Three mode example: inherited, new, active.
example=check([(Q(3,5),0),(Q(1),0),(Q(3,5),0)],
              [(Q(3,5),0),(Q(4,5),0),(Q(3,13),0)])
assert example==("allowed",(1,1,1)),example
# Exhaustive 2-mode combinations of 5 phase types on each source and target.
types=[(Q(3,5),0),(Q(1),0),(Q(3,2),0),(Q(3,5),1),(Q(3,2),1)]
counts={}; sizes=set()
for arr in product(types, repeat=4):
 why,sz=check(arr[:2],arr[2:])
 counts[why]=counts.get(why,0)+1
 if sz is not None:sizes.add(sz)
assert counts["allowed"]>0 and counts["radical"]>0 and counts["spectrum"]>0
print("Inherited/new/active example",example)
print("625 exact rational gain-pair checks",counts)
print("admissible block size triples",sorted(sizes))
