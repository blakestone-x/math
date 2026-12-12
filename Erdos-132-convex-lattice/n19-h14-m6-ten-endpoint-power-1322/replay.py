"""Audit every original block; additionally re-solve the sample or the full band from empty caches."""
import argparse,tempfile,subprocess,shutil,sys,hashlib
from pathlib import Path
P=Path(__file__).resolve().parent
p=argparse.ArgumentParser()
p.add_argument('--full',action='store_true')
p.add_argument('--indices',help='optional comma-separated IDs in the published band')
p.add_argument('--base',type=Path,default=P.parent/'n19-h14-m6-eight-and-twelve-endpoint-1248'/'twelve')
p.add_argument('--ten',type=Path,default=P.parent/'n19-h14-m6-ten-endpoint-light-1280')
a=p.parse_args();assert not(a.full and a.indices)
def H(b):return hashlib.sha256(b).hexdigest()
for line in (P/'SHA256SUMS').read_text().splitlines():
 h,f=line.split(None,1);assert H((P/f).read_bytes())==h
for f,h in [('coverage.tsv','38703a5dde05be22fbd6fadce5a64834ac3e164b5a6f50cc76f44f216d211937'),('masks.json','dca77051ab1d3ce3bb32a04d900487cead9d024f983285a4ebfdd32bcd6422a3'),('DEPENDENCIES.sha256','dc0d97f7b8bcc0a18fb0a2bc89bb845b2b6ee1db09eab7c8683675192344b6f9')]:
 assert H((a.ten/f).read_bytes())==h
py=[sys.executable,'-B']
def audit(q):
 return subprocess.check_output(py+[str(P/'audit.py'),str((a.ten/'coverage.tsv').resolve()),str(q)])
assert audit(P/'receipt.txt')==(P/'coverage.txt').read_bytes()
print('PASS all 230 original type blocks and ordered checkpoints',flush=True)
import re
old=(P/'receipt.txt').read_text()
def blocks(text):
 return {int(k):t for k,t in re.findall(r'^ANALYTIC u(\d+): ([\s\S]*?zero final cutoffs)$',text,re.M)}
orig=blocks(old);assert len(orig)==230
with tempfile.TemporaryDirectory() as td:
 T=Path(td)
 for l in (a.ten/'DEPENDENCIES.sha256').read_text().splitlines():
  h,f=l.split(None,1);b=(a.base/f).read_bytes();assert H(b)==h;(T/f).write_bytes(b)
 shutil.copyfile(a.ten/'masks.json',T/'masks.json')
 q=T/'verify-durable.py';s=q.read_text()
 for old,new in [('h14-m6-active12','h14-m6-active10'),('len(set(sum(U,())))==12','len(set(sum(U,())))==10'),('len(shape_indices)==7','len(shape_indices)==1246'),('len(counts)==7','len(counts)==1246')]:
  assert s.count(old)==1;s=s.replace(old,new)
 q.write_text(s)
 ids=sorted(orig) if a.full else list(map(int,(a.indices or '5122,9376').split(',')))
 assert ids and len(ids)==len(set(ids)) and set(ids)<=orig.keys()
 b=subprocess.check_output(py+[str(q),'--indices',','.join(map(str,ids))],cwd=T)
 v=blocks(b.decode());assert set(v)==set(ids) and all(v[i]==orig[i] for i in ids)
 assert b.decode().splitlines()[-1]==f'PASS all {len(ids)} diameter types in h14-m6-active10'
 if a.full:
  q=T/'fresh.txt';q.write_bytes(b);assert audit(q)==(P/'coverage.txt').read_bytes()
 print('PASS fresh',len(ids),'type blocks:',','.join(map(str,ids)),flush=True)
