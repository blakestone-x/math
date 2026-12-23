"""Combine exact pooled shard outputs already produced by rank-census scripts.
Read complete concatenated stdout on stdin (possibly many batch runs).
Reject missing, overlapping, inconsistent manifests or counts; report transitive degree multiset.
"""
import sys,json
manifest=None;receipts={}
for line in sys.stdin:
 if line.startswith('MANIFEST '):
  x=json.loads(line[len('MANIFEST '):])
  if manifest is None:manifest=x
  else:assert manifest==x,(manifest,x)
 elif line.startswith('RECEIPT '):
  assert manifest is not None
  x=json.loads(line[len('RECEIPT '):]);i=x['start']
  if i in receipts:assert receipts[i]==x,(receipts[i],x)
  else:receipts[i]=x
assert manifest
N=manifest['n'];S=manifest['shard'];assert S==256 and N>0
expected=set(range(0,N,S))
missing=sorted(expected-set(receipts))
assert not (set(receipts)-expected)
if missing:
 print('INCOMPLETE',len(receipts),'of',len(expected),'missing shard indices',[i//S for i in missing])
 sys.exit(1)
degrees=list(range(N-1,-1,-1));direct=skips=swaps=0
for i in sorted(receipts):
 x=receipts[i];j=x['stop'];assert j==min(i+S,N)
 assert x['direct']>=len(x['swaps']) and x['skips']>=0
 assert x['direct']+x['skips']==sum(N-1-r for r in range(i,j))
 seen=set()
 for a,b in x['swaps']:
  assert i<=a<j and a<b<N and (a,b) not in seen
  seen.add((a,b));degrees[a]-=1;degrees[b]+=1
 direct+=x['direct'];skips+=x['skips'];swaps+=len(x['swaps'])
assert direct+skips==N*(N-1)//2
assert sorted(degrees)==list(range(N))
print('PASS pool',N,'direct',direct,'skips',skips,'inversions',swaps,'transitive',True,'manifest',manifest)

