from itertools import combinations
from collections import defaultdict,Counter

def bit(x) : return x.bit_count()
def valid_append(adj):
 n=len(adj); last=n-1
 for sz in (4,5):
  for small in combinations(range(last),sz-1):
   verts=small+(last,); mask=sum(1<<v for v in verts)
   ds=sorted(bit(adj[v]&mask) for v in verts)
   if sz==4 and sum(ds)==10:return False
   if sz==5 and ds==[1,1,2,2,2]:
    reached=1<<last
    while True:
     ext=reached
     for v in verts:
      if reached>>v&1:ext|=adj[v]&mask
     if ext==reached:break
     reached=ext
    if reached==mask:return False
 return True

def fingerprint(adj):
 # A degree/neighborhood-profile invariant, no canonical claim.
 return tuple(sorted((bit(row),tuple(sorted(bit(adj[v]) for v in range(len(adj)) if row>>v&1))) for row in adj))
def iso(a,b):
 n=len(a); da=[bit(x) for x in a]; db=[bit(x) for x in b]
 ca=[(da[i],tuple(sorted(da[j] for j in range(n) if a[i]>>j&1))) for i in range(n)]
 cb=[(db[i],tuple(sorted(db[j] for j in range(n) if b[i]>>j&1))) for i in range(n)]
 cand=[[j for j in range(n) if ca[i]==cb[j]] for i in range(n)]
 seq=sorted(range(n),key=lambda i:(len(cand[i]),-da[i]))
 def dfs(k,used,pairs):
  if k==n:return True
  i=seq[k]
  for j in cand[i]:
   if used>>j&1:continue
   if all(bool(a[i]>>u&1)==bool(b[j]>>v&1) for u,v in pairs):
    if dfs(k+1,used|1<<j,pairs+[(i,j)]):return True
  return False
 return dfs(0,0,[])
def prime(a):
 n=len(a); allm=(1<<n)-1
 for s in range(1,allm):
  if bit(s)<2:continue
  if all(a[i]&s in (0,s) for i in range(n) if not s>>i&1):return False
 return True
def cliques(a):
 n=len(a)
 return { (1<<i)|(1<<j)|(a[i]&a[j]) for i in range(n) for j in range(i+1,n) if a[i]>>j&1}
def filt(a):
 cs=cliques(a); tri=0
 for c in cs:
  if bit(c)>2: tri|=c
 I=((1<<len(a))-1)^tri
 return all(a[i]&I or sum(c>>i&1 for c in cs)>=3 for i in range(len(a)))
templates=[(14,21,35,33,34,28),(30,37,67,33,65,74,52),(30,101,387,225,449,394,282,60,116)]
gs=[(6,5,3)]; found=[]; candidates=0;valid=0
for n in range(3,10):
 ps=[a for a in gs if prime(a)]; fs=[a for a in ps if filt(a)]
 print(n,len(gs),len(ps),len(fs),flush=True)
 for a in fs:
  matches=[i for i,t in enumerate(templates) if len(a)==len(t) and iso(a,t)]
  assert len(matches)==1
  found.extend(matches)
 if n==9:break
 buckets=defaultdict(list)
 for a in gs:
  for m in range(1,1<<n):
   candidates+=1
   b=tuple(x|((1<<n) if m>>i&1 else 0) for i,x in enumerate(a))+(m,)
   if not valid_append(b):continue
   valid+=1; k=fingerprint(b)
   if not any(iso(b,c) for c in buckets[k]):buckets[k].append(b)
 gs=[x for l in buckets.values() for x in l]
assert sorted(found)==[0,1,2]
print('PASS',candidates,'append candidates',valid,'valid pre-dedup',flush=True)

