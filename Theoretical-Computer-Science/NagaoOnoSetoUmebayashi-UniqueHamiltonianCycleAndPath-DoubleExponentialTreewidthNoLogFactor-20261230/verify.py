from random import Random

def pm(S):
 if not S:
  yield (); return
 a,*T=S
 for i,b in enumerate(T):
  for x in pm(T[:i]+T[i+1:]): yield ((a,b),)+x

def row(M,k):
 return sum(1<<B for B in range(1<<k) if not B&1 and all((B>>a&1)==(B>>b&1) for a,b in M))

def reduce_rows(R,layers):
 pool=list(R); A=[]
 for _ in range(layers):
  basis={}; remain=[]
  for r in pool:
   x=r
   while x:
    p=x.bit_length()-1
    if p not in basis:
     basis[p]=x; A.append(r); break
    x^=basis[p]
   else: remain.append(r)
  pool=remain
 return A

rng=Random(1234)
count=0
for k in (2,4,6,8,10):
 vals=[row(M,k) for M in pm(list(range(k)))]
 for trial in range(200):
  R=[rng.choice(vals) for _ in range(rng.randrange(0,150))]
  for l in range(1,5):
   A=reduce_rows(R,l)
   for z in (vals if k<=6 else rng.sample(vals,min(50,len(vals)))):
    assert min(l,sum((r&z).bit_count()%2 for r in R))==min(l,sum((r&z).bit_count()%2 for r in A))
    count+=1
print('Exact matching-row clipped multiplicity checks:',count)
