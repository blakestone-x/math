"""Reconcile rank36 O22: two independent counts, geometry and small scopes."""
from collections import Counter
from pathlib import Path
from math import comb
import hashlib,json,sys
D=Path(__file__).resolve().parent
prior=Path(sys.argv[1])
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
assert sha(prior/'full34-counts.tsv')=='d32ea9350c8757bc4478d8ef372a2b7c3b1456e2c1c2ea2f54cbc84f830cf542'
assert sha(prior/'full34-geometry10-384.tsv')=='ee0bacb4efe5bf2c8771141fcbfdd5134b2248255565b512fb365f6fbfe21907'
r=list(map(json.loads,(D/'count36-bnb.jsonl').read_text().splitlines()))
m=[tuple(l.split()) for l in (D/'count36-mitm.tsv').read_text().splitlines()]
old=[tuple(map(int,l.split()[:3])) for l in (prior/'full34-counts.tsv').read_text().splitlines()]
pgeom=dict(l.split() for l in (prior/'full34-geometry10-384.tsv').read_text().splitlines())
assert len(r)==len(m)==len(old)==385 and len(pgeom)==375
def tok(s):return None if s=='NA' else [] if s=='-' else s.split(',')
for i,(row,(seed,n,bad,count,g,ms)) in enumerate(zip(r,m)):
 seed,n,bad,count=map(int,(seed,n,bad,count)); rings=tok(g); small=tok(ms)
 assert i==seed and (seed,n,bad)==old[i]
 assert (seed,n,bad,count,rings,small)==tuple(row[z] for z in ['id','hex','bad','count','geometry','small'])
 assert bad==0 and len(rings)==n and rings==sorted(set(rings))
 if i>=10:assert g==pgeom[str(i)]
 h=[int(a,16) for a in rings];assert all(z.bit_count()==6 and z>>33==0 for z in h)
 if count<=64:
  assert len(small)==count and small==sorted(set(small))
  for x in map(lambda a:int(a,16),small):assert x.bit_count()==9 and x>>33==0 and all(3<=(x&a).bit_count()<=5 for a in h)
 else:assert small is None
(D/'full36-counts.tsv').write_text(''.join(' '.join(str(e[k]) for k in ('id','hex','bad','count'))+'\n' for e in r))
(D/'full36-geometry.tsv').write_text(''.join(f'{e["id"]} '+','.join(e['geometry'])+'\n' for e in r))
small_scope=[(row['id'],s) for row in r if row['small'] for s in row['small']]
(D/'full36-small-scope.tsv').write_text(''.join(f'{i} {s}\n' for i,s in small_scope))
ctr=Counter(t['count'] for t in r); c=sum(t['count'] for t in r); pos=[(e['id'],e['count']) for e in r if e['count']]
print('385 rows, original universe',385*comb(33,9),'per seed',comb(33,9),'residuals',c,'zero',ctr[0],'positive',len(pos),'hex incidences',sum(t['hex'] for t in r),'nodes',sum(t['nodes'] for t in r),'max nodes',max(t['nodes'] for t in r))
print('positive scopes',pos,'small scopes',len(small_scope),'small seeds',len({i for i,h in small_scope}))
for p in ('full36-counts.tsv','full36-geometry.tsv','full36-small-scope.tsv'):print(sha(D/p),p)
