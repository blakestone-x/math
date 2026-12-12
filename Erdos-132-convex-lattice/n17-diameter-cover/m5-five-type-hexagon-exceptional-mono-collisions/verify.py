#!/usr/bin/env python3
"""Exact mono-stratum test, exceptional /6 five-type chart."""
from collections import Counter
from itertools import combinations, product
from fractions import Fraction as Q
from functools import lru_cache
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

@lru_cache(maxsize=None)
def sign(u):
 if not u:return 0
 v=u.to_list()
 if len(v)==1:return 1 if v[0]>0 else -1
 assert len(v)==2
 b,a=v
 if not a:return 1 if b>0 else -1
 if (a>0)==(b>0):return 1 if a>0 else -1
 D=a*a-3*b*b
 assert D
 return (1 if a>0 else -1)*(1 if D>0 else -1)
def sigD(A,B,D):
 u=sign(A);v=sign(B)
 if not D or not v:return u
 if not u or u==v:return v
 return u*sign(A*A-B*B*D)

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

def analyze_lines(T):
 V=tuple(subst(f,T,H) for f in Z)
 vv=tuple(dict.fromkeys(V))
 na,nt=mapvals(V,lambda z:z)
 assert len(vv)==na
 C=Counter(lines=1)
 if nt<5:
  C['type_line']+=1
  return C,[]
 if na<=7:
  C['continuous']+=1
  return C,[('continuous',na,nt)]
 P=set()
 for f,g in combinations(vv[:8],2):
  p=f-g
  if p.degree()>0:P.add(p.monic())
 C['candidate_poly']+=len(P)
 out=[]
 for p in P:
  d,c,b=tuple(p.get((i,),z0) for i in range(3))
  if p.degree()==1:
   assert c==z1
   D=z0
   A=-d
   B=z0
   Roots=[(A,B,D)]
  else:
   assert p.degree()==2 and b==z1
   D=c*c-4*d
   if sign(D)<0:C['nonreal']+=1;continue
   Roots=[(-c*half, e*half, D) for e in ((-1,1) if D else (1,))]
  for A,B,D in Roots:
   C['root']+=1
   rem=[]
   reps=[]
   for f in V:
    u,v,w=tuple(f.get((i,),z0) for i in range(3))
    y0=u+v*A+w*(A*A+B*B*D)
    y1=v*B+2*w*A*B
    I=next((j for j,(a,b) in enumerate(reps) if not sigD(y0-a,y1-b,D)),None)
    if I is None:I=len(reps);reps.append((y0,y1))
    rem.append(I)
   if len(reps)>7:
    C['palette']+=1;continue
   if typ(rem)<5:
    C['type_root']+=1;continue
   if any(sigD(u,v,D)<=0 or sigD(u-z1,v,D)>=0 for u,v in reps):
    C['unit_or_zero']+=1;continue
   C['residual']+=1
   out.append((p,A,B,D,len(reps),typ(rem)))
 return C,out

def primary():
 lines=[
  (1,(h,H.zero,H.zero,-r*h)),(1,(H.zero,r*h,h,H.zero)),
  (2,(h,H.zero,h,H.zero)),(2,(h,H.zero,-h,H.zero)),
  (4,(H.zero,h,H.zero,h)),(4,(H.zero,h,H.zero,-h)),
  (5,(H.zero,h,r*h,H.zero)),(5,(-r*h,H.zero,H.zero,h))]
 sums=Counter()
 for i,T in lines:
  assert len({subst(f,T,H) for f in FF[i-1]})==1
  C,out=analyze_lines(T)
  assert not out and C==dict(lines=1,type_line=1),(i,T,C,out)
  print('mono line',i,dict(sorted(C.items())),flush=True)
  sums.update(C)
 print('all nonperpendicular mono lines',dict(sorted(sums.items())),flush=True)

def perpendicular():
 T,Rx,Ry=ring("u,v",K)
 G=(Rx,Ry,-Ry,Rx)
 vals=tuple(dict.fromkeys(subst(f,G,T) for j,F in enumerate(FF) if j!=2 for f in F))
 assert len(vals)==16
 assert all(max(map(sum,v-3*(Rx*Rx+Ry*Ry)))<=1 for v in vals)
 L=set()
 for f,g in combinations(vals[:8],2):
  j=f-g
  assert max(map(sum,j))<=1
  if max(map(sum,j))==1:L.add(j.monic())
 assert L
 C=Counter()
 for k in sorted(L,key=lambda x:repr(sorted(x.items()))):
  t=k.get((0,0),z0)
  d=k.get((1,0),z0)
  e=k.get((0,1),z0)
  if d:
   p0,p1=-(e*h+t)/d,h
  else:
   p0,p1=h,H.ground_new(-t/e)
  W=(p0,p1,-p1,p0)
  out,Zc=analyze_lines(W)
  C.update(out)
  assert not Zc,(k,Zc)
 assert len(L)==20 and C==dict(candidate_poly=261,lines=20,nonreal=9,palette=214,root=298,type_line=4,type_root=84)
 print('perpendicular lines',len(L),dict(sorted(C.items())),flush=True)

def constants():
 a=S.sqrt(3);d=S.sqrt(2);q=S.sqrt(S.Rational(3,2))
 s=(S.sqrt(6)-d)/4;B=S.Rational(19,200)
 C=d+q
 rho=(S.sqrt(C*C+1)-C)/2
 crude=(S.sqrt(8)-S.sqrt(7))/2
 def check(v):assert S.simplify(v).is_positive,v
 check(B-rho);check(crude-S.Rational(1,20))
 check(a-2+d/5)
 check(2-8*B)
 check(S.Rational(1,2)-s-2*B)
 check(1/d-2*B-(s+2*B))
 check(1/d-S.Rational(1,2)-a*B)
 check(S.sqrt(a/2)-1/d-2*B)
 check(S.Rational(1,2)+4*B*B-2*B-(S.Rational(1,4)+3*B*B))
 check(a/2-S.Rational(2,3))
 check(S.Rational(1,4)-2*s*s)
 check(S.Rational(1,2)-4*s*s)
 check(S.Rational(1,2)-s-2*S.sqrt((4*s*s-S.Rational(1,4))/3))
 print('exact constants: path separations, count-to-radius inequalities and subset guard',flush=True)

if __name__=='__main__':
 primary()
 perpendicular()
 constants()
