"""Check archived receipts against both independent scope ledgers; no new searches."""
from pathlib import Path
from hashlib import sha256
from collections import Counter
import re,json,sys
d=Path(__file__).resolve().parent
def read(s):return (d/s).read_text().splitlines()
def pin(s,h):assert sha256((d/s).read_bytes()).hexdigest()==h,s
def t(s):return [tuple(map(int,l.split())) for l in read(s)]
def j(s):return list(map(json.loads,read(s)))
pin('full36-counts.tsv','b1ed24a4eeba5055c89ad035e2991afbdece03d3af2ef9e0344bd922c7f45aa5')
pin('count36-mitm.tsv','b9f04fb27f75889f6d2547507006422e8bf03aa1fefcfec924cfddf08cc8632e')
pin('full36-small-scope.tsv','5e93a0cb7319be33a5f12db6a7d79a40e850287650088cd670f364a7b404fdcd')
pin('rank36-small-witness.jsonl','5f492b64ab9ca56ebeadf1428cff8d77b866467cd67222f53cc4aef1dea20eb8')
pin('rank36-small-audit.tsv','05b8a850377a8a3803716ee7572ac6707ae685df05aa5fb38d5996ef8f3ec4b9')
pin('rank36-wave-rest.jsonl','39e14a8d87d889f8a702609ab7724899c27dd8c9f23a57039588f50cc15ff57a')
for n in ('rank36-shard384-bnb.tsv','rank36-shard384-mitm.tsv'):pin(n,'6de16b4ecb56424c4d0ed5706605a08a39c60caeee4ca5c1692fd9af9a052adf')
r=t('full36-counts.tsv')
assert r==[tuple(map(int,l.split()[:4])) for l in read('count36-mitm.tsv')]==[(v['id'],v['hex'],v['bad'],v['count']) for v in j('count36-bnb.jsonl')]
assert len(r)==385 and [i for i,h,b,n in r]==list(range(385))
assert sum(n==0 for i,h,b,n in r)==380 and sum(h for i,h,b,n in r)==4665
scope=[(int(i),m) for i,m in (l.split() for l in read('full36-small-scope.tsv'))]
s=[l.split() for l in read('rank36-small-audit.tsv')]
assert scope==sorted(set(scope)) and len(s)==len(scope)==61
assert scope==[(int(i),m) for i,m,p,v,e,c,f in s]==[(x['seed'],x['unmarked_hex']) for x in j('rank36-small-witness.jsonl')]
assert all(int(p)==int(f)==17 and int(v)==34 and int(e)+int(c)==34 for i,m,p,v,e,c,f in s)
covered=Counter(i for i,n in scope)
assert covered=={i:n for i,h,b,n in r if 0<n<=64}
a=t('rank36-shard384-bnb.tsv')
assert a==t('rank36-shard384-mitm.tsv') and len(a)==256 and sum(v==0 for i,l,u,v in a)==198
assert all((i,l,h)==(k,512*k,512*(k+1)) and v>=0 for k,(i,l,h,v) in enumerate(a))
rows=j('rank36-wave-rest.jsonl')
K=('seed','lo','hi','hex','count')
def facts(x):
  i,l,u,h,c=(x[k] for k in K)
  assert x['status']=='ok' and x['expected']==c and c>0 and x['audit']==f'seed {i} high17 [{l},{u}) hex {h} exact_masks {c} verified_pairs {17*c}'
  assert all(re.fullmatch('[a-f0-9]{64}',x[z]) for z in ('scope_sha256','certificate_sha256'))
  return i,l,u,h,c
assert list(map(facts,rows))==[(384,lo,hi,4,c) for _,lo,hi,c in a if c]
for x in rows:covered[x['seed']]+=x['count']
assert len(rows)==58 and sum(covered.values())==7229 and all(covered[i]==n for i,h,b,n in r)
print('seed\thex\tresidual\taudited\tmode')
for i,h,b,n in r:print(f'{i}\t{h}\t{n}\t{covered[i]}\t'+('empty' if not n else 'explicit-small' if i!=384 else 'positive-shards'))
K=K+('scope_sha256','certificate_sha256')
with (d/'rank36-full-manifest.tsv').open('x') as f:
 print('\t'.join(K),file=f)
 for x in rows:print('\t'.join(str(x[k]) for k in K),file=f)
print('385 seeds, 7,229 literal audits, 122,893 forced pairs, no gaps',file=sys.stderr)
