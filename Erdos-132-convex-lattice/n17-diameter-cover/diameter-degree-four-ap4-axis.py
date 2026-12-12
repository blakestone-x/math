from collections import Counter
from itertools import combinations,permutations
from functools import lru_cache
from sympy import ZZ,Poly,Rational,Symbol
from sympy.polys.rings import ring
R,r,h,t=ring('r,h,t',ZZ);B=1+t*t;D=B**6
c,s=1-t*t,2*t
c1,s1=c*B**5,s*B**5
c3,s3=(4*c**3-3*c*B*B)*B**3,(3*s*B*B-4*s**3)*B**3
F=[D*(5+4*h*h)-8*h*a+4*b for a,b in [(c3,-s3),(c1,-s1),(c1,s1),(c3,s3)]]
L=[16*s*s*B**4,16*(2*s*c)**2*B**2,16*(3*s*B*B-4*s**3)**2,4*D]
T=[4*D*r*r,4*D*(1+r*r)-8*r*c1,4*D*(1+r*r)-8*r*c3,4*D*(r-h)**2+D]
P={(i,j):f-a for i,f in enumerate(F) for j,a in enumerate(L)}
Q={(i,j):f-a for i,f in enumerate(F) for j,a in enumerate(T)}
def sf(F):
 if not F:return F
 F=F.primitive()[1]
 for g in (t,B):
  while True:
   q,a=F.div(g)
   if a:break
   F=q
 return F
def coeff(F,i,j):
 return R.from_dict({(*m[:i],0,*m[i+1:]):c for m,c in F.items() if m[i]==j})
def sub(F,G,i):
 if not F:return F
 d=F.degree(i);V=coeff(G,i,1);K=-coeff(G,i,0)
 assert V and G.degree(i)==1
 return sf(sum((coeff(F,i,j)*K**j*V**(d-j) for j in range(d+1)),R.zero))
def common(A):
 G=R.zero
 for p in A:
  if not p:continue
  if all(d==0 for d in p.degrees()):return R.one
  G=G.gcd(sf(p))
  if all(d==0 for d in G.degrees()):break
 return sf(G)
def uni(p):
 assert p.degree(r)<=0 and p.degree(h)<=0
 B0,u=ring('u',ZZ)
 return B0.from_dict({(j,):c for (a,b,j),c in p.items()})
def back(p):
 return R.from_dict({(0,0,j):c for (j,),c in p.items()})
@lru_cache(maxsize=None)
def arc(cs):
 return bool(Poly.from_list(cs[::-1],Symbol('x'),domain=ZZ).count_roots(0,Rational(9,100)))
def assignments():
 for k in (1,2,3):
  for I in combinations(range(4),k):
   J=tuple(i for i in range(4) if i not in I)
   for o in combinations(range(4),k):
    if 3 in o and I[-1]!=3:continue
    for n in permutations(range(4),4-k):
     if 1 in n and 2 in n and n.index(1)>n.index(2):continue
     yield k,tuple(zip(I,o)),tuple(zip(J,n))
def isolate(o,n):
 old=[P[x] for x in o];new=[Q[x] for x in n]
 if len(o)>=2:
  G=sf(old[1]-old[0])
  if G.degree(h)==0:
   assert G
   return G
  f=sub(old[0],G,1);assert f
  A=[f]+[sub(x,G,1) for x in old[2:]]
  if len(new)>=2:
   NN=[sub(x,G,1).drop(h) for x in new]
   A.append(back(NN[0].resultant(NN[1])))
  return common(A)
 N=[Q[x] for x in n if x[1]!=3];assert len(N)>=2
 G=sf(N[1]-N[0]);A=sf(old[0]);E=[sub(x,G,0) for x in new]
 return common([back(A.drop(r).resultant(x.drop(r))) for x in E if x])
def main():
 cnt=Counter();rows=[]
 for k,o,n in assignments():
  cnt[k,'raw']+=1
  C=isolate(o,n)
  if not C:
   cnt[k,'identity']+=1;rows.append((k,o,n,'identity'));continue
  for f,m in uni(C).factor_list()[1]:
   cs=tuple(f.get((i,),0) for i in range(f.degree()+1))
   if arc(cs):
    cnt[k,'factor']+=1;rows.append((k,o,n,cs))
 print('counts',sorted(cnt.items()),flush=True)
 print('unique factors',len({x[3] for x in rows}),flush=True)
 print('phase polynomials',sorted({a[3] for a in rows}),flush=True)
 return rows

from sympy import QQ,Dummy
from sympy.polys.groebnertools import groebner
@lru_cache(maxsize=None)
def Kf(cs):
 u=Dummy('formal_t')
 p=Poly.from_list(cs[::-1],u,domain=QQ).monic()
 K=QQ.algebraic_field((p,u))
 assert K.mod.to_list()==p.rep.to_list()
 return K
def stage2(rows):
 H=Counter();out=[]
 for k,o,n,cs in rows:
  assert cs!='identity'
  K=Kf(cs);Rw,v,w=ring('axis_r,edge_h',K)
  def ev(F):
   ar={}
   for (i,j,l),c in F.items():
    ar[i,j]=ar.get((i,j),K.zero)+K(c)*K.unit**l
   return Rw.from_dict({a:b for a,b in ar.items() if b})
  es=[ev(P[x]) for x in o]+[ev(Q[x]) for x in n]
  G=groebner(es,Rw)
  if Rw.one in G:H[k,'incidences']+=1;continue
  rad0=ev(D*(4*h*h+1))
  labels=[ev(x) for x in L+T]
  Rr=Rw.one
  for label in labels:
   Rr=(Rr*(rad0-label)).div(G)[1]
  G=groebner(G+[Rr],Rw)
  if Rw.one in G:H[k,'radial']+=1;continue
  if not (4*w*w-3).div(G)[1]:
   H[k,'edge radius one']+=1;continue
  if (0,0) in o and not (v-2*w).div(G)[1]:
   H[k,'axial radius exceeds one']+=1;continue
  H[k,'remain']+=1;out.append((k,o,n,cs,G))
 print('stage2',sorted(H.items()),flush=True)
 for k,o,n,cs,G in out:print('remain',k,o,n,cs,G,flush=True)
 return out
if __name__=='__main__':
 assert Rational(351,400)**2>Rational(3,4)
 assert Rational(22,7)/18<Rational(7,40)
 assert (Rational(11,126)/(1-Rational(11,126)**2/2)) < Rational(9,100)
 assert not stage2(main())
