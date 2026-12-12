"""Verify preserved original runs; then replay a retry+C9 type or an entire selected shard from empty caches."""
from pathlib import Path
import tempfile,subprocess,sys,hashlib,json,base64,lzma,argparse,re,csv
P=Path(__file__).resolve().parent
a=argparse.ArgumentParser()
a.add_argument('--base',type=Path,default=P.parent/'n19-h14-m6-eight-and-twelve-endpoint-1248'/'twelve')
a.add_argument('--ten',type=Path,default=P.parent/'n19-h14-m6-ten-endpoint-light-1280')
a.add_argument('--shard',type=int,choices=range(4))
a.add_argument('--extract',type=Path)
a=a.parse_args()
def H(b):return hashlib.sha256(b).hexdigest()
for line in (P/'SHA256SUMS').read_text().splitlines():
 h,f=line.split(None,1);assert H((P/f).read_bytes())==h
for f,h in [('coverage.tsv','38703a5dde05be22fbd6fadce5a64834ac3e164b5a6f50cc76f44f216d211937'),('masks.json','dca77051ab1d3ce3bb32a04d900487cead9d024f983285a4ebfdd32bcd6422a3'),('DEPENDENCIES.sha256','dc0d97f7b8bcc0a18fb0a2bc89bb845b2b6ee1db09eab7c8683675192344b6f9')]:
 assert H((a.ten/f).read_bytes())==h
with tempfile.TemporaryDirectory() as d:
 T=Path(d)
 for l in (a.ten/'DEPENDENCIES.sha256').read_text().splitlines():
  h,f=l.split(None,1);b=(a.base/f).read_bytes();assert H(b)==h;(T/f).write_bytes(b)
 (T/'masks.json').write_bytes((a.ten/'masks.json').read_bytes())
 q=T/'verify-durable.py';s=q.read_text()
 for x,y in [('h14-m6-active12','h14-m6-active10'),('len(set(sum(U,())))==12','len(set(sum(U,())))==10'),('len(shape_indices)==7','len(shape_indices)==1246'),('len(counts)==7','len(counts)==1246')]:
  assert s.count(x)==1;s=s.replace(x,y)
 q.write_text(s)
 files=json.loads(lzma.decompress(base64.b64decode(''.join(f.read_text().strip() for f in sorted(P.glob('payload-*.b64'))),validate=True)))
 assert len(files)==13
 if a.extract:a.extract.mkdir(exist_ok=False)
 for n,h,t in files:
  assert Path(n).name==n and H(t.encode())==h;(T/n).write_bytes(t.encode())
  if a.extract:(a.extract/n).write_bytes(t.encode())
 for n in ('audit.py','preflight.py'):(T/n).write_bytes((P/n).read_bytes())
 py=[sys.executable,'-B'];cov=str((a.ten/'coverage.tsv').resolve())
 for n,expect in [('audit.py',T/'coverage.txt'),('preflight.py',P/'partition.txt')]:
  assert subprocess.check_output(py+[n,cov],cwd=T)==expect.read_bytes();print('PASS',n,flush=True)
 sys.path.insert(0,str(T));from spoke_cap import constraints,simultaneous
 from generate import solve
 from collections import Counter
 assert Counter(len(set(sum(U,()))) for U in solve(6))=={6:38,7:1041,8:3485,9:3446,10:1246,11:146,12:7}
 seen={int(i):(int(o),int(j)) for k in range(4) for i,o,j in re.findall(r'ANALYTIC u(\d+): .*?cap (\d+)->(\d+)',(T/f'big1126-{k}.txt').read_text())}
 for q in csv.DictReader(Path(cov).read_text().splitlines(),delimiter='\t'):
  if int(q['raw_masks'])<=8000:continue
  U=tuple(tuple(map(int,x.split('-'))) for x in q['diameter_edges'].split(','))
  off,profiles=constraints(U);assert seen[int(q['id'])]==(off,min(off,simultaneous(U,profiles)))
 print('PASS all 375 per-type geometric caps and all 9409 endpoint counts',flush=True)
 k=a.shard;ids='4250' if k is None else (T/f'big1126-{k}.ids').read_text()
 b=subprocess.check_output(py+['verify-durable.py','--indices',ids],cwd=T)
 if k is not None: assert b==(T/f'big1126-{k}.txt').read_bytes()
 else:
  assert b==(P/'sample.txt').read_bytes()
  block=b.decode().split('PASS 16 individual')[0]
  assert block in ''.join((T/f'big1126-{s}.txt').read_text() for s in range(4))
 print('PASS fresh replay',ids if k is None else f'shard {k}',flush=True)
