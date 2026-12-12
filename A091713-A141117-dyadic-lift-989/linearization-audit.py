"""Independent finite audit of the all-d linearization, using literal series composition."""
from random import Random
N=16
def mult(a,b,m):
 return [sum(a[i]*b[j-i] for i in range(j+1))%m for j in range(N+1)]
def comp(a,b,m):
 z=[0]*(N+1)
 for v in reversed(a):
  z=mult(z,b,m); z[0]=(z[0]+v)%m
 return z
X=[0,1]+[0]*(N-1)
def iterate(f,d,m):
 h=X
 for _ in range(d):h=comp(f,h,m)
 return h
q=[0]+[1]*N
derivative=[(i+1)%2 for i in range(N)]+[0]
rng=Random(168806); count=0
for r in range(1,5):
 t=1<<r; m=t*2
 for d in range(1,18,2):
  for _ in range(2):
   f=[0]+[v+2*rng.randrange(t) for v in q[1:]]
   H=[0]+[rng.randrange(2) for _ in range(N)]
   g=[(u+t*v)%m for u,v in zip(f,H)]
   direct=[(u-v)%m for u,v in zip(iterate(g,d,m),iterate(f,d,m))]
   k=d//2
   C=mult(derivative,comp(H,q,2),2)
   expected=[t*((a*(k+1)+b*k)%2) for a,b in zip(H,C)]
   assert direct==expected,(r,d)
   count+=1
print("PASS",count,"literal perturbations across odd d=1,...,17 and four dyadic levels")

def orbit(j,p):
 return [0]+[pow(j,n-1,p) for n in range(1,N+1)]
def qder(j,p):
 return [((n+1)*pow(j,n,p))%p for n in range(N+1)]
count=0
for p in (3,5,7):
 q=orbit(1,p)
 for r in (1,2):
  t=p**r; m=p*t
  for d in (1,1+p,1+2*p):
   f=[0]+[v+p*rng.randrange(t) for v in q[1:]]
   H=[0]+[rng.randrange(p) for _ in range(N)]
   g=[(u+t*v)%m for u,v in zip(f,H)]
   direct=[(u-v)%m for u,v in zip(iterate(g,d,m),iterate(f,d,m))]
   W=[0]*(N+1)
   for j in range(d):
    coef=comp(qder(d-1-j,p),orbit(j+1,p),p)
    term=mult(coef,comp(H,orbit(j,p),p),p)
    W=[(u+v)%p for u,v in zip(W,term)]
   assert direct==[t*u for u in W],(p,r,d)
   count+=1
print("PASS",count,"literal perturbations at primes 3, 5, 7")
