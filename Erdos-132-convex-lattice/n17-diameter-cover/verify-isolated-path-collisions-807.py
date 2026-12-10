from collections import defaultdict
from itertools import product,combinations
import sympy as sp
z,w=sp.symbols("z w")
P=lambda t: sp.Poly(t,z,w,domain=sp.ZZ)
# Encode Laurent polynomials after multiplying palette by H=z^2 w^2.
H=P(z**2*w**2)
def lenp(s):
 d={}
 for (i,j,u),(k,l,v) in product(s,repeat=2):
  key=(2+i-k,2+j-l);d[key]=d.get(key,0)+u*v
 return sp.Poly.from_dict(d,(z,w),domain=sp.ZZ)
a=[(0,0,1),(1,0,-1),(1,1,1),(2,1,-1),(2,2,1)]
b=[(0,0,1),(0,1,-1),(1,1,1),(1,2,-1)] 
V=[lenp(s) for s in [[a[0]],a[:2],b[:2],a[:3],a[:4],b[:4],a[:5]]]
W=P(w); Z=P(z); one=P(1)
def key(f): return tuple(sorted(f.monic().terms()))
fac=lambda f:{key(g) for g,j in sp.factor_list(f)[1]}
bad=fac(Z*W*(Z**2-one)*(W**2-one))
for a,b in combinations(V,2): bad|=fac(a-b)

from collections import Counter
q=1009; assert sp.isprime(q)
convert=lambda k:sp.Poly.from_dict(dict(k),(z,w),domain=sp.QQ).clear_denoms(convert=True)[1]
def coeffint(f):
 return [(int(co),i,j) for (i,j),co in f.terms()]
def evaluate(F,a,b):
 return sum(c*pow(a,i,q)*pow(b,j,q) for c,i,j in F)%q
def reps(g):
 I=[]
 for i in range(7):
  if not any((V[i]-V[j]).rem(g).is_zero for j in I):I.append(i)
 return I
def sample(g,I):
 G=coeffint(g)
 for z0 in range(2,q-1):
  f=[0]*(1+g.degree(w))
  for c,i,j in G:f[j]+=c*pow(z0,i,q)
  f=[a%q for a in f]
  for w0 in range(2,q-1):
   if sum(c*pow(w0,j,q) for j,c in enumerate(f))%q:continue
   vs=[evaluate(coeffint(V[i]),z0,w0) for i in I]
   if 0 not in vs and len(set(vs))==len(I):return z0,w0,vs
 raise ValueError(g)
def trial(g,I):
 # Fitting the real shape into the complex torus has an exact integral model.
 z0,w0,vs=sample(g,I);h=z0*z0*w0*w0%q;jj=z0*(w0*w0-1)%q;pp=w0*(z0*z0-1)%q;qq=(jj-z0*z0*w0*w0+1)%q
 r1=evaluate(coeffint(V[1]),z0,w0)
 # Reconstruct possible finite roots of linear/quadratic over algebraic closure.
 def roots(f): # return finite set, or None for all
  a,b,c=f; a%=q;b%=q;c%=q
  if not c:
   if not b:return set() if a else None
   return {(-a*pow(b,-1,q))%q}
  disc=(b*b-4*a*c)%q
  if disc in sqrt:
   return {(-b+sgn*sqrt[disc])*pow(2*c,-1,q)%q for sgn in [1,-1]}
  return {(b*pow(c,-1,q)%q,a*pow(c,-1,q)%q)}
 def inter(A,B):
  if A is None:return B
  if B is None:return A
  return A&B
 gen=set();at=defaultdict(set);inf=set()
 for i,j,k in product(range(7),repeat=3):
  E=[]
  for ell in [0,1,-1]:
   W=vs+[ell];a,b,c=[W[t] for t in [i,j,k]];u=h+b-a;v=h+b-c
   E.append((-(w0*w0-1)**2*b*h-w0*w0*(u*u+v*v)+w0*(w0*w0+1)*u*v)%q)
  ef=(E[0],((E[1]-E[2])*pow(2,-1,q))%q,((E[1]+E[2]-2*E[0])*pow(2,-1,q))%q)
  er=roots(ef);dege=0 if 6 not in (i,j,k) else 1 if (i,j,k)==(6,6,6) else 2
  for l in range(7):
   G=[]
   for ell in [0,1]:
    W=vs+[ell];a,b,c,d=[W[t] for t in [i,j,k,l]];u=h+b-a;v=h+b-c
    G.append((jj*(b+r1-d)-pp*u-qq*v)%q)
   gf=(G[0],(G[1]-G[0])%q,0);gr=roots(gf)
   degg=int(6 in (i,j,k,l) and (i,j,k,l)!=(6,6,6,6))
   if ef[dege]%q==0 and gf[degg]%q==0:inf.add((i,j,k,l))
   res=inter(er,gr)
   if res is None:gen.add((i,j,k,l))
   else:
    for r in res:at[r].add((i,j,k,l))
 N=lambda S:min(len({v[:3] for v in S}),len({v[1:] for v in S}))
 M=lambda pool:max([N(gen|v) for r,v in at.items() if r in pool]+[N(gen)])
 outside=max([N(gen|v) for r,v in at.items() if r not in vs]+[N(gen)])
 ceiling=max(outside,M(vs),N(inf))
 print((z0,w0), 'caps', N(gen),outside,M(vs),N(inf),'max',ceiling)
 assert ceiling<13
 return ceiling
sqrt={a*a%q:a for a in range(q)}
caps=[];exception=[]
for keyg in sorted(bad,key=lambda k:(len(k),k)):
 g=convert(keyg);I=reps(g)
 if len(I)==6:caps.append(trial(g,I))
 elif len(I)<=5:exception.append(g)
print('one-collision strata',len(caps),'maximum cap',max(caps))
assert len(caps)==17 and max(caps)==12
print('factors with <=5 generic labels:',[str(g.as_expr()) for g in exception])
