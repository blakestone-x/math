import itertools as it, math, random
from functools import lru_cache
import sympy as sp
R=random.Random(20261231)
@lru_cache(None)
def comps(m,H):
 if m==1:return ((H,),)
 return tuple((i,)+x for i in range(H+1) for x in comps(m-1,H-i))
def inc(a,i):return a[:i]+(a[i]+1,)+a[i+1:]
def dec(a,i):return a[:i]+(a[i]-1,)+a[i+1:]
def coeff(theta,delta,N):
 if min(N,default=0)<0:return 0
 m=len(theta);d=len(N); zero=(0,)*d
 poly={zero:1}
 for i in range(m):
  terms={}
  for a in it.product(*(range(z+1) for z in N)):
   q=sum(a)
   terms[a]=math.factorial(q+delta[i])//(math.factorial(delta[i])*math.prod(math.factorial(v) for v in a))*math.prod(theta[i][j]**a[j] for j in range(d))
  out={}
  for a,x in poly.items():
   for b,y in terms.items():
    c=tuple(x+y for x,y in zip(a,b))
    if all(c[j]<=N[j] for j in range(d)):out[c]=out.get(c,0)+x*y
  poly=out
 return poly.get(N,0)
def system(theta,H,r):
 m=len(theta); hi=comps(m,H);lo=comps(m,H-1)
 ix={(g,j):i for i,(g,j) in enumerate(it.product(hi,range(r)))}
 rows=[]
 for a in lo:
  for i in range(m):
   row=[0]*len(ix);g=inc(a,i);row[ix[g,0]]=1
   for j in range(r-1):row[ix[g,j+1]]=-theta[i][j]
   rows.append(row)
  for j in range(r-1):
   row=[0]*len(ix)
   for i in range(m):row[ix[inc(a,i),j+1]]=(1+a[i])*theta[i][j]
   rows.append(row)
 return sp.Matrix(rows),hi,lo,ix
def high(theta,N,H):
 keep=[j for j,x in enumerate(N) if x];theta=tuple(tuple(row[j] for j in keep) for row in theta);N=tuple(N[j] for j in keep)
 m=len(theta);d=len(N);hi=comps(m,H)
 current={g:1 for g in hi};shifts=[];pop=[]
 for r in range(1,d+1):
  A,hi,lo,ix=system(theta,H,r)
  # Full-column rank verified directly in diagnostic, not used as theoretical premise.
  if A.rank()!=A.cols:raise ValueError('singular parameter')
  # Pick independent rows once, then exact inverse as reusable diagnostic.
  rows=list(A.T.rref()[1]);inv=A[rows,:].inv()
  pop.append(0)
  for q in range(1,N[r-1]+1):
   old=current;pop[-1]=q
   rhs=[]
   for a in lo:
    low=sp.Rational(sum((1+a[i])*theta[i][r-1]*old[inc(a,i)] for i in range(m)),q)
    for i in range(m):rhs.append(low+theta[i][r-1]*old[inc(a,i)])
    for j in range(r-1):rhs.append(pop[j]*low)
   ans=inv*sp.Matrix([rhs[i] for i in rows]);assert A*ans==sp.Matrix(rhs)
   current={g:ans[ix[g,0]] for g in hi}
   shifts=[{g:ans[ix[g,j+1]] for g in hi} for j in range(r-1)]
   assert all(x.q==1 for x in ans)
   # Verify all state entries independently for small data.
   T=tuple(tuple(row[:r]) for row in theta);P=tuple(pop)
   for g in hi:
    assert current[g]==coeff(T,g,P)
    for j in range(r-1):assert shifts[j][g]==coeff(T,g,dec(P,j))
  # In the next stage, old is the directly previous unshifted state. The
  # recurrence equations only need old current and the present dimension's
  # right sides; storing the extra shifts is harmless and matches the proof.
  shifts.append(old)
 return current
def recover(theta,N,H):
 m=len(theta);d=len(N);g=(H,)+(0,)*(m-1);s=0
 for v in it.product(*(range(min(x,H)+1) for x in N)):
  q=sum(v)
  if q>H:continue
  c=(-1)**q*math.factorial(H)//(math.factorial(H-q)*math.prod(math.factorial(x) for x in v))
  c*=math.prod(theta[0][j]**v[j] for j in range(d))
  if c:s+=c*high(theta,tuple(a-b for a,b in zip(N,v)),H)[g]
 return s
count=0
for _ in range(14):
 m=R.randint(1,3);d=R.randint(1,3);N=tuple(R.randint(0,2) for j in range(d))
 base=tuple(tuple(R.randrange(2) for j in range(d)) for i in range(m))
 # Vandermonde demand matrix with positive distinct rows; use direct rank
 # checks over all prefixes/subsets to choose H in these small diagnostics.
 theta=tuple(tuple(base[i][j]+7*(i+1)**(j+1) for j in range(d)) for i in range(m))
 for H in range(1,7):
  good=True
  for p in range(1,d+1):
   for ids in it.combinations(range(d),p):
    T=tuple(tuple(row[j] for j in ids) for row in theta)
    A,*_=system(T,H,p)
    if A.rank()!=A.cols:good=False;break
   if not good:break
  if good:break
 assert good
 got=recover(theta,N,H)
 assert got==coeff(theta,(0,)*m,N),(theta,N,H,got)
 count+=1
print("PASS",count,"enlarged recurrence instances and shifted extraction")

# Test the exact interpolation step and zero coefficient recovery.
for _ in range(8):
 m=R.randint(1,3);d=R.randint(1,2);N=tuple(R.randint(0,2) for j in range(d));n=sum(N)
 base=tuple(tuple(R.randrange(2) for j in range(d)) for i in range(m))
 points=[];values=[]
 for t in range(2,20):
  theta=tuple(tuple(base[i][j]+t*(i+1)**(j+1) for j in range(d)) for i in range(m))
  good=False
  for H in range(1,7):
   good=True
   for p in range(1,d+1):
    for ids in it.combinations(range(d),p):
     T=tuple(tuple(row[j] for j in ids) for row in theta)
     A,*_=system(T,H,p)
     if A.rank()!=A.cols:good=False;break
    if not good:break
   if good:break
  if not good:continue
  points.append(t);values.append(recover(theta,N,H))
  if len(points)==n+1:break
 assert len(points)==n+1
 got=sum(values[i]*math.prod(sp.Rational(-points[j],points[i]-points[j]) for j in range(n+1) if j!=i) for i in range(n+1))
 assert got==coeff(base,(0,)*m,N)
print("PASS 8 exact interpolation checks")
# Poset-to-gap-coefficient reduction. Random DAG with all edges meeting a
# designated vertex cover, and exhaustive total-order comparison.
for _ in range(50):
 n=R.randint(1,7);s=R.randint(0,min(n,3));S=set(R.sample(range(n),s));E={(i,j) for i in range(n) for j in range(i+1,n) if (i in S or j in S) and R.randrange(2)}
 brute=sum(all(P.index(i)<P.index(j) for i,j in E) for P in it.permutations(range(n)))
 total=0
 for order in it.permutations(sorted(S)):
  pos={i:j+1 for j,i in enumerate(order)}
  if any(pos[i]>=pos[j] for i,j in E if i in S and j in S):continue
  types={}
  for v in range(n):
   if v in S:continue
   a=max((pos[i] for i,j in E if j==v),default=0)
   b=min((pos[j] for i,j in E if i==v),default=s+1)
   if a>=b:break
   types[a,b]=types.get((a,b),0)+1
  else:
   N=tuple(types.values())
   A=tuple(tuple(int(a<i<=b) for a,b in types) for i in range(1,s+2))
   total+=math.prod(math.factorial(z) for z in N)*coeff(A,(0,)*(s+1),N)
 assert total==brute,(E,S,total,brute)
print("PASS 50 poset core-gap counts")
