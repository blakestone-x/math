from collections import Counter
from pathlib import Path
from hashlib import sha256

N=24
def decode(data):
 i=0;old=[]
 while i<len(data):
  p=data[i];i+=1
  assert p<=len(old) and p<36 and i+36-p<=len(data)
  old=old[:p]+list(data[i:i+36-p]);i+=36-p
  A=[set() for _ in range(N)]
  k=0
  for j in range(N):
   future=3-len(A[j]);assert future>=0
   tail=[v-1 for v in old[k:k+future]]
   assert len(tail)==future and all(j<v<N for v in tail) and sorted(set(tail))==tail
   for v in tail:A[j].add(v);A[v].add(j)
   k+=future
  assert k==36 and all(len(row)==3 for row in A)
  yield A

data=Path('24_3_6.scd').read_bytes()
assert sha256(data).hexdigest()=='5dad03544ccb6490668f8da4d13018f87f25c8e1d68e0a207aea826439cff814'

def edge_root(A, E, ix, k):
 out=set()
 for z,(a,b) in enumerate(E):
  def go(q,seen,mask,left):
   if q==b:
    if left==0:
     assert mask not in out;out.add(mask)
    return
   if left:
    for y in A[q]-seen:
     j=ix[q,y]
     if j>z:go(y,seen|{y},mask|(1<<j),left-1)
  go(a,{a},1<<z,k-1)
 return out

def reach(A, W, start, removed=frozenset()):
 seen={start};todo=[start]
 while todo:
  x=todo.pop()
  for y in A[x]&W-seen:
   if frozenset((x,y)) in removed:continue
   seen.add(y);todo.append(y)
 return seen

stats=Counter(); slacks=Counter(); covered=[]
for i,A in enumerate(decode(data)):
 E=[(u,v) for u in range(N) for v in sorted(A[u]) if u<v]
 ix={e:j for j,e in enumerate(E)}
 ix.update({(b,a):j for (a,b),j in list(ix.items())})
 C=[]
 def go(S):
  a,b=S[0],S[-1]
  if len(S)==6:
   if a in A[b] and S[1]<b:
    C.append(sum(1<<ix[x,y] for x,y in zip(S,S[1:]+S[:1])))
  else:
   for c in A[b]:
    if c>a and c not in S:go(S+(c,))
 for j in range(N):go((j,))
 assert len(C)==len(set(C))
 assert set(C)==edge_root(A,E,ix,6)
 for k in range(3,6):assert not edge_root(A,E,ix,k)
 assert reach(A,set(range(N)),0)==set(range(N))
 d=[sum((c>>j)&1 for c in C) for j in range(36)]
 h=len(C);s=3*h-sum(sorted(d,reverse=True)[:13])
 slacks[s]+=1
 stats['all']+=1
 stats['pure-proven']+=s>0
 stats['no-hex']+=h==0
 if s>0:
  covered.append(i)
  assert all(reach(A,set(range(N)),0,{frozenset(e)})==set(range(N)) for e in E)
  for mask in C:
   ring={v for j,e in enumerate(E) if mask>>j&1 for v in e}
   assert len(ring)==6 and sum(len(A[v]&ring) for v in ring)==12
   ports=[next(iter(A[v]-ring)) for v in ring]
   assert len(set(ports))==6
   outside=set(range(N))-ring
   assert reach(A,outside,ports[0])==outside
 print(i,h,s,*C)
assert stats['all']==7574
print('counts',*sorted(stats.items()))
print('slacks',sorted(slacks.items()))
print('certified',*covered)
