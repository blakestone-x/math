"""Audit six receipts and solve small sample afresh. --shard K reruns one entire shard."""
from pathlib import Path
import tempfile,subprocess,sys,hashlib,json,base64,lzma,argparse,shutil
P=Path(__file__).resolve().parent
arg=argparse.ArgumentParser()
arg.add_argument('--base',type=Path,default=P.parent/'n19-h14-m6-eight-and-twelve-endpoint-1248'/'twelve')
arg.add_argument('--shard',type=int,choices=range(6))
arg.add_argument('--census',action='store_true')
arg.add_argument('--extract',type=Path)
a=arg.parse_args()
def H(x):return hashlib.sha256(x).hexdigest()
for l in (P/'SHA256SUMS').read_text().splitlines():
 h,f=l.split(None,1);assert H((P/f).read_bytes())==h
with tempfile.TemporaryDirectory() as td:
 T=Path(td)
 for l in (P/'DEPENDENCIES.sha256').read_text().splitlines():
  h,f=l.split(None,1);b=(a.base/f).read_bytes();assert H(b)==h;(T/f).write_bytes(b)
 for f,reps in [('independent.cjs',[('v.size!==12','v.size!==9')]),('verify-durable.py',[('h14-m6-active12','h14-m6-active9'),('len(set(sum(U,())))==12','len(set(sum(U,())))==9'),('len(shape_indices)==7','len(shape_indices)==3446'),('len(counts)==7','len(counts)==3446')])]:
  q=T/f;s=q.read_text()
  for x,y in reps:assert s.count(x)==1;s=s.replace(x,y)
  q.write_text(s)
 files=json.loads(lzma.decompress(base64.b64decode(''.join(f.read_text().strip() for f in sorted(P.glob('payload-*.b64'))),validate=True)))
 assert len(files)==20
 if a.extract:a.extract.mkdir(exist_ok=False)
 for name,h,t in files:
  assert Path(name).name==name and H(t.encode())==h
  (T/name).write_bytes(t.encode())
  if a.extract:(a.extract/name).write_bytes(t.encode())
 shutil.copyfile(P/'audit.py',T/'audit.py')
 def check(args,expected):
  result=subprocess.check_output(args,cwd=T);assert result==expected.read_bytes(),expected.name
  print('PASS',expected.name,H(result),flush=True)
 py=[sys.executable,'-B']
 if a.census:check(['node','independent.cjs','6'],T/'masks.json')
 check(py+['audit.py'],T/'coverage.txt')
 if a.shard is None:
  check(py+['verify-durable.py','--indices','7495,8684'],P/'sample.txt')
 else:
  k=a.shard;ids=(T/f'new0907-{k}.ids').read_text()
  check(py+['verify-durable.py','--indices',ids],T/f'new0907-{k}.txt')
