import collections,hashlib,json,math,sys
from pathlib import Path
D=Path(__file__).resolve().parent
def h(s):return hashlib.sha256((D/s).read_bytes()).hexdigest()
assert h('pilot-mitm.tsv')=='05cb90be3123bb0dbe744d0d789f43a08e4ccab2c5f9c5dc92fdcecea6b255f3'
pilot=[tuple(map(int,l.split())) for l in (D/'pilot-mitm.tsv').read_text().splitlines()]
old=list(map(json.loads,(D/'pilot-bnb.jsonl').read_text().splitlines()))
assert len(pilot)==len(old)==10 and pilot==[(r['id'],r['hex'],r['bad'],r['count']) for r in old] and all(r[-1]==0 for r in pilot)
r=list(map(json.loads,(D/'count34-bnb.jsonl').read_text().splitlines()))
m=[tuple(l.split()) for l in (D/'count34-mitm.tsv').read_text().splitlines()]
assert len(r)==len(m)==375
def tok(s):return None if s=='NA' else [] if s=='-' else s.split(',')
for row,(i,n,bad,count,geometry,ms) in zip(r,m):
 i,n,bad,count=map(int,(i,n,bad,count))
 rings=tok(geometry);small=tok(ms)
 assert (i,n,bad,count,rings,small)==tuple(row[z] for z in ['id','hex','bad','count','geometry','small'])
 assert bad==0 and len(rings)==n and rings==sorted(set(rings))
 g=list(map(lambda h:int(h,16),rings));assert all(a.bit_count()==6 for a in g)
 if count<=64:
  assert len(small)==count and small==sorted(set(small))
  for y in map(lambda h:int(h,16),small):
   assert y.bit_count()==11 and all(3<=(y&a).bit_count()<=5 for a in g)
 else:assert small is None
ledger=pilot+[(e['id'],e['hex'],e['bad'],e['count']) for e in r]
assert len(ledger)==385 and [row[0] for row in ledger]==list(range(385))
counts={i:n for i,h,b,n in ledger}
small_scope=[(row['id'],s) for row in r if row['small'] for s in row['small']]
(D/'full34-counts.tsv').write_text(''.join(' '.join(map(str,row))+'\n' for row in ledger))
(D/'full34-small-scope.tsv').write_text(''.join(f'{i} {s}\n' for i,s in small_scope))
(D/'full34-geometry10-384.tsv').write_text(''.join(f'{e["id"]} '+','.join(e['geometry'])+'\n' for e in r))
n=sum(counts.values());c=collections.Counter(counts.values())
print('TOTAL',n,'positive',385-c[0],'zero',c[0],'geometry',sum(row[1] for row in ledger),'node sum',sum(e['nodes'] for e in r),'nodes max',max(e['nodes'] for e in r))
print('SMALL seeds',sum(0<v<=64 for v in counts.values()),'SMALL masks',len(small_scope),'largest',sorted(counts.items(),key=lambda x:-x[1])[:10])
print('SEED11',counts[11],'SEED384',counts[384], 'fraction of 384',round(counts[384]/n,8), 'all-share',n/(385*math.comb(33,11)))
for f in ['full34-counts.tsv','full34-small-scope.tsv','full34-geometry10-384.tsv']:print(h(f),f)
