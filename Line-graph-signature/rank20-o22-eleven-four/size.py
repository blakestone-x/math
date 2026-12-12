from collections import Counter
from hashlib import sha256
from itertools import combinations
import json,sys
from pathlib import Path
b=Path(sys.argv[1]).read_bytes();assert sha256(b).hexdigest()=='5072590993ab7e17da0056845cc3830ca372768d5eb82aaf7b3fea11871d1197'
def cycles(A,n,k):
 def go(r,s):
  if len(s)==k:
   if r in A[s[-1]] and s[1]<s[-1]:yield s
   return
  for x in sorted(A[s[-1]]):
   if r<x<n and x not in s:yield from go(r,s+[x])
 for r in range(n):yield from go(r,[r])
t=Counter()
for line in b.decode().splitlines():
 if not line.startswith('seed '):continue
 pre,raw=line.split(' : ');sid=int(pre.split()[1]);E=[tuple(map(int,e.split('-'))) for e in raw.split()]
 if len(set(E))<18:continue
 t['simple']+=1
 for r in range(12):
  t['rooted']+=1
  L=[(a-(a>r),b-(b>r)) for a,b in E if r not in (a,b)]
  P=[(b if a==r else a) for a,b in E if r in (a,b)]
  P=[x-(x>r) for x in P]
  assert len(L)==15 and len(set(P))==3
  A=[set() for j in range(14)];ix={}
  for j,(a,b) in enumerate(L+[(p,11+i) for i,p in enumerate(P)]):
   A[a].add(b);A[b].add(a);ix[a,b]=ix[b,a]=j
  seen={0};stack=[0]
  while stack:
   for x in A[stack.pop()]:
    if x<11 and x not in seen:seen.add(x);stack.append(x)
  if len(seen)!=11:continue
  if any(cycles(A,11,3)):continue
  t['connectedTriangleFree']+=1
  C=[0]*15;bans=0;mis=False
  def paired(a,b):
   if a<15 and b<15:C[a]|=1<<b;C[b]|=1<<a
  for k in [4,5]:
   for s in cycles(A,11,k):
    S=set(s);out=[];sides=[];spokes=[]
    for i,a in enumerate(s):
     b=s[(i+1)%k];c=s[(i-1)%k]
     p,=A[a]-{b,c}
     assert p not in S
     out.append(p);sides.append(ix[a,b]);spokes.append(ix[a,p])
    if len(set(out))!=k:
     if k==4:mis=True
     continue
    if k==4:
     for s in sides:bans|=1<<s
     paired(spokes[0],spokes[2]);paired(spokes[1],spokes[3])
    else:
     for i,s in enumerate(sides):
      for j in range(i+1,5):paired(s,sides[j])
      for j in (i,(i+1)%5,(i+3)%5):paired(s,spokes[j])
  if mis:continue
  t['squarePortsValid']+=1
  rows=[]
  for S in combinations([i for i in range(15) if not bans>>i&1],4):
   m=sum(1<<i for i in S)
   if not any(C[i]&m for i in S):rows.append(m)
  if rows:t['active']+=1
  t['slots']+=len(rows);t['maxSlots']=max(t['maxSlots'],len(rows))
  print(json.dumps([sid,r,L,P,bans,C,rows],separators=(',',':')))
assert t['simple']==81 and t['rooted']==972
print(json.dumps(t,sort_keys=True),file=sys.stderr)
