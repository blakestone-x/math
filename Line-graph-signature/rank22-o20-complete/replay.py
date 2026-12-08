import hashlib,json,resource,re,subprocess,sys
from pathlib import Path
def caps():
 resource.setrlimit(resource.RLIMIT_CPU,(45,46))
 resource.setrlimit(resource.RLIMIT_AS,(210000*1024,210000*1024))
def run(cmd,path):
 if path.exists():raise RuntimeError(f'stale output {path}')
 with path.with_suffix('.raw').open('wb') as f:
  got=subprocess.run(cmd,stdout=f,stderr=subprocess.PIPE,timeout=55,preexec_fn=caps)
 path.with_suffix('.raw').rename(path)
 if got.returncode:raise RuntimeError((cmd,got.returncode,got.stderr.decode(),path.read_text()))
 return path.read_text().strip()
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
for j in range(int(sys.argv[1]),int(sys.argv[2])):
 f=Path(f'cubes-{j}.txt')
 assert not f.exists()
 cert=run(['./cubes',str(j),str(j+1),str(f)],Path(f'verify-{j}.txt'))
 n=int(re.search(r'\bcubes=(\d+)',cert).group(1));assert 'raw=54627300 covered=54627300' in cert
 audit=run(['./audit-cubes',str(j),str(f),str(n)],Path(f'audit-{j}.txt'))
 print(json.dumps([j,sha(f),cert,audit],separators=(',',':')),flush=True)
 f.unlink()
