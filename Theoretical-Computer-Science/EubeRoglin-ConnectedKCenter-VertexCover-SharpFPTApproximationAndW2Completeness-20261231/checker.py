# Reproduce via python3 checker.py. Independent finite diagnostic only.
# Expected output: PASS 1206 threshold cases
import itertools,random
rng=random.Random(31)
def parts(n):
 if not n: yield ();return
 for p in parts(n-1):
  yield p+( (n-1,),)
  for i in range(len(p)): yield p[:i]+(p[i]+(n-1,),)+p[i+1:]
def conn(U,E):
 if not U:return False
 reach={U[0]}
 while 1:
  q=reach|{v for v in U if any((min(v,x),max(v,x)) in E for x in reach)}
  if len(q)==len(reach):return len(q)==len(U)
  reach=q
def brute(n,s,E,d,k,restricted):
 ans=99
 for p in parts(n):
  if len(p)>k or not all(conn(U,E) for U in p):continue
  cost=0
  for U in p:
   C=tuple(x for x in U if x<s) if restricted and any(x<s for x in U) else U
   cost=max(cost,min(max(d[x][y] for y in U) for x in C))
  ans=min(ans,cost)
 return ans
def treepat(U,E):
 if len(U)==1:yield ();return
 ed=list(itertools.combinations(U,2))
 for e in itertools.combinations(ed,len(U)-1):
  if not conn(U,set(e)):continue
  for labels in itertools.product(range(len(U)),repeat=len(e)):
   if any(a==0 and b not in E for a,b in zip(labels,e)):continue
   yield tuple(frozenset(v for a,edge in zip(labels,e) if a==lab for v in edge) for lab in sorted(set(labels)-{0}))
def test(n,s,E,d,k,R):
 I=range(s,n)
 for p in parts(s):
  if len(p)>k:continue
  for reps in itertools.product(*p):
   if any(d[x][c]>R for U,c in zip(p,reps) for x in U):continue
   compat=[{v for v in I if d[v][c]<=R and any((x,v) in E for x in U)} for U,c in zip(p,reps)]
   cov=set().union(*compat)
   if len(p)+len(I)-len(cov)>k:continue
   for ts in itertools.product(*(treepat(U,E) for U in p)):
    slots=[{v for v in co if all((x,v) in E for x in S)} for co,t in zip(compat,ts) for S in t]
    if any(len(set(x))==len(slots) for x in itertools.product(*slots)):return True
 return False
N=0
for _ in range(100):
 s=rng.randint(1,3); n=s+rng.randint(0,4)
 E={(i,j) for i in range(s) for j in range(i+1,n) if rng.random()<0.5}
 d=[[0]*n for i in range(n)]
 for i in range(n):
  for j in range(i+1,n):d[i][j]=d[j][i]=rng.randint(1,2)
 for k in range(1,n+1):
  a=brute(n,s,E,d,k,True);b=brute(n,s,E,d,k,False)
  for r in range(3):
   assert test(n,s,E,d,k,r)==(a<=r),(n,s,E,k,r,a)
   N+=1
  assert a<=2*b
print('PASS',N,'threshold cases')
