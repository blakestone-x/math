import sympy as s,itertools as I
from collections import Counter
u,v,w=s.symbols('u v w')
def words():
  ans=set()
  for b in I.combinations(range(8),2):
    for c in I.combinations(set(range(8))-set(b),2):
      z=''.join('B' if i in b else 'C' if i in c else 'A' for i in range(8))
      r=z.translate(str.maketrans('BC','CB'))
      ans.add(min(z,r,z[::-1],r[::-1]))
  return sorted(ans)
def pref(x):
  z=s.Integer(1);V=[z]
  for y in x:
    z*=dict(A=u,B=v,C=w)[y];V.append(z)
  return V
def norm(x):return s.Poly(sum(pref(x)),w,v,u,domain=s.QQ)


T=[x for x in words() if x==x[::-1]]
from functools import lru_cache
import sys
lo,hi=map(int,sys.argv[1:3])
def distance_polys(xx):
 f=pref(xx);W=[0];Q=[0]
 for a in f[:-1]:
  W.append(s.expand(W[-1]+a))
  W0,d0=s.together(u**4*v**2*w**2/a).as_numer_denom()
  assert d0==1
  Q.append(s.expand(Q[-1]+W0))
 D={}
 for i,j in I.combinations(range(9),2):
  D[i,j]=s.Poly((W[i]-W[j])*(Q[i]-Q[j]),u,v,w,domain=s.ZZ)
 return D
def uv_coeff(poly):
 r={}
 for (i,j,k),a in s.Poly(poly,u,v,w,domain=s.ZZ).terms():
  r.setdefault(k,{}).setdefault(j,[]).append((i,int(a)))
 return r
def horizontal_coeff(poly):
 return uv_coeff(poly)[0]
def subst_u(F,a,p):
 return {k:[(j,sum(c*pow(a,i,p) for i,c in h)%p) for j,h in r.items()] for k,r in F.items()}
def subst_v(F,b,p):
 return {k:sum(q*pow(b,j,p) for j,q in r)%p for k,r in F.items()}
def ev(D,c,p):return sum(q*pow(c,k,p) for k,q in D.items())%p
@lru_cache(None)
def w_roots(p,a,b,c):return tuple(r for r in range(1,p) if (a*r*r+b*r+c)%p==0)
def dvals(x,p,a,b,c):
 S={'A':a,'B':b,'C':c}
 U=[0];V=[0];f=g=1
 for t in x:
  U.append((U[-1]+f)%p);V.append((V[-1]+g)%p)
  r=S[t];f=f*r%p;g=g*pow(r,-1,p)%p
 return {(i,j):(U[i]-U[j])*(V[i]-V[j])%p for i,j in I.combinations(range(9),2)}
def pts(P,H=None,all_primes=(23,31,43,53,67,83,97,109,127,151),degree=2):
 for p in all_primes:
  for a in range(1,p):
   PP=subst_u(P,a,p)
   HH=subst_u(H,a,p) if H is not None else None
   for b in range(1,p):
    if HH is not None and subst_v(HH,b,p).get(0,0):continue
    Q=subst_v(PP,b,p)
    if not Q.get(degree,0) or not Q.get(0,0):continue
    Z=w_roots(p,Q.get(2,0),Q.get(1,0),Q[0])
    if Z:
     assert len(Z) in (1,2)
     yield p,a,b,Z
def nine(xx,P,Ds):
 for p,a,b,Z in pts(P,all_primes=(23,31,43)):
  for c in Z:
   vals=dvals(xx,p,a,b,c); by={}
   for t in sorted(Ds,key=lambda k:(len(Ds[k].terms()),k)):
    by.setdefault(vals[t],t)
    if len(by)>=9:return tuple(by.values()),(p,a,b,c)
def mod_prove(x,P,H,degree=2):
 for p,a,b,Z in pts(P,H,degree=degree):
  # If P splits, all roots are covered, including the double-root case.
  ns=[len(set(dvals(x,p,a,b,c).values())) for c in Z]
  if min(ns)>=9:return (p,a,b,Z)
def factors(x,p,D):
 p0=s.Poly(p,w,domain=s.ZZ[u,v])
 R={}
 for i,j in I.combinations(range(len(D)),2):
  N=D[i]-D[j]
  _,N1=N.primitive()
  Nw=s.Poly(N1.as_expr(),w,domain=s.ZZ[u,v])
  L=s.Poly(p0.resultant(Nw),u,v,domain=s.ZZ)
  assert not L.is_zero
  for H,k in L.factor_list()[1]:
   assert H.content()==1
   R.setdefault(H,[]).append((i,j))
 return R

def reduce_word(P0,p2,F,x):
 # Return exact exclusions or reduced positive-degree polynomial in w.
 forbidden=(u,v,u+1,u*u+1,u*u+u+1,v+1,v*v+v+1,
            u-v,u*v-1,u*v+1,u*u*v+1,u**4+1,
            u**2*v+u**2+u+1,u**2*v+u*v+v+1,u*v+u+1,u*v+v+1)
 if F in forbidden:return 'direct forbidden phase',None
 det={
 ('ABACCABA',u**4*v**2+u**3*v**2+u**3*v+u**2*v+u*v+u+1):(-1,-1/(u**2*v)),
 ('ABCAACBA',u**4*v**2+u**3*v**2-u**2*v+u+1):(-1,u*v),
 ('BCAAAACB',u**4*v**2-u**3*v-u**2*v-u*v+1):(-1,-1/(u**4*v))}
 norm=lambda p:s.Poly(p,u,v,w,domain=s.QQ)
 HH=norm(F)
 if (x,F) in det:
  a,b=det[x,F]
  K=s.together(P0-p2*(w-a)*(w-b)).as_numer_denom()[0]
  assert norm(K).rem(HH).is_zero
  return 'two monomial turns forbidden',None
 rm={('AABCCBAA',u**4*v**2+u**2*v+1):u,
     ('BAACCAAB',u**4*v**2+u**4*v+u**3*v+u**2*v+u*v+v+1):-1}
 if (x,F) not in rm:return 'ordinary quadratic',P0
 a=rm[x,F]
 assert norm(P0.subs(w,a)).rem(HH).is_zero
 p1=s.Poly(P0,w).nth(1)
 return 'one forbidden turn removed',p2*w+p1+p2*a

assert 0<=lo<hi<=len(T)==6
for xx in T[lo:hi]:
 P=norm(xx)
 assert P.factor_list()[1]==[(P,1)]
 P0=uv_coeff(P.as_expr())
 D=distance_polys(xx)
 idx,wit=nine(xx,P0,D)
 print('initial witness',xx,idx,wit,flush=True)
 DD=[D[k] for k in idx]
 R=factors(xx,P.as_expr(),DD)
 print('projected factors',xx,len(R),flush=True)
 N=Counter()
 for H,E in R.items():
  F=H.as_expr()
  pp=s.Poly(P.as_expr(),w)
  kind,Q=reduce_word(P.as_expr(),pp.nth(2),F,xx)
  if Q is None:
   N[kind]+=1
   if kind=='two monomial turns forbidden':print('monomial obstruction',xx,F)
   continue
  Q0=uv_coeff(Q)
  degree=s.Poly(Q,w).degree()
  X=mod_prove(xx,Q0,uv_coeff(F),degree=degree)
  assert X is not None,(xx,F,len(E))
  N['formal nine on every branch' if kind=='ordinary quadratic' else 'linear residue cleared']+=1
  if kind=='one forbidden turn removed':print('linear residue',xx,F,X)
 print('stats',xx,sorted(N.items()),flush=True)
