from itertools import combinations
import collections
N=6
def edges(n): return list(combinations(range(n),2))
def rows(n, mask):
 a=[0]*n
 for k,(i,j) in enumerate(edges(n)):
  if mask>>k&1:a[i]|=1<<j;a[j]|=1<<i
 return a
def dim2(n,a):
 # Return None if diameter>2 (or disconnected).
 if n==1:return 0,0
 full=(1<<n)-1;dia=1
 for i in range(n):
  z=a[i]|1<<i
  if z!=full:dia=2
  for j in range(n):
   if a[i]>>j&1:z|=a[j]
  if z!=full:return None
 for k in range(n):
  for S in combinations(range(n),k):
   s=sum(1<<j for j in S)
   x=[a[i]&s for i in range(n) if not (s>>i&1)]
   if len(set(x))==len(x):return k,dia
 raise AssertionError
def partitions(n):
 def rec(p,i):
  if i==n:yield tuple(p);return
  for j in range(len(p)):
   q=p.copy();q[j]|=1<<i;yield from rec(q,i+1)
  yield from rec(p+[1<<i],i+1)
 return list(rec([],0))
def quotient(a,p):
 m=len(p);out=0
 union=[]
 for B in p:
  s=B&-B
  while 1:
   z=s
   for i in range(len(a)):
    if s>>i&1:z|=a[i]&B
   if z==s:break
   s=z
  if z!=B:return None
  u=0
  for i in range(len(a)):
   if B>>i&1:u|=a[i]
  union.append(u)
 for j,(u,v) in enumerate(edges(m)):
  if union[u]&p[v]:out|=1<<j
 return out
def f(k,t):return k-t+2**k-2**(k-t) if t<k else k+2**k-t-1
cache={}
graphs=valid=0
counts=collections.Counter();maxima={}
for n in range(1,N+1):
 pp=partitions(n)
 for mask in range(1<<len(edges(n))):
  a=rows(n,mask);d=dim2(n,a);cache[n,mask]=d
  if d is None:continue
  k,dia=d
  if n==1:continue
  graphs+=1
  for p in pp:
   q=quotient(a,p)
   if q is None:continue
   m=len(p);t=n-m
   out,di=cache[m,q] if m<n else d
   assert out<=f(k,t),(n,mask,k,t,out)
   counts['contractions']+=1
   if dia==2 and di==2:
    bound=f(k,t)-(t>=k)
    assert out<=bound,(n,mask,k,t,out,bound)
    counts['both2']+=1
   maxima[k,t]=max(maxima.get((k,t),-1),out)
 print('n',n,'graphs',graphs,'checks',dict(counts),flush=True)
print('maxima',sorted(maxima.items()))
# Exact sharpness for all feasible t at k=1,2,3.
witnesses=0
for k in range(1,4):
 n=k+2**k
 mask=0
 for i,(u,v) in enumerate(edges(n)):
  if v<k or u>=k or ((v-k)>>u)&1:mask|=1<<i
 a=rows(n,mask)
 assert dim2(n,a)==(k,2)
 for t in range(n):
  if t<k: p=[(1<<(t+1))-1]+[1<<u for u in range(t+1,n)]
  else:
   # merge all landmark vertices with first t-k+1 nonempty signatures
   B=(1<<k)-1
   for s in range(1,t-k+2):
    if s<2**k:B|=1<<(k+s)
    else:B|=1<<k
   p=[B]+[1<<u for u in range(n) if not B>>u&1]
  q=quotient(a,p)
  assert q is not None
  assert len(p)==n-t
  out,di=dim2(len(p),rows(len(p),q));assert out==f(k,t),(k,t,out)
  witnesses+=1
  if t>=k and t<=n-3:
   B=(1<<k)-1;C=0
   for s in range(1,t-k+3):C|=1<<(k+s)
   p=[B,C]+[1<<u for u in range(n) if not (B|C)>>u&1]
   q=quotient(a,p);assert q is not None and len(p)==n-t
   out,di=dim2(len(p),rows(len(p),q));assert di==2 and out==f(k,t)-1
   witnesses+=1
print("sharpness witnesses",witnesses)
