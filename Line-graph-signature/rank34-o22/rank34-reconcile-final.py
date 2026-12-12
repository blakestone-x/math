"""Independent final coverage reconciliation for the rank34 O22 residual branch."""
import hashlib,json,re,sys
from collections import Counter
from pathlib import Path
D=Path(__file__).resolve().parent
def pin(name,want):assert hashlib.sha256((D/name).read_bytes()).hexdigest()==want,name
def j(n):return [json.loads(l) for l in (D/n).read_text().splitlines()]
def t(n):return [tuple(map(int,l.split())) for l in (D/n).read_text().splitlines()]
pin('full34-counts.tsv','d32ea9350c8757bc4478d8ef372a2b7c3b1456e2c1c2ea2f54cbc84f830cf542')
pin('pilot-mitm.tsv','05cb90be3123bb0dbe744d0d789f43a08e4ccab2c5f9c5dc92fdcecea6b255f3')
pin('count34-mitm.tsv','88e1dabcd483fa2d08eb73c5a2d7786587e99bf9f62c09f43f12738208a4ceac')
pin('full34-small-scope.tsv','e60f035da31209b97e7af968da88881aced847c6dd0b342d1ca86c16f794c647')
pin('rank34-small-audit.tsv','a691927e11ac5b084f4fa0399ddf90729e842ee501d38970cece999dd589a981')
pin('rank34-small-witness.jsonl','31de10210d2522d2b21bad34b867dfd40aef07bfb78005922777ef90404d9787')
pin('rank34-wave-pilot.jsonl','35e72bbcdb795dd20f83f55cdf172490dba61977bb3a6e2cb26566315c6f1680')
pin('rank34-wave-rest.jsonl','5b1a953c2eeba195d54a6aa1bb3ada8c908be8fa96931e2b38ff78de63e645f9')
for n in ('rank34-shard384-bnb.tsv','rank34-shard384-mitm.tsv'):
 pin(n,'3a9a09fc26ef51cfc564ea23ab726ba578cbeea586bc030d9ba0b966d34f780c')
L=t('full34-counts.tsv')
assert len(L)==385 and [r[0] for r in L]==list(range(385)) and sum(r[3]==0 for r in L)==352 and sum(r[1] for r in L)==4665
assert L==t('pilot-mitm.tsv')+[tuple(map(int,l.split()[:4])) for l in (D/'count34-mitm.tsv').read_text().splitlines()]
assert L==[(r['id'],r['hex'],r['bad'],r['count']) for r in j('pilot-bnb.jsonl')+j('count34-bnb.jsonl')]
known={i:n for i,h,b,n in L if 0<n<=64}
sa=[l.split() for l in (D/'rank34-small-audit.tsv').read_text().splitlines()]
ss=[(int(i),h) for i,h in (l.split() for l in (D/'full34-small-scope.tsv').read_text().splitlines())]
assert ss==sorted(set(ss)) and len(sa)==len(ss)==227 and len(known)==23
assert [(int(i),h) for i,h,p,v,e,c,l in sa]==[(i,h) for i,h in ss]==[(r['seed'],r['unmarked_hex']) for r in j('rank34-small-witness.jsonl')]
assert all(int(p)==int(l)==16 and int(v)==32 and int(e)+int(c)==32 for i,h,p,v,e,c,l in sa)
covered=Counter(i for i,h in ss);assert covered==known
old=j('rank34-wave-pilot.jsonl');rest=j('rank34-wave-rest.jsonl')
assert len(old)==10 and len(rest)==229
keys=('seed','lo','hi','hex','count')
def check(r):
 s,l,u,h,k=(r[x] for x in keys)
 assert r['status']=='ok' and r['expected']==k and k>0
 assert r['audit']==f'seed {s} high17 [{l},{u}) hex {h} exact_masks {k} verified_pairs {16*k}'
 assert all(re.fullmatch('[0-9a-f]{64}',r[q]) for q in ('scope_sha256','certificate_sha256'))
 return (s,l,u,h,k)
assert [check(r) for r in old]==[(384,65536,66048,4,43404)]+[(i,0,131072,h,n) for i,h,b,n in L if i!=384 and n>64]
ts=t('rank34-shard384-bnb.tsv');assert ts==t('rank34-shard384-mitm.tsv')
assert len(ts)==256 and all((i,l,u)==(k,k*512,(k+1)*512) and s>=0 for k,(i,l,u,s) in enumerate(ts))
assert [check(r) for r in rest]==[(384,l,u,4,n) for i,l,u,n in ts if i!=128 and n>0]
assert sum(r[3]==0 for r in ts)==26
for s,l,u,h,k in map(check,old+rest):covered[s]+=k
assert sum(covered.values())==748319 and len(covered)==33 and all(covered[i]==n for i,h,b,n in L)
print('seed\thex\tresidual\taudited\tmode')
for i,h,b,n in L:
 method='empty' if not n else 'explicit-small' if i in known else 'positive-shards' if i==384 else 'full-seed-stream'
 print(f'{i}\t{h}\t{n}\t{covered[i]}\t{method}')
with (D/'rank34-full-manifest.tsv').open('x') as f:
 K=keys+('scope_sha256','certificate_sha256')
 print('\t'.join(K),file=f)
 sr=sorted(old+rest,key=lambda x:(x['seed'],x['lo']))
 assert len({(r['seed'],r['lo'],r['hi']) for r in sr})==len(sr)==239
 for r in sr:print('\t'.join(str(r[k]) for k in K),file=f)
print('385 seed rows, 748319 audited masks, 11973104 forced pairs, 26 empty final seed shards, no gaps',file=sys.stderr)
