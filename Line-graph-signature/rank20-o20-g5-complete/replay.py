import hashlib,json,resource,subprocess
from pathlib import Path
def caps():
 resource.setrlimit(resource.RLIMIT_CPU,(45,46))
 resource.setrlimit(resource.RLIMIT_AS,(180<<20,180<<20))
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
for j,lo,hi,n,pin in json.loads(Path('plan.json').read_text())['selectors']:
 key=f'clean-{j}'; f=f'scope-{key}.txt'; b=f'endpoints-{key}.bin'
 assert sha(f)==pin
 obs=[]
 for cmd in ('verify','audit'):
  x=subprocess.run([f'./{cmd}',key,str(lo),str(hi),str(n)],capture_output=True,timeout=55,preexec_fn=caps)
  temp=Path(f'{cmd}-{key}.partial');temp.write_bytes(x.stdout);temp.rename(f'{cmd}-{key}.txt')
  if x.returncode!=0:raise RuntimeError((j,cmd,x.returncode,x.stdout.decode(),x.stderr.decode()))
  obs.append(x.stdout.decode().strip())
 assert Path(b).stat().st_size==8*n
 r=[j,n,sha(f),sha(b),*obs]; Path(b).unlink(); print(json.dumps(r,separators=(',',':')),flush=True)
