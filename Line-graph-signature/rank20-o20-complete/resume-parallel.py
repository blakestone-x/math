from concurrent.futures import ThreadPoolExecutor
import hashlib,json,subprocess,sys
from pathlib import Path
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
meta=json.loads(Path('plan.json').read_text())['selectors']
p=Path('sequential-prefix.ndjson')
prefix=[json.loads(x) for x in p.read_text().splitlines()] if p.exists() else []
d=Path('receipts-live');d.mkdir(exist_ok=True)
for rec,item in zip(prefix,meta):
 j,_,_,n,pin=item
 assert rec[:3]==[j,n,pin] and sha(Path(f'scope-clean-{j}.txt'))==pin
def trial(item):
 j,lo,hi,n,pin=item
 key=f'clean-{j}';f=Path(f'scope-{key}.txt');b=Path(f'endpoints-{key}.bin');r=d/f'{j:04}.ndjson'
 assert sha(f)==pin
 if r.exists():
  ans=json.loads(r.read_text());assert ans[:3]==[j,n,pin]
  return ans
 out=[]
 for cmd in ('verify','audit'):
  args=['bash','-c','ulimit -Sv 184320 -t 45; exec timeout -k 1 50 "$@"','proof-shard',f'./{cmd}',key,str(lo),str(hi),str(n)]
  x=subprocess.run(args,capture_output=True,timeout=53)
  dest=Path(f'{cmd}-{key}.txt'); tmp=Path(f'{cmd}-{key}.partial');tmp.write_bytes(x.stdout);tmp.replace(dest)
  if x.returncode:
   (d/f'{j:04}-failure.txt').write_bytes(x.stderr+x.stdout)
   raise RuntimeError((item,cmd,x.returncode))
  out.append(x.stdout.decode().strip())
 assert b.stat().st_size==8*n
 ans=[j,n,pin,sha(b),*out]
 a=r.with_suffix('.partial');a.write_text(json.dumps(ans,separators=(',',':'))+'\n');a.replace(r)
 b.unlink()
 return ans
assert [j for j,*_ in prefix]==list(range(1,len(prefix)+1))
with ThreadPoolExecutor(max_workers=int(sys.argv[1])) as workers:
 for r in prefix:print(json.dumps(r,separators=(',',':')),flush=True)
 for r in workers.map(trial,meta[len(prefix):]):print(json.dumps(r,separators=(',',':')),flush=True)
