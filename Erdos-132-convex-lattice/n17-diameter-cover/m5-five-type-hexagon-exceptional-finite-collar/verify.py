#!/usr/bin/env python3
"""Exact finite algebraic collar test, exceptional /6 five-type chart."""
from collections import Counter
from itertools import combinations, product
import sympy as S
from sympy.polys.rings import ring

K=S.QQ.algebraic_field(S.sqrt(3))
a=K.from_sympy(S.sqrt(3))
z0=K.zero; z1=K.one; z2=K.convert(2)
half=z1/z2;quarter=half*half
r=2*z1-a
R,x,y,X,Y=ring("x,y,X,Y",K)
H,h=ring("h",K)

def kk(n):return K.convert(n)
def plus(u,v):return (u[0]+v[0],u[1]+v[1])
def minus(u,v):return (u[0]-v[0],u[1]-v[1])
def times(u,v):return (u[0]*v[0]-u[1]*v[1],u[0]*v[1]+u[1]*v[0])
def mult(t,u):return (u[0]*t,u[1]*t)
def norm(u):return u[0]*u[0]+u[1]*u[1]

z=(a*half,half)
om=(-half,-a*half)
om2=times(om,om)
U=(x,y); V=times(z,(X,Y))
M=(U,V,times(om,U),times(om,V),times(om2,U))
Dirs=((z1,z0),z,om,times(z,om),om2)
Pa=minus(V,U);Pb=minus(V,times(om,U)); Pp=minus(V,times(om2,U))
D0=norm(Pa);D1=norm(Pb)
Ss=(2*z1-a)*quarter; Cc=(2*z1+a)*quarter
Ac=2*Ss; Bc=2*Cc
p=X+y;q=Y-x
F1=tuple(Ss+d+e*t for d,t in ((D0,Ac*(X+x)+half*(Y-y)),
            (D1,-Ac*(X-x)+half*(Y+y))) for e in (-1,1))
F2=tuple(quarter+3*d+e*a*t for d,t in ((norm(U),y),(norm(V),Y)) for e in (-1,1))
F3=tuple(half+p*p+q*q+e*p+f*q for e,f in product((-1,1),repeat=2))
F4=tuple(3*quarter+3*d+e*3*t for d,t in ((norm(U),x),(norm(V),X)) for e in (-1,1))
F5=tuple(Cc+d+e*t for d,t in ((D0,Bc*(X-x)-half*(Y+y)),
            (D1,Bc*(X+x)+half*(Y-y))) for e in (-1,1))
FF=(F1,F2,F3,F4,F5)

blocks=[]
for i,j in combinations(range(5),2):
 b=[]
 for e,f in ((1,1),(-1,1),(1,-1),(-1,-1)):
  Ui=plus(M[i],mult(e*half,Dirs[i]));Vj=plus(M[j],mult(f*half,Dirs[j]))
  b.append(norm(minus(Ui,Vj)))
 blocks.append(tuple(b))
assert set(v for b in blocks for v in b)==set(v for F in FF for v in F)
D4=tuple(p for p in __import__('itertools').permutations(range(4)) if {p[0],p[3]} in ({0,3},{1,2}))
def typ(ids):
 return len({min(tuple(ids[4*b+j] for j in p) for p in D4) for b in range(10)})

def subst(f,G,Sring):
 d=Sring.zero
 for expo,c in f.items():
  t=Sring.ground_new(c)
  for a,x in zip(expo,G):
   if a:t=t*x**a
  d+=t
 return d

Z=tuple(v for b in blocks for v in b)
def mapvals(V,key):
 d={}
 codes=tuple(d.setdefault(key(v),len(d)) for v in V)
 return len(d),typ(codes)

from sympy.polys.groebnertools import groebner
def plane(rows):
 arr=[list(row) for row in rows]
 piv=[]
 for j in range(4):
  i=next((k for k in range(len(piv),len(arr)) if arr[k][j]),None)
  if i is None:continue
  u=len(piv);arr[i],arr[u]=arr[u],arr[i]
  w=arr[u][j];arr[u]=[x/w for x in arr[u]]
  for k in range(len(arr)):
   if k==u:continue
   w=arr[k][j]
   if w:arr[k]=[a-w*b for a,b in zip(arr[k],arr[u])]
  piv.append(j)
 assert len(piv)==2
 W,h,k=ring("h,k",K);T=[W.zero]*4
 g=iter((h,k))
 for i in range(4):
  if i not in piv:T[i]=next(g)
 for j,row in zip(piv,arr):
  T[j]=-sum((a*v for n,(a,v) in enumerate(zip(row,T)) if n not in piv),W.zero)
 return W,T
def run():
 n=Counter()
 for axis,g in enumerate((p,q)):
  pfree=(q,p)[axis]
  for cut,l in enumerate((r*(X+x)+(Y-y),-r*(X-x)+(Y+y),(X-x)-r*(Y+y),(X+x)+r*(Y-y))):
   row=lambda e:tuple(e.get(tuple(int(k==j) for k in range(4)),z0) for j in range(4))
   W,T=plane((row(g),row(l)))
   Vals=tuple(subst(f,T,W) for f in Z)
   UU=subst(norm(U),T,W);VV=subst(norm(V),T,W)
   p0=subst(pfree,T,W)
   for e,f,eta in product((-1,1),repeat=3):
    ff=(3*UU+a*e*T[1]-quarter-p0*p0+eta*p0,3*VV+a*f*T[3]-quarter-p0*p0+eta*p0)
    J0=tuple(groebner(ff,W))
    dims={i for i in range(2) if any(g and all(k==0 for j,k in enumerate(g.LM) if j!=i) for g in J0)}
    n['initial']+=1
    if W.one in J0:n['unit_initial']+=1;continue
    if len(dims)!=2:
     n['nonfinite']+=1; print('nonfinite',axis,cut,e,f,eta,J0,flush=True)
    else:n['finite']+=1
    seen=set()
    def visit(B):
     if B in seen:return
     seen.add(B);n['nodes']+=1
     if W.one in B:n['unit']+=1;return
     vv=tuple(f.rem(list(B)) for f in Vals)
     if W.zero in vv or W.one in vv:n['boundary']+=1;return
     if mapvals(vv,lambda z:z)[1]<5:n['type']+=1;return
     D=tuple(dict.fromkeys(vv))
     if len(D)<=7:
      n['residual']+=1;print('residual',axis,cut,e,f,eta,B,len(D),flush=True);return
     possible={(a-b).monic() for a,b in combinations(D[:8],2) if max(map(sum,a-b))>0}
     for w in possible:visit(tuple(groebner([*B,w],W)))
    visit(J0)
 assert n==dict(boundary=104,finite=64,initial=64,nodes=338,type=64,unit=64),n
 print(dict(sorted(n.items())),flush=True)
def constants():
 a=S.sqrt(3);d=S.sqrt(2);s=(S.sqrt(6)-d)/4
 b=S.sqrt(a/2);rho=(b-1/d)/2
 assert S.simplify(1/d+2*rho-b)==0
 for v in (S.Rational(1,2)-s-2*rho,
           1/d-2*rho-(s+2*rho),
           1/d-S.Rational(1,2)-a*rho,
           S.Rational(1,2)-2*rho,
           S.Rational(1,4)+rho*rho-2*rho):
  assert S.simplify(v).is_positive,v
 print('exact radical path cutoff and perpendicular-center gap',flush=True)
if __name__=='__main__':
 constants()
 run()
