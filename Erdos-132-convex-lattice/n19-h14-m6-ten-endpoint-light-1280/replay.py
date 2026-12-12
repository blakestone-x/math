"""Fresh independent census, manifest, analytic subtable, and 17 raw-mask proofs."""
import csv,hashlib,subprocess,tempfile,sys,shutil
from pathlib import Path
P=Path(__file__).resolve().parent
D=Path(sys.argv[1]).resolve() if len(sys.argv)>1 else P.parent/'n19-h14-m6-eight-and-twelve-endpoint-1248'/'twelve'
def digest(b):return hashlib.sha256(b).hexdigest()
def check(path,expected):assert digest(path.read_bytes())==expected,(path,expected)
for name in ('SHA256SUMS','DEPENDENCIES.sha256'):
 for line in (P/name).read_text().splitlines():
  h,f=line.split(None,1);check((P if name=='SHA256SUMS' else D)/f,h)
with tempfile.TemporaryDirectory() as td:
 T=Path(td)
 for line in (P/'DEPENDENCIES.sha256').read_text().splitlines():
  _,f=line.split(None,1);shutil.copyfile(D/f,T/f)
 for f,replacements in [('independent.cjs',[('v.size!==12','v.size!==10')]),('verify-durable.py',[('h14-m6-active12','h14-m6-active10'),('len(set(sum(U,())))==12','len(set(sum(U,())))==10'),('len(shape_indices)==7','len(shape_indices)==1246'),('len(counts)==7','len(counts)==1246')])]:
  q=T/f;s=q.read_text()
  for old,new in replacements:assert s.count(old)==1;s=s.replace(old,new)
  q.write_text(s)
 shutil.copyfile(P/'manifest.py',T/'manifest.py')
 def replay(f,args):
  b=subprocess.check_output(args,cwd=T);assert b==(P/f).read_bytes(),f
  (T/f).write_bytes(b);print('PASS',f,digest(b),flush=True)
 py=[sys.executable,'-B']
 replay('masks.json',['node','independent.cjs','6'])
 replay('coverage.tsv',py+['manifest.py'])
 replay('subset.tsv',py+['manifest.py','--subset'])
 rows=list(csv.DictReader((T/'coverage.tsv').read_text().splitlines(),delimiter='\t'))
 ids=[r['id'] for r in rows if 0<int(r['raw_masks'])<=200]
 assert len(ids)==17
 replay('small-full.txt',py+['verify-durable.py','--indices',','.join(ids)])
