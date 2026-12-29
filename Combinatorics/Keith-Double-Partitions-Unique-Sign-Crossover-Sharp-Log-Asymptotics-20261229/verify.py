from fractions import Fraction as F
from math import isqrt,factorial
from functools import lru_cache
S=10**12; B=4096; J=16
# rigorously enclosing log via Taylor atanh expansion for x in [1,2].
@lru_cache(None)
def table(m):
 z=F(m-B,m+B)
 v=sum(2*z**(2*j+1)/F(2*j+1) for j in range(J))
 tail=2*z**(2*J+1)/(F(2*J+1)*(1-z*z))
 return (v*S).__floor__(),((v+tail)*S).__ceil__()
def li(n):
 assert n>=1
 e=n.bit_length()-1
 m=n>>(e-12) if e>=12 else n<<(12-e)
 assert B<=m<2*B
 a,b=table(m); c,d=table(m+1); u,v=table(2*B)
 return e*u+a,e*v+d
def partition(N):
 p=[0]*(N+1);p[0]=1
 for n in range(1,N+1):
  j=1
  while j*(3*j-1)//2<=n:
   a=j*(3*j-1)//2;b=j*(3*j+1)//2;s=(-1)**(j+1)
   p[n]+=s*p[n-a]+(s*p[n-b] if b<=n else 0);j+=1
 return p
def DU(p,b,Q,q):
 assert 0<q<Q
 d=Q-q; K=(36*Q*Q+d*d-1)//(d*d)
 assert K<len(p)
 # r=2Q/(2Q+d), tail r^(K+1)/(1-r)≤1
 R,T=2*Q,2*Q+d
 assert R**(K+1)<=d*T**K
 V=b*(li(Q)[1]-li(q)[0])+S
 a=c=1
 for k in range(1,K+1):
  a*=q;c*=Q
  V+=li(c+p[k]*a)[1]-li(c)[0]
 return V
def OL(p,a,Q,q):
 assert 0<q<Q
 # only use odd k≤1000; for any unused mass add ones.
 L=0; z=0; u=v=1
 for k in range(1,1001):
  u*=q;v*=Q
  if k<3 or k%2==0:continue
  m=p[k]*u//(v-u)
  if m==0:continue
  z+=k*m
  if z>a:return -1,z
  # choose m multiset from p(k) types >= p(k)^m/m!
  L+=m*li(p[k])[0]-li(factorial(m))[1]
 return L,z

def verify_small(p,N=6000):
 D=[0]*(N+1);D[0]=1
 for k in range(1,N+1):
  for n in range(N,k-1,-1):D[n]+=p[k]*D[n-k]
 a=[0]*(N+1)
 for k in range(1,N+1,2):
  for n in range(k,N+1,k):a[n]+=k*p[k]
 O=[0]*(N+1);O[0]=1
 for n in range(1,N+1):
  z=sum(a[j]*O[n-j] for j in range(1,n+1))
  assert z%n==0
  O[n]=z//n
 assert D[:2]==O[:2]
 assert all(D[n]>O[n] for n in range(2,1126))
 assert all(D[n]<O[n] for n in range(1126,N+1))
 print("EXACT 0,1 equality; 2..1125 D>O; 1126..6000 D<O")

if __name__=="__main__":
 import json
 from pathlib import Path
 p=partition(20000)
 verify_small(p)
 rows=json.loads(Path(__file__).with_name("intervals.json").read_text())
 assert len(rows)==48
 a_expected=6000; Q=100000; minmargin=None
 for a,b,qd,qo,z,l,u in rows:
  assert a==a_expected and a<=b<=2_000_000
  assert OL(p,a,Q,qo)==(l,z) and z<=a
  assert DU(p,b,Q,qd)==u
  assert l>u
  minmargin=l-u if minmargin is None else min(minmargin,l-u)
  a_expected=b+1
 assert a_expected==2_000_001
 print("EXACT 48 interval certificates cover 6000..2000000")
 print("Minimum positive scaled logarithmic margin:",minmargin,"/",S)
