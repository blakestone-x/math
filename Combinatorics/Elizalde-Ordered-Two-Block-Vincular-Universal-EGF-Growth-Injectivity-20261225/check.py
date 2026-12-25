from fractions import Fraction as F
from math import factorial
from itertools import permutations
N=8
def add(a,b):
 c=a.copy()
 for k,v in b.items(): c[k]=c.get(k,F(0))+v
 return {k:v for k,v in c.items() if v}
def mul(a,b):
 c={}
 for (n,t),v in a.items():
  for (m,u),w in b.items():
   if n+m<=N: c[n+m,t+u]=c.get((n+m,t+u),F(0))+v*w
 return {k:v for k,v in c.items() if v}
def scale(a,v): return {k:v*w for k,w in a.items()}
def contains_cons(p,tau):
 m=len(tau)
 return any(tuple(sorted(range(m),key=lambda j:p[i+j]))==tau for i in range(len(p)-m+1))
def contains_vinc(p,tau):
 m=len(tau)
 for i in range(len(p)-1):
  if p[i]>p[i+1]:
   for j in range(i+2,len(p)-m+1):
    if min(p[j:j+m])>p[i] and tuple(sorted(range(m),key=lambda u:p[j+u]))==tau: return True
 return False
from math import comb
for tau in [(0,1),(0,1,2),(0,2,1),(2,1,0),(2,0,3,1),(0,)]:
 c=[]; v=[]
 for n in range(N+1):
  cs=vs=0
  for p in permutations(range(n)):
   cs+=not contains_cons(p,tau)
   vs+=not contains_vinc(p,tau)
  c.append(cs);v.append(vs)
 # exp(zt)-1 and E_tau(z(1-t))-1
 A={(n,n):F(1,factorial(n)) for n in range(1,N+1)}
 B={(n,j):F(c[n]*comb(n,j)*(-1)**j,factorial(n)) for n in range(1,N+1) for j in range(n+1)}
 AB=mul(A,B); inv={(0,0):F(1)}; term=inv
 for n in range(1,N//2+1): term=mul(term,AB);inv=add(inv,term)
 integrand=mul({(n+1,n):F(1,factorial(n)) for n in range(N)},inv)
 I={}
 for (n,j),x in integrand.items(): I[n,0]=I.get((n,0),F(0))+x/F(j+1)
 E={(0,0):F(1)};term=E
 for n in range(1,N+1): term=scale(mul(term,I),F(1,n));E=add(E,term)
 pred=[E.get((n,0),F(0))*factorial(n) for n in range(N+1)]
 assert pred==v,(tau,pred,v)
 print(tau,v)
