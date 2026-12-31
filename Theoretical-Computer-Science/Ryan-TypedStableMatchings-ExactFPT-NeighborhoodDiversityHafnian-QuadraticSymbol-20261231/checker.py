import itertools as it, math, random
from functools import lru_cache
from fractions import Fraction as F
import sympy as sp
R=random.Random(20261231)
@lru_cache(None)
def comps(k,h):
 if k==0:return ((),) if h==0 else ()
 return tuple((i,)+a for i in range(h+1) for a in comps(k-1,h-i))
@lru_cache(None)
def offsets(k,H):return tuple(a for h in range(H+1) for a in comps(k,h))
def inc(a,i):return a[:i]+(a[i]+1,)+a[i+1:]
def dec(a,i):return a[:i]+(a[i]-1,)+a[i+1:]
def sub(a,b):return tuple(x-y for x,y in zip(a,b))
@lru_cache(None)
def naive(A,N):
 if min(N,default=0)<0:return F(0)
 if not any(N):return F(1)
 i=next(i for i,q in enumerate(N) if q)
 return sum((A[i][j]*naive(A,dec(dec(N,i),j)) for j in range(len(N))),F(0))/N[i]
def matrix(A,H,r):
 cols=comps(r-1,H);ix={g:i for i,g in enumerate(cols)}
 rows=[];labels=[]
 for d in comps(r-1,H-2):
  for i in range(r-1):
   row=[0]*len(cols)
   for j in range(r-1):row[ix[inc(inc(d,i),j)]]+=A[i][j]
   rows.append(row);labels.append((d,i))
 return sp.Matrix(rows),cols,labels
def solve(A,N,H):
 S=[i for i,q in enumerate(N) if q]
 A=tuple(tuple(A[i][j] for j in S) for i in S);N=tuple(N[i] for i in S)
 state={():F(1)};pop=()
 for r in range(1,len(N)+1):
  old=state;state={g:(old[g[:-1]] if not g[-1] else F(0)) for g in offsets(r,H)}
  pop=pop+(0,);B,cols,labels=matrix(A,H,r)
  if cols:
   assert B.rank()==B.cols
   rows=list(B.T.rref()[1]);inv=B[rows,:].inv()
  for q in range(1,N[r-1]+1):
   old=state;pop=pop[:-1]+(q,);state={}
   for g in offsets(r,H):
    if g[-1]:state[g]=old[dec(g,r-1)]
    elif sum(g)<H:state[g]=sum((A[r-1][j]*old[inc(g,j)] for j in range(r)),F(0))/q
   if cols:
    rhs=[]
    for d,i in labels:
     d=d+(0,)
     rhs.append((pop[i]-d[i])*state[d]-A[i][r-1]*state[inc(inc(d,i),r-1)])
    ans=inv*sp.Matrix([sp.Rational(rhs[i].numerator,rhs[i].denominator) for i in rows])
    assert B*ans==sp.Matrix(rhs)
    for g,x in zip(cols,ans):state[g+(0,)]=F(int(x.p),int(x.q))
   T=tuple(tuple(row[:r]) for row in A[:r])
   assert len(state)==len(offsets(r,H))
   for g,x in state.items():assert x==naive(T,sub(pop,g)),(A,pop,g,x)
 return state[(0,)*len(N)]
def chooseH(A):
 k=len(A)
 for H in range(2,8):
  if all(not C or B.rank()==B.cols for r in range(1,k+1) for ids in it.combinations(range(k),r) for B,C,L in [matrix(tuple(tuple(A[i][j] for j in ids) for i in ids),H,r)]):return H
 raise ValueError("not full rank in diagnostic range")
for _ in range(16):
 k=R.randint(1,3);N=tuple(R.randrange(4) for i in range(k));Q=[[0]*k for i in range(k)]
 for i in range(k):
  for j in range(i,k):Q[i][j]=Q[j][i]=R.randrange(2)
 Q=tuple(map(tuple,Q));n=sum(N)
 if n%2:continue
 points=[];values=[]
 for t in range(1,n//2+3):
  A=tuple(tuple(Q[i][j]+t*(i==j) for j in range(k)) for i in range(k))
  try:H=chooseH(A)
  except ValueError:continue
  points.append(t);values.append(solve(A,N,H))
  if len(points)==n//2+1:break
 assert len(points)==n//2+1
 got=sum((values[i]*math.prod(F(-points[j],points[i]-points[j]) for j in range(len(points)) if j!=i) for i in range(len(points))),F(0))
 assert got==naive(Q,N)
print("PASS quadratic coefficient states and diagonal interpolation")
def matchings(V,edge,unmatched):
 if not V:
  yield ();return
 a,*rest=V
 if unmatched(a):
  for M in matchings(rest,edge,unmatched):yield ((a,None),)+M
 for b in rest:
  if edge(a,b):
   for M in matchings([c for c in rest if c!=b],edge,unmatched):yield ((a,b),)+M
def cap_count(sizes,allowed,b):
 k=len(sizes);E=list(b);ones=[e for e in E if b[e]==1]
 ans=0
 for flag in it.product([0,1],repeat=len(ones)):
  r=[0]*k;loops=0
  for use,(i,j) in zip(flag,ones):
   if not use:continue
   r[i]+=1
   if j!=k:r[j]+=1
   if i==j:loops+=1
  if any(x>y for x,y in zip(r,sizes)):continue
  mult=math.prod(math.factorial(y)//math.factorial(y-x) for x,y in zip(r,sizes))//2**loops
  N=tuple(y-x for x,y in zip(r,sizes));total=0
  for d in range(sum(N)+1):
   if (d+sum(N))%2:continue
   T=tuple(tuple(int(i!=k or j!=k)*int(b.get((min(i,j),max(i,j)),0)==2) for j in range(k+1)) for i in range(k+1))
   total+=math.prod(math.factorial(q) for q in N)*naive(T,N+(d,))
  ans+=mult*total
 return ans
for _ in range(100):
 k=R.randint(1,3);sizes=tuple(R.randint(1,2) for i in range(k));V=[(i,j) for i in range(k) for j in range(sizes[i])]
 # Every partner type gets a random rank; larger rank is worse, unmatched last.
 p=[[R.randrange(3) for j in range(k)]+[3] for i in range(k)]
 allowed={(i,j) for i in range(k) for j in range(i,k) if R.randrange(2)}
 E=sorted(allowed|{(i,k) for i in range(k)})
 def edge(a,b):return tuple(sorted([a[0],b[0]])) in allowed
 counts={};stable_brute=0;strong_brute=0
 def stable(M,strong):
  partner={}
  for a,b in M:
   partner[a]=b
   if b is not None:partner[b]=a
  for a,b in it.combinations(V,2):
   if not edge(a,b) or partner[a]==b:continue
   i,j=a[0],b[0];u=partner[a];v=partner[b]
   s=p[i][j]-p[i][k if u is None else u[0]];t=p[j][i]-p[j][k if v is None else v[0]]
   if s<0 and t<0:return False
   if strong and min(s,t)<0 and max(s,t)<=0:return False
  return True
 for M in matchings(V,edge,lambda a:True):
  q={e:0 for e in E}
  for a,b in M:q[tuple(sorted([a[0],k if b is None else b[0]]))]+=1
  tau=tuple(min(2,q[e]) for e in E)
  w=stable(M,False);s=stable(M,True);stable_brute+=w;strong_brute+=s
  if tau in counts:assert counts[tau][1:]==(w,s)
  counts[tau]=(counts.get(tau,(0,w,s))[0]+1,w,s)
 # Verify random cumulative cap bounds and all realized exact trunc patterns.
 for _ in range(4):
  b=dict(zip(E,[R.randrange(3) for e in E]))
  expected=sum(x[0] for tau,x in counts.items() if all(t<=b[e] for e,t in zip(E,tau)))
  assert cap_count(sizes,allowed,b)==expected
 for tau,(count,w,s) in counts.items():
  c=dict(zip(E,tau))
  def pref(i,j,strong=False):
   q=0
   for h in range(k+1):
    if p[i][j]<p[i][h] or (strong and p[i][j]==p[i][h]):
     q+=c.get(tuple(sorted([i,h])),0)*(2 if h==i else 1)
   return min(2,q)
  weak=all(not (pref(i,j)>=1 and pref(j,i)>=1) if i!=j else pref(i,i)<2 for i,j in allowed)
  strong=all(not ((pref(i,j)>=1 and pref(j,i,True)>=1) or (pref(i,j,True)>=1 and pref(j,i)>=1)) if i!=j else not(pref(i,i)>=1 and pref(i,i,True)>=2) for i,j in allowed)
  assert (weak,strong)==(w,s)
print("PASS 100 typed matching cap/stability diagnostics")
