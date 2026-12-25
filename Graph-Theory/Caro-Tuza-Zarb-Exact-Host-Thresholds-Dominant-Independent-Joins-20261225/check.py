import itertools as it
from math import comb
from functools import lru_cache
def edges(n):return list(it.combinations(range(n),2))
@lru_cache(None)
def rel_maps(n):
 es=edges(n); ix={p:i for i,p in enumerate(es)}
 return [tuple(ix[tuple(sorted((p[i],p[j])))] for i,j in es) for p in it.permutations(range(n))]
def rel(mask,p):
 return sum((1<<j) for i,j in enumerate(p) if mask>>i&1)
def relset(mask,n):return {rel(mask,p) for p in rel_maps(n)}
def iso_reps(n):
 seen=set()
 for mask in range(1<<comb(n,2)):
  if mask not in seen:
   seen.update(relset(mask,n));yield mask
def adj(mask,n):
 E={p for i,p in enumerate(edges(n)) if mask>>i&1}
 return lambda i,j: i!=j and tuple(sorted((i,j))) in E
def induced(n,fn):
 return sum(1<<i for i,(u,v) in enumerate(edges(n)) if fn(u,v))
def exact_factory(q,mask):
 k=q+1;a=adj(mask,q)
 P=induced(k,lambda i,j:i<q and j<q and a(i,j)); pset=relset(P,k)
 e=P.bit_count()
 @lru_cache(None)
 def ok(m):
  if m in pset:return True
  em=m.bit_count()
  if em==e:return True
  if em<e:return not any(m&p==m for p in pset)
  return not any(m&p==p for p in pset)
 def exact(t):
  for j in range(1,min(t,k)+1):
   for A in it.combinations(range(q),k-j):
    b=len(A);g=induced(k,lambda i,h:((i<b and h<b and a(A[i],A[h])) or (i>=b and h>=b)))
    if not ok(g):return False
  return True
 return exact
def connected(a,q):
 R={0}
 for _ in range(q):R|={j for i in R for j in range(q) if a(i,j)}
 return len(R)==q
count=cases=0
for q in range(2,6):
 for m in iso_reps(q):
  a=adj(m,q);deg=[sum(a(i,j) for j in range(q)) for i in range(q)]
  if min(deg)==0:continue
  tmax=q if m.bit_count()==comb(q,2) else q-1
  ex=exact_factory(q,m); vals=[t for t in range(1,tmax+3) if ex(t)]
  assert vals and vals[0]==1 and max(vals)<=tmax
  if m.bit_count()==comb(q,2):assert max(vals)==q;cases+=1
  if any(deg[i]==1 and deg[j]>=2 and a(i,j) for i in range(q) for j in range(q)):assert max(vals)==1;cases+=1
  omega=max(len(A) for j in range(q+1) for A in it.combinations(range(q),j) if all(a(i,j) for i,j in it.combinations(A,2)))
  if connected(a,q) and m.bit_count()<comb(q,2) and min(deg)>=omega:assert max(vals)==q-1;cases+=1
  if len(vals)>1:assert vals==list(range(1,max(vals)+1))
  count+=1
print('q=2..5 isolate-free unlabeled cores:',count,'specific formula checks:',cases)
