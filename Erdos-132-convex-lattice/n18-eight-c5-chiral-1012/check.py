# Exact finite-algebra proof over Q(sqrt(5))[u]; requires SymPy.
from pathlib import Path
from itertools import combinations
import json
rows=json.loads((Path(__file__).resolve().parent/'hull-words.json').read_text())
assert len(rows)==8
edges=list(combinations(range(10),2))
expected={tuple(sorted((2*k,(2*k+j)%10)))for k in range(5)for j in [4,5]}
for row in rows:
 w=row['word'];assert len(w)==45 and set(w)==set(range(1,9))
 d=dict(zip(edges,w));get=lambda a,b:d[tuple(sorted((a,b)))]
 assert {e for e in edges if d[e]==8}==expected
 assert all(get(a,b)==get((a+2)%10,(b+2)%10)for a,b in edges)
print('PASS eight full-rank C5 words: +2 metric symmetry and diameter graph.')
from itertools import product
from collections import Counter
import sympy as S
u=S.symbols('u');q=S.sqrt(5);K=S.QQ.algebraic_field(q)
P=lambda f:S.Poly(f,u,domain=K)
E=P(1+(5+q)*u*u/8);ss=(5+q)/8;c0=(3+q)/2;x0=-(1+q)/4;z0=q/4
X=x0*E-2*P(ss*(x0-1)*u*u+z0*u)
Z=z0*E-2*P(ss*(x0-1)*u+z0)
R=2*X+c0*E
assert not ss*(X*X-2*X*E-c0*E*E)+Z*Z
c=(q-1)/4;C=[S.Integer(1),c];T=[S.Integer(0),S.Integer(1)]
for j in range(2,5):C.append(S.simplify(2*c*C[-1]-C[-2]));T.append(S.simplify(2*c*T[-1]-T[-2]))
small=(5-q)/2;big=(5+q)/2
old=[small*E,big*E,small*R,big*R]+[big*E+2*(1-C[j])*X-2*T[j]*Z for j in range(1,5)]
assert len({str(p.as_expr())for p in old})==8
hull=[];allowed=[(P(0),P(0))]
for j in range(5):
 hull.append((C[j]*E,ss*T[j]*E,E));hull.append((C[j]*X-T[j]*Z,ss*T[j]*X+C[j]*Z,R))
 allowed.extend([(C[j]*E,ss*T[j]*E),(C[j]*X-T[j]*Z,ss*T[j]*X+C[j]*Z),(C[j]*X+T[j]*Z,ss*T[j]*X-C[j]*Z)])
# hull interleaving here pairs core j with rotated W j; order is irrelevant.
forbidden=[E,*old]+[old[i]-old[j]for i in range(8)for j in range(i)]
def strip(p,polys):
 if not p:return p
 for f in polys:
  assert f
  while p.degree()>0:
   g=p.gcd(f)
   if g.degree()==0:break
   p=p.exquo(g)
 return p
A=2*(1-C[1]);B=-2*T[1];CC=2*(1-C[2]);F=-2*T[2];inv=S.simplify(1/(A*F-B*CC))
from sympy.polys.rings import ring
RR,uu=ring('u',K)
def cv(p):return RR.from_dict(p.rep.to_dict())
E=cv(E);X=cv(X);Z=cv(Z);R=cv(R)
old=list(map(cv,old));forbidden=list(map(cv,forbidden))
hull=[tuple(map(cv,row))for row in hull];allowed=[tuple(map(cv,row))for row in allowed]
ss=K.from_sympy(ss);A=K.from_sympy(A);B=K.from_sympy(B);CC=K.from_sympy(CC);F=K.from_sympy(F);inv=K.from_sympy(inv)
# Check coordinate norms and all45 symbolic hull distances before saturation.
assert all(hx*hx+hy*hy/ss==hn*E for hx,hy,hn in hull)
pair_lengths=set()
for i,j in combinations(range(10),2):
 a,b=hull[i],hull[j]
 distance=(a[0]-b[0])**2+(a[1]-b[1])**2/ss
 assert distance in [L*E for L in old]
 pair_lengths.add(str(distance))
assert len(pair_lengths)==8
assert len(allowed)==16
print('PASS rational conic identity, ten coordinate norms,45 pair lengths,16 covering sites.')
stats=Counter();left=[]
for count,(ia,ib,ic) in enumerate(product(range(8),repeat=3),1):
 a,b,cc=old[ia],old[ib],old[ic]
 U=inv*(F*(b-a)-B*(cc-a));V=inv*(A*(cc-a)-CC*(b-a))
 if any(U==v and V==w for v,w in allowed):stats['allowed identity']+=1;continue
 H=ss*(U-E)**2+V*V-ss*a*E
 rad=a-E+2*U;J=strip(H,forbidden)
 if J and J.degree()==0:stats['initial forbidden/constant']+=1;continue
 for j in [6,8,1,3,5,7,9]:
  hx,hy,hn=hull[j]
  value=(rad+hn)*E-2*(U*hx+V*hy/ss)
  f=RR.one
  for length in old:
   f=f*(value-length*E)
   if J:f=f%J
  J=strip(J.gcd(f)if J else f,forbidden)
  if J and J.degree()==0:break
 if J and J.degree()>0:
  for v,w in allowed:
   factor=(U-v).gcd(V-w)
   if factor:J=strip(J,[factor])
 if J and J.degree()==0:stats['covered']+=1
 else:left.append(((ia,ib,ic),str(J.as_expr()),str(U.as_expr()),str(V.as_expr())))
 if count%32==0:print(count,dict(stats),'left',len(left),flush=True)
print('FINAL',dict(stats),'left',len(left),flush=True)
for row in left:print(row,flush=True)

assert not left
assert stats=={'allowed identity':20,'initial forbidden/constant':102,'covered':390}
assert sum(stats.values())==512
print('PASS all512 assignments covered exactly; any extension has at most16 sites, never18.')
