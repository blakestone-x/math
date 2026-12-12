"""Independent inventory, ordered receipt audit, and uncached selected or full replay."""
import sys,tempfile,shutil,subprocess,hashlib
from pathlib import Path
P=Path(__file__).resolve().parent
args=[x for x in sys.argv[1:] if x!='--full']
D=Path(args[0]).resolve() if args else P.parent/'n19-h14-m6-eight-and-twelve-endpoint-1248'/'twelve'
def H(b):return hashlib.sha256(b).hexdigest()
for manifest,base in [('SHA256SUMS',P),('DEPENDENCIES.sha256',D)]:
 for l in (P/manifest).read_text().splitlines():
  h,f=l.split(None,1);assert H((base/f).read_bytes())==h,f
with tempfile.TemporaryDirectory() as td:
 T=Path(td)
 for l in (P/'DEPENDENCIES.sha256').read_text().splitlines():
  _,f=l.split(None,1);shutil.copyfile(D/f,T/f)
 for f,src in [('independent.cjs',[('v.size!==12','v.size!==11')]),('verify-durable.py',[('h14-m6-active12','h14-m6-active11'),('len(set(sum(U,())))==12','len(set(sum(U,())))==11'),('len(shape_indices)==7','len(shape_indices)==146'),('len(counts)==7','len(counts)==146')])]:
  q=T/f;s=q.read_text()
  for a,b in src:assert s.count(a)==1;s=s.replace(a,b)
  q.write_text(s)
 for f in ['run0936.txt','audit.py']:shutil.copyfile(P/f,T/f)
 def check(args,f):
  b=subprocess.check_output(args,cwd=T);assert b==(P/f).read_bytes(),f
  print('PASS',f,H(b),flush=True);return b
 (T/'masks.json').write_bytes(check(['node','independent.cjs','6'],'masks.json'))
 py=[sys.executable,'-B']
 check(py+['audit.py'],'coverage.txt')
 if '--full' in sys.argv:check(py+['verify-durable.py'],'run0936.txt')
 else:check(py+['verify-durable.py','--indices','7183,7220'],'sample.txt')
