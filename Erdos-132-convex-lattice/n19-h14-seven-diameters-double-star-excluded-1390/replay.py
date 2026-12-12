"""Cold exact rerun. Python >=3.10 and Node. No previous caches used."""
from pathlib import Path
import hashlib,sys,subprocess,tempfile,json,re
P=Path(__file__).resolve().parent
base=Path(sys.argv[1])
def read(p):return p.read_bytes()
def check(b,h):assert hashlib.sha256(b).hexdigest()==h
with tempfile.TemporaryDirectory() as d:
 d=Path(d)
 for line in (P/'DEPENDENCIES.sha256').read_text().splitlines():
  h,f=line.split();b=read(base/f);check(b,h);(d/f).write_bytes(b)
 for f in ('independent.cjs','verify.py'):(d/f).write_bytes(read(P/f))
 # Ensure only the scope selector differs from the published independent enumerator.
 old='if(v.size!==12)return [];'
 new='if(v.size!==8 || [...v].filter(x=>r.U.filter(e=>e.includes(x)).length===4).length!==2)return [];'
 assert (base/'independent.cjs').read_text().replace(old,new)==(d/'independent.cjs').read_text()
 b=subprocess.check_output(['node','independent.cjs','7'],cwd=d);(d/'masks.json').write_bytes(b)
 assert len(json.loads(b))==26 and sum(r['count'] for r in json.loads(b))==826
 out=subprocess.check_output([sys.executable,'-Bu','verify.py','--full'],cwd=d)
 assert out==read(P/'receipt.txt')
 print(out.decode(),end='')
