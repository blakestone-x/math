#!/usr/bin/env python3
"""Exceptional /9 common-center chart: exact cross-coincident midpoint exclusion."""
from collections import Counter
from itertools import combinations,permutations,product
from fractions import Fraction
from functools import lru_cache
import sympy as S
from sympy.polys.rings import ring

t=2*S.cos(S.pi/9)
K=S.QQ.algebraic_field(t)
tau=K.from_sympy(t)
one=K.one; zero=K.zero;half=one/(2*one)
W,x,y=ring("x,y",K)
H,h=ring("h",K)

def plus(u,v):return (u[0]+v[0],u[1]+v[1])
def minus(u,v):return (u[0]-v[0],u[1]-v[1])
def times(u,v):return (u[0]*v[0]-u[1]*v[1],u[0]*v[1]+u[1]*v[0]+tau*u[1]*v[1])
def mult(t,u):return (u[0]*t,u[1]*t)
def norm(u):return u[0]*u[0]+tau*u[0]*u[1]+u[1]*u[1]
def zpower(k):
 z=(zero,one);p=(one,zero)
 for i in range(k%18):p=times(p,z)
 return p
om=zpower(-6)
om2=zpower(-12)
z=zpower(1)
dirs=(zpower(0),z,om,times(z,om),om2)
pairs=tuple(combinations(range(5),2))
D4=tuple(p for p in permutations(range(4)) if {p[0],p[3]} in ({0,3},{1,2}))

def typ(ids):
 return len({min(tuple(ids[4*b+j] for j in p) for p in D4) for b in range(10)})
def group(v):
 d={}
 ids=tuple(d.setdefault(f,len(d)) for f in v)
 return len(d),typ(ids)

@lru_cache(maxsize=None)
def tbox(bits):
 u=S.symbols('u')
 P=S.Poly(S.minimal_polynomial(t,u),u)
 assert P.as_expr()==u**3-3*u-1
 (a,b),m=P.intervals(eps=S.Rational(1,2**bits))[-1]
 return Fraction(int(a.p),int(a.q)),Fraction(int(b.p),int(b.q))
@lru_cache(maxsize=None)
def sign(u):
 if not u:return 0
 v=u.to_list()
 if len(v)==1:return 1 if v[0]>0 else -1
 for bits in (8,16,32,64,128,256,512):
  lo,hi=tbox(bits);a=b=Fraction(0)
  for c in v:
   d=Fraction(c.numerator,c.denominator)
   vv=[x*y+d for x in (a,b) for y in (lo,hi)]
   a,b=min(vv),max(vv)
  if a>0:return 1
  if b<0:return -1
 raise AssertionError(u)
def sigD(A,B,D):
 u=sign(A);v=sign(B)
 if not D or not v:return u
 if not u or u==v:return v
 return u*sign(A*A-B*B*D)

def allblocks(U,V):
 M=(U,V,times(om,U),times(om,V),times(om2,U))
 blocks=[]
 for i,j in pairs:
  Q=[]
  for e,f in ((1,1),(-1,1),(1,-1),(-1,-1)):
   Ui=plus(M[i],mult(e*half,dirs[i]));Vj=plus(M[j],mult(f*half,dirs[j]))
   Q.append(norm(minus(Ui,Vj)))
  blocks.append(tuple(Q))
 return tuple(blocks)

def substitute(f,X,Y):
 z=H.zero
 for (i,j),a in f.items():
  term=H.ground_new(a)
  if i:term*=X**i
  if j:term*=Y**j
  z+=term
 return z
def linecheck(blocks,ell):
 a=ell.get((1,0),zero);b=ell.get((0,1),zero);c=ell.get((0,0),zero)
 X,Y= (-(b*h+c)/a,h) if a else (h,H.ground_new(-c/b))
 V=tuple(substitute(f,X,Y) for row in blocks for f in row)
 n,types=group(V); C=Counter(lines=1);out=[]
 if types<5:C['type_line']+=1;return C,out
 if n<=7:
  C['continuous']+=1;out.append(('line',ell,n,types));return C,out
 vv=tuple(dict.fromkeys(V))
 P=set()
 for f,g in combinations(vv[:8],2):
  p=f-g
  if p.degree()>0:P.add(p.monic())
 C['candidate_poly']+=len(P)
 for p in P:
  a,b,c=tuple(p.get((i,),zero) for i in range(3))
  if p.degree()==1:
   assert b==one; Roots=[(-a,zero,zero)]
  else:
   assert p.degree()==2 and c==one
   D=b*b-4*a
   if sign(D)<0:C['nonreal']+=1;continue
   Roots=[(-b*half,e*half,D) for e in ((-1,1) if D else (1,))]
  for A,B,D in Roots:
   C['root']+=1
   ids=[];vals=[]
   for f in V:
    u,v,w=tuple(f.get((i,),zero) for i in range(3))
    g=u+v*A+w*(A*A+B*B*D)
    qv=v*B+2*w*A*B
    j=next((i for i,(a,b) in enumerate(vals) if not sigD(g-a,qv-b,D)),None)
    if j is None:j=len(vals);vals.append((g,qv))
    ids.append(j)
   if len(vals)>7:C['palette']+=1;continue
   if typ(ids)<5:C['type_root']+=1;continue
   if any(sigD(g,h,D)<=0 or sigD(g-one,h,D)>=0 for g,h in vals):
    C['invalid_length']+=1;continue
   C['residual']+=1
   out.append((ell,p,A,B,D,len(vals),typ(ids)))
 return C,out


def constants():
 R,a,b,c,d=ring("a,b,c,d",K)
 U=(a,b);V=(c,d);Z=(R.zero,R.zero)
 m=(Z,minus(V,U),minus(times(om,U),U),minus(times(om,V),U),minus(times(om2,U),U))
 for (i,j),(e,f),k in (((0,4),(0,2),15),((1,4),(0,3),15),((2,3),(0,1),12),
                         ((2,4),(0,2),12),((3,4),(1,2),12)):
  assert minus(m[j],m[i])==times(zpower(k),minus(m[f],m[e]))
 d=(1,2,4)
 assert tuple(min(g,9-g) for g in (1,2,5))==d
 cc=tau*half; ss=(2*one-tau)*half*half
 v=K.convert(S.Rational(14,25))
 assert sign(cc-3*half*half)>0
 assert sign(3*v*v-cc)>0
 a=K.convert(S.Rational(7,40))
 assert sign(a*a-ss)>0
 B=Fraction(3,50)
 assert Fraction(7,40)+2*B<Fraction(1,2)-Fraction(7,4)*B
 assert Fraction(1,2)+Fraction(7,4)*B<Fraction(7,10) and Fraction(7,10)**2<Fraction(1,2)
 print('five common-center identities; 20,40,80 degree cross angles; exact radius signs',flush=True)

def main():
 constants()
 U=(x,y)
 for j,R in enumerate((zpower(0),om,om2)):
  V=times(R,U)
  blocks=allblocks(U,V)
  f=tuple(dict.fromkeys(v for row in blocks for v in row))
  base=3*norm(U)
  fixed=tuple(p for p in f if all(sum(e)==0 for e in p))
  live=tuple(p for p in f if p not in fixed)
  print('zero displacement',j,'fixed',len(fixed),'live',len(live),flush=True)
  assert len(fixed)==2 and len(live)==16
  assert all(max(map(sum,p-base))<=1 for p in live)
  panel=live[:8]
  L=set()
  for a,b in combinations(panel,2):
   g=a-b
   assert 0<=max(map(sum,g))<=1
   if max(map(sum,g)):L.add(g.monic())
  n=Counter()
  assert len(L)==24
  for ell in sorted(L,key=lambda p:repr(sorted(p.items()))):
   m,out=linecheck(blocks,ell)
   n.update(m)
   assert not out,(j,out)
  print('total',j,dict(sorted(n.items())),flush=True)
if __name__=='__main__':
 main()
