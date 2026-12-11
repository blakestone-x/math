from pathlib import Path
import json,gzip,collections
from generate import solve,fullmasks,n
P=Path(__file__).resolve().parent
import base64,hashlib
H=json.loads((P/'transport.json').read_text())
def read(f):
 r=H[f]
 b=b''.join((P/p).read_bytes().strip() for p in r['parts'])
 x=base64.b64decode(b,validate=True)
 if r['gzip_transport']:x=gzip.decompress(x)
 assert hashlib.sha256(x).hexdigest()==r['sha256']
 return x

C=json.loads(read('cases.json'));assert n==12 and len(C)==253
T=dict(json.loads(gzip.decompress(read('terminal-inputs.json.gz'))))
R=[json.loads(l)for f in ['u32-200.txt.gz','other4-200.txt.gz']for l in gzip.decompress(read(f)).decode().splitlines()]
assert len(R)==len(T)==11848 and len({r['path']for r in R})==11848 and {r['path']for r in R}==set(T)
rm={r['path']:r for r in R};cm={c['path']:c for c in C};assert len(cm)==253
U=solve(2);assert len(U)==36
expected={30:(9262,24,22),31:(12250,37,37),32:(11496,18,8),34:(11067,98,98),35:(15452,76,76)}
keys=set()
for i,(count,total,new) in expected.items():
 M=fullmasks(U[i],13);assert len(M)==count
 W=[c for c in C if c['type']==i];assert len(W)==total
 for c in W:
  d=c['data'];assert d==T[c['path']] and d['n']==12 and d['off']==7 and d['U']==list(map(list,U[i]))
  assert M[c['raw_index']]==list(map(tuple,d['D']))
  key=(i,c['raw_index']);assert key not in keys;keys.add(key)
  X=set(c['cover']);assert len(X)==2 and all(len(X&set(e))==1 for e in U[i])
  cy=c['cycle'];V=sorted(cy);assert len(cy)==len(set(cy))==9 and not X&set(cy)
  E={tuple(e)for e in d['D']};ce={tuple(sorted((a,b)))for a,b in zip(cy,cy[1:]+cy[:1])}
  assert len(ce)==9 and ce<=E
  assert all(min((V.index(a)-V.index(b))%9,(V.index(b)-V.index(a))%9)==4 for a,b in ce)
  r=rm[c['path']];assert r['U']==d['U'] and r['off']==7
 assert sum(bool(rm[c['path']]['opens'])for c in W)==new
 print('PASS type',i,'raw census',count,'analytic masks',total,'recorded scout opens',new)
old=json.loads((P/'prior-eight.json').read_text());assert len(old)==8
for o in old:
 c=next(c for c in C if c['type']==32 and c['raw_index']==o['raw_index'])
 assert c['data']['D']==o['D'] and c['data']['U']==o['U'] and c['cover']==o['cover'] and c['cycle']==o['cycle']
 assert c['path']==f"terminals/u32-mask{o['terminal_index']}.json" and rm[c['path']]['opens']
for r in R:
 assert r['U']==T[r['path']]['U'] and r['off']==7
 assert r['closed']+len(r['opens'])==10
 assert len({x['br'] if isinstance(x,dict) and 'br' in x else str(x) for x in r['opens']})==len(r['opens'])
assert sum(not r['opens']for r in R)==6325
assert sum(bool(r['opens'])for r in R)==5523
assert sum(r['nodes']for r in R)==4774332
assert sum(bool(rm[c['path']]['opens'])for c in C)==241
print('PASS 253 exact analytic masks; 245 beyond prior eight; diagnostic scout partition 241 open / 12 rank-closed; 233 open-mask exclusions beyond prior eight. Remaining scout opens 5282. No whole-type closure.')
