from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
import hashlib,json,re,subprocess,sys
home=Path(__file__).resolve().parent
info=home/'blocks'
info.mkdir(exist_ok=True)
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def run(args,cwd):
 cmd=['bash','-c','ulimit -Sv 200000 -t 45; exec timeout -k 1 50 "$@"','bounded',*args]
 r=subprocess.run(cmd,cwd=cwd,capture_output=True,timeout=53)
 if r.returncode:
  (cwd/'FAILED.txt').write_bytes(r.stderr+r.stdout)
  raise RuntimeError(r.returncode)
 return r.stdout
def trial(span):
 lo,hi=span
 d=info/f'{lo:03}-{hi:03}'
 d.mkdir(exist_ok=True)
 p=d/'receipt.ndjson'
 if p.exists():
  a=json.loads(p.read_bytes());assert a[:2]==[lo,hi];return a
 v=run([str(home/'verify'),str(home/'high-seeds.txt'),str(lo),str(hi)],d)
 n=int(re.search(rb'bridgeless_seeds=(\d+)',v).group(1))
 a=run([str(home/'audit'),str(n)],d)
 assert f'{2496144*n} forests'.encode() in a
 f=d/'endpoints.bin';s=d/'bridgeless-seeds.txt'
 assert f.stat().st_size==n*2496144*4 and len(s.read_bytes().splitlines())==n
 z=[lo,hi,n,sha(s),sha(f),v.decode().strip(),a.decode().strip()]
 q=p.with_suffix('.partial');q.write_text(json.dumps(z,separators=(',',':'))+'\n');q.replace(p);f.unlink()
 return z
domain=[(i,min(i+2,49)) for i in range(0,49,2)]
if len(sys.argv)==3 and sys.argv[2]=='pilot':domain=domain[:1]
with ThreadPoolExecutor(max_workers=int(sys.argv[1])) as pool:
 for z in pool.map(trial,domain):print(json.dumps(z,separators=(',',':')),flush=True)
