from fractions import Fraction as F
from itertools import combinations_with_replacement
from random import Random
def mm(a,b): return [[sum((x*y for x,y in zip(r,c)),F(0)) for c in zip(*b)] for r in a]
def tr(a): return [list(c) for c in zip(*a)]
def eye(n): return [[F(i==j) for j in range(n)] for i in range(n)]
def sub(a,b): return [[x-y for x,y in zip(r,s)] for r,s in zip(a,b)]
def powm(a,k):
 r=eye(len(a))
 for _ in range(k):r=mm(r,a)
 return r
def inv(a):
 n=len(a); b=[r+s for r,s in zip(a,eye(n))]
 for i in range(n):
  j=next(j for j in range(i,n) if b[j][i]); b[j],b[i]=b[i],b[j]; z=b[i][i];b[i]=[x/z for x in b[i]]
  for j in range(n):
   if i!=j:
    z=b[j][i];b[j]=[x-z*y for x,y in zip(b[j],b[i])]
 return [r[n:] for r in b]
def independent_columns(a):
 cols=[];inds=[]; n=len(a)
 for j,c in enumerate(zip(*a)):
  v=list(c)
  for w,i in cols:
   z=v[i];v=[x-z*y for x,y in zip(v,w)]
  if any(v):
   i=next(i for i,x in enumerate(v) if x);z=v[i];cols.append(([x/z for x in v],i));inds.append(j)
 return inds
def projector(a):
 inds=independent_columns(a);n=len(a)
 if not inds:return [[F(0)]*n for _ in range(n)]
 b=[[r[i] for i in inds] for r in a]
 return mm(mm(b,inv(mm(tr(b),b))),tr(b))
def hcat(*a):return [sum(rows,[]) for rows in zip(*a)]
def diag(xs):return [[F(x if i==j else 0) for j in range(len(xs))] for i,x in enumerate(xs)]
normal=0; eigvecs=0
for n in range(1,9):
 for lamI in combinations_with_replacement(range(-2,3),n):
  lam=list(map(F,lamI)); d=diag(lam); ss=sorted(map(abs,lam),reverse=True)
  for p in range(1,n+1):
   for H in range(1,5):
    r=max(ss[p*H] if p*H<n else 0,max((abs(l) for l in set(lam) if lam.count(l)>p),default=0))
    chosen=[i for i,l in enumerate(lam) if abs(l)>r]
    assert len(chosen)<=p*H
    groups=[chosen[j::p] for j in range(p)]; u=[row[:] for row in d]
    for g in groups:
     assert len(g)<=H and len({lam[j] for j in g})==len(g)
     for j in g:
      d0=F(1)
      for k in g:
       if k!=j:d0*=lam[j]-lam[k]
      f=lam[j]**len(g)/d0
      for i in g:u[i][j]-=f
    out=powm(u,H); expect=diag([0 if i in chosen else l**H for i,l in enumerate(lam)])
    assert out==expect
    assert max(map(abs,(out[i][i] for i in range(n))))==r**H
    normal+=1;eigvecs+=n
rng=Random(1327); nonsym=0; steps=0
for n in range(1,6):
 for p in range(1,n+1):
  for _ in range(12):
   S=[[F(rng.randrange(-2,3)) for _ in range(n)] for _ in range(n)]
   P=[[F(rng.randrange(-2,3)) for _ in range(p)] for _ in range(n)]
   for H in range(1,5):
    W=[[[F(0)]*n for _ in range(n)]]
    for j in range(1,H+1): W.append(projector(hcat(*[mm(powm(S,k),P) for k in range(j)])))
    U=eye(n)
    for j in range(H,0,-1):
     q=sub(eye(n),W[j-1]);B=mm(mm(q,powm(S,j-1)),P); inds=independent_columns(B)
     if inds:
      C=[[r[i] for i in inds] for r in B];Pp=[[r[i] for i in inds] for r in P]
      G=mm(mm(inv(mm(tr(C),C)),tr(C)),mm(q,powm(S,j)))
      M=sub(S,mm(Pp,G))
     else:M=S
     U=mm(M,U);steps+=1
    assert U==mm(sub(eye(n),W[H]),powm(S,H))
    nonsym+=1
print('PASS',normal,'normal diagonal spectra/p/H',eigvecs,'diagonal entries',nonsym,'arbitrary fixed-trunk horizons',steps,'feedback stages')
