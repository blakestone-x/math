"""Exact finite-signature orbit census checks (integer counts, no sampling)."""
from math import prod
from itertools import product,combinations
from collections import Counter
from sympy import symbols,factor
def I(q,n,k):
 if not 0<=k<=n:return 0
 a=prod(q**(2*n-j)-q**j for j in range(k));b=prod(q**k-q**j for j in range(k)); assert a%b==0
 return a//b
def SP(q,n):return q**(n*n)*prod(q**(2*j)-1 for j in range(1,n+1))
def GL(q,k):return prod(q**k-q**j for j in range(k))
def total(q,n):return prod(q**j+1 for j in range(1,n+1))
def cnt(q,n,l,g,e):
 aa,bb,cc=[x-y for x,y in zip(n,l)]
 ea,eb,ec=e
 assert [aa,bb,cc]==[g+ea+eb,g+ea+ec,g+eb+ec]
 num=prod(I(q,x,y)*I(q,x-y,g) for x,y in zip(n,l))*prod(SP(q,x-g) for x in [aa,bb,cc])*GL(q,g)**2*q**(2*g*sum(e)+g*(g+1)//2)
 den=prod(SP(q,x) for x in e);assert num%den==0
 return num//den
def states(q,n):
 for l in product(*(range(x+1) for x in n)):
  aa,bb,cc=[x-y for x,y in zip(n,l)]
  for g in range(min(aa,bb,cc)+1):
   e2=[aa+bb-cc-g,aa+cc-bb-g,bb+cc-aa-g]
   if min(e2)<0 or any(x%2 for x in e2):continue
   e=tuple(x//2 for x in e2)
   yield (l,g,e),cnt(q,n,l,g,e)
for q in [2,3,4,5]:
 for n in product(range(5),repeat=3):
  assert sum(x[1] for x in states(q,n))==total(q,sum(n)),(q,n)
print('500 exact all-signature sums q=2,3,4,5 and 125 party triples each passed.')
# Enumerate every Lagrangian once in row-reduced echelon form, prime fields.
def lags(q,n):
 for piv in combinations(range(2*n),n):
  free=[(i,j) for i,p in enumerate(piv) for j in range(p+1,2*n) if j not in piv]
  A=[[0]*(2*n) for _ in range(n)]
  for i,p in enumerate(piv):A[i][p]=1
  for vals in product(range(q),repeat=len(free)):
   for (i,j),x in zip(free,vals):A[i][j]=x
   if any(sum(A[i][2*k]*A[j][2*k+1]-A[i][2*k+1]*A[j][2*k] for k in range(n))%q for i in range(n) for j in range(i)):continue
   yield A
def modrank(A,q):
 rows=[list(a) for a in A if any(a)];pivs={}
 for row in rows:
  for j in range(len(row)):
   x=row[j]
   if x==0:continue
   if j in pivs:
    rr=pivs[j];row=[(u-x*v)%q for u,v in zip(row,rr)]
   else:
    inv=pow(x,-1,q);pivs[j]=[(u*inv)%q for u in row];break
 return len(pivs)
def signature(L,parts,q):
 n=sum(parts);coords=[];p=0
 for x in parts:coords.append(list(range(2*p,2*(p+x))));p+=x
 local=[0]*3;cop=[]
 for coef in product(range(q),repeat=n):
  w=[sum(c*r[j] for c,r in zip(coef,L))%q for j in range(2*n)]
  support=[any(w[j] for j in ix) for ix in coords]
  for i in range(3):
   if not any(support[j] for j in range(3) if j!=i):local[i]+=1
  if not all(support):cop.append(coef)
 l=[]
 for k in local:
  z=0
  while k>1:k//=q;z+=1
  l.append(z)
 g=n-modrank(cop,q)
 a,b,c=[x-y for x,y in zip(parts,l)]
 e=((a+b-c-g)//2,(a+c-b-g)//2,(b+c-a-g)//2)
 return tuple(l),g,e
numbers=[]
for q,nmax in [(2,4),(3,3),(5,2)]:
 for n in range(1,nmax+1):
  partitions=[(a,b,n-a-b) for a in range(n+1) for b in range(n-a+1)]
  hist={p:Counter() for p in partitions};ct=0
  for L in lags(q,n):
   ct+=1
   for p in partitions:hist[p][signature(L,p,q)]+=1
  assert ct==total(q,n),(q,n,ct)
  for p in partitions:assert hist[p]==dict(states(q,p)),(q,p,hist[p],dict(states(q,p)))
  numbers.append((q,n,ct,len(partitions)))
print('Exhaustive individual Lagrangian signature comparisons:',numbers)
print('all counts exact.')
# Verify the boundary exponent reduction symbolically.
a,b,s,k,g=symbols('a b s k g',integer=True)
n=[a,b,a+b+s];l=[0,0,s+k];d=[x-y for x,y in zip(n,l)];e=[(k-g)/2,a-(k+g)/2,b-(k+g)/2]
N=sum(n);Iex=lambda n,k:2*n*k-(3*k*k-k)/2;SPex=lambda d:2*d*d+d
power=sum(Iex(x,y)+Iex(x-y,g) for x,y in zip(n,l))+sum(SPex(x-g) for x in d)-sum(SPex(x) for x in e)+2*g*g+2*g*sum(e)+g*(g+1)/2-N*(N+1)/2
assert factor(power+k*(k+s)+g*(g-1)/2)==0
print('Symbolic exact boundary exponent identity passed.')
