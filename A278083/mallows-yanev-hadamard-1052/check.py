from math import gcd,isqrt,prod
from fractions import Fraction

def factors(n):
 d=2;F=[]
 while d*d<=n:
  e=0
  while n%d==0:n//=d;e+=1
  if e:F.append((d,e))
  d+=1
 if n>1:F.append((n,1))
 return F

def chi(p):return 1 if p%4==1 else -1

def b(m):
 if m%2==0:return 0
 return prod(p**(e-1)*(p-chi(p)) for p,e in factors(m))

def triples(m):
 out=set()
 for x in range(-m,m+1):
  t=m*m-x*x
  for y in range(-isqrt(t),isqrt(t)+1):
   z2=t-y*y;z=isqrt(z2)
   if z*z==z2:
    out.add((x,y,z));out.add((x,y,-z))
 return out

def inverse(m,t):
 x,y,z=t
 nums=[m+x+y+z,m+x-y-z,m-x+y-z,m-x-y+z]
 assert all(a%2==0 for a in nums)
 return tuple(a//2 for a in nums)

def quad_direct(m):
 S=2*m*m;R=isqrt(S);out=set()
 for a in range(-R,R+1):
  T=S-a*a
  for b0 in range(-isqrt(T),isqrt(T)+1):
   r=2*m-a-b0;s=T-b0*b0;disc=2*s-r*r
   if disc<0:continue
   h=isqrt(disc)
   if h*h!=disc or (r+h)%2:continue
   for c,d in [((r+h)//2,(r-h)//2),((r-h)//2,(r+h)//2)]:
    if gcd(a,b0,c,d)==1:out.add((a,b0,c,d))
 return out

expected=[1,4,4,8,12,12,12,16,16,20,32,24,20,36,28,32,48,32,36,48,40,44,48,48,56,64,52,48,80,60,60,96,48,68,96,72,72,80,96,80,108,84,64,112,88,96,128,80,96,144,100,104,128,108,108,144,112,96,144,128,132,160]
assert [b(2*n-1) for n in range(1,63)]==expected
print('All 62 displayed A278083 terms match product formula')
for m in range(1,124,2):
 T=triples(m);P={t for t in T if gcd(*t)==1};Q={inverse(m,t) for t in P}
 assert len(P)==6*b(m)==len(Q)
 for t in T:
  q=inverse(m,t)
  assert sum(q)==2*m and sum(a*a for a in q)==2*m*m
  assert gcd(*q)==gcd(*t)
  assert (q[0]+q[1]-m,q[0]+q[2]-m,q[0]+q[3]-m)==t
 assert Q==quad_direct(m)
 assert len(T)==6*sum(b(d) for d in range(1,m+1) if m%d==0)
print('Literal triples and independently enumerated primitive quadruples: odd m=1..123 PASS')
for u in range(1,151):
 for v in range(1,151):
  if gcd(u,v)==1:assert b(u*v)==b(u)*b(v)
print('Multiplicativity check: coprime u,v<=150 PASS')
for m in range(1,100,2):
 F=factors(m);phi=prod(p**(e-1)*(p-1) for p,e in F)
 L=6*prod(Fraction(p-chi(p),p-1) for p,e in F)
 assert phi*L/6==b(m)
 for k in range(1,5):
  # Divisor sum of primitive counts, independently as an Euler product.
  r=6*prod(1+(p-chi(p))*(p**(e*k)-1)//(p-1) for p,e in F)
  normalized=Fraction(r,m**k)
  exact=6*prod(Fraction(p-chi(p),p-1)+Fraction(chi(p)-1,(p-1)*p**(e*k)) for p,e in F)
  assert normalized==exact
print('Exact finite-k normalized formula and Yanev limit identity: odd m<=99,k=1..4 PASS')
print('ALL CHECKS PASS; classical three-square theorem remains an explicitly cited dependency')
