from itertools import product,combinations
from math import factorial
def solve(q):
 binary=q in (2,4,8)
 f={4:2,8:3}.get(q,1)
 def mul(x,y):
  if not binary:return x*y%q
  v=0
  while y:
   if y&1:v^=x
   x<<=1
   if x&q:x^={2:3,4:7,8:11}[q]
   y>>=1
  return v
 Q=range(q);tab=[[mul(x,y) for y in Q] for x in Q]
 P=lambda x,y:tab[x][y]
 def add(*v):
  if not binary:return sum(v)%q
  t=0
  for x in v:t^=x
  return t
 neg=lambda x:x if binary else -x%q
 pts=[(1,x,y) for x,y in product(Q,repeat=2)]+[(0,1,x) for x in Q]+[(0,0,1)]
 N=len(pts)
 inc=lambda x,y:not add(P(x[0],y[0]),neg(P(x[1],y[1])),P(x[2],y[2]))
 M=[sum(int(inc(x,y))<<i for i,y in enumerate(pts)) for x in pts]
 assert all(r.bit_count()==q+1 for r in M) and all((r&s).bit_count()==1 for r,s in combinations(M,2))
 a,b,c,u,v=[pts.index(x) for x in ((1,0,0),(0,1,0),(0,0,1),(1,1,0),(0,1,1))]
 w0=pts.index((1,1,1));x0=pts.index((1,0,neg(1)))
 W=[]
 for h,D in enumerate([(),(u,),(u,c),(a,b,c),(a,b,c,u),(a,b,c,u,v),(a,b,c,u,v,w0),(a,b,c,u,v,w0,x0)]):
  keep=(1<<N)-1-sum(1<<i for i in D)
  w=sum((m&keep).bit_count() for i,m in enumerate(M) if keep>>i&1)
  assert w==(N-2*h)*(q+1)+(0,1,3,6,9,12,16,20+binary)[h];W.append(w)
 # Projective nonsingular symmetric matrices and hermitian forms, counting all matrices then dividing by nonzero scalars in fixed field.
 aut=f*q**3*(q**3-1)*(q**2-1); forms=[]
 for unit in range(1+(q==4)):
  bar=lambda x:P(x,x) if unit else x
  fixed=[x for x in Q if x==bar(x)]
  count=0
  for a,d,k in product(fixed,repeat=3):
   for b,c,g in product(Q,repeat=3):
    e,h,j=bar(b),bar(c),bar(g)
    det=add(P(a,P(d,k)),P(b,P(g,h)),P(c,P(e,j)),neg(P(c,P(d,h))),neg(P(b,P(e,k))),neg(P(a,P(g,j))))
    count+=det!=0
  assert count%(len(fixed)-1)==0
  forms.append(count//(len(fixed)-1))
 assert forms[0]==q*q*(q**3-1)
 result=factorial(N)*sum(forms)//aut;assert result*aut==factorial(N)*sum(forms)
 denoms=[aut//z for z in forms];assert all(z*d==aut for z,d in zip(forms,denoms))
 print('q',q,'N',N,'weights',W,'polarities',forms,'denominators',denoms,'a(N)',result)
for q in (2,3,4,5,7,8):solve(q)
