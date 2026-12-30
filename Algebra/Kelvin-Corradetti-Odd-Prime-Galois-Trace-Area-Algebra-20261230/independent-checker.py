from itertools import product
from fractions import Fraction
def det(u,v):return u[0]*v[1]-u[1]*v[0]
def area(u,v,w,p):return (det(u,v)+det(v,w)+det(w,u))%p
ntrace=nroots=nline=0
for p in (3,5,7):
 P=list(product(range(p),repeat=2));m=(p-1)//2;N=p*p
 c=[m]+[a-(p+1)//2 for a in range(1,p)]
 # independently execute the three phase operators in order, check the sole fixed index.
 for u,v,w in product(P,repeat=3):
  k=(u[0]-v[0]+w[0])%p
  exponent=0;i=k
  for a,b in (w,v,u):
   exponent-=b*(i-a);i=(2*a-i)%p
  assert i==k and exponent%p==area(u,v,w,p)
  ntrace+=1
 for u,v in product(P,repeat=2):
  if u==v:continue
  raw=[2*m-c[area(u,v,w,p)]-c[area(v,u,w,p)] for w in P]
  C=Fraction(sum(raw),N)
  for w,r in zip(P,raw):
   assert (r-C)/p == Fraction(1,p)-(area(u,v,w,p)==0)
   nroots+=1
 # All p(p+1) affine lines, line-square compute with scaled e by p
 lines=[{(x,(s*x+b)%p)for x in range(p)}for s in range(p)for b in range(p)]+[{(b,y)for y in range(p)}for b in range(p)]
 for L in lines:
  E={u:p*int(u in L)-1 for u in P}
  raw=[sum(c[area(u,v,w,p)]*E[u]*E[v] for u,v in product(P,repeat=2))for w in P]
  C=Fraction(sum(raw),N)
  for w,R in zip(P,raw):
   assert (R-C)==p*p*m*(p-2)*E[w]
   nline+=1
 print(p,"passed",flush=True)
print(ntrace,nroots,nline)
