from concurrent.futures import ThreadPoolExecutor
import hashlib,json,re,subprocess,sys
from pathlib import Path
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
assert sha(Path('census.txt'))=='62f7fe8969c8b2859528f53332b8cfde4ce856fdcb61bd459c5fa08fa093744f'
def exec_isolated(cmd,path,limit,space):
 r=subprocess.run(['bash','-c',f'ulimit -Sv {space} -t {limit}; exec timeout -k 1 {limit+5} "$@"','bounded',*cmd],
                  capture_output=True,timeout=limit+7)
 partial=path.with_suffix('.partial');partial.write_bytes(r.stdout);partial.replace(path)
 if r.returncode:
  path.with_suffix('.failed').write_bytes(r.stderr+r.stdout)
  raise RuntimeError((cmd,r.returncode))
 return r.stdout.decode().strip()
data=Path('run-data');data.mkdir(exist_ok=True)
def trial(j):
 result=data/f'{j:03}.ndjson'
 if result.exists():
  z=json.loads(result.read_text());assert z[0]==j;return z
 if j in (0,192,384) and Path(f'cert{j}.txt').is_file():
  p=Path(f'cert{j}.txt');yes=Path(f'r{j}.txt').read_text().strip();audit=Path(f'a{j}.txt').read_text().strip()
  assert yes.startswith(f'seed {j} raw=13884156 covered=13884156') and audit.startswith(f'Independent universal endpoint-forest audit, seed {j},')
 else:
  p=data/f'cube-{j:03}.txt'
  yes=exec_isolated(['./cubes','census.txt',str(j),str(p)],data/f'verify-{j:03}.txt',45,215000)
  m=re.search(r'cubes=(\d+)',yes);assert m
  audit=exec_isolated(['./audit',str(j),str(p),m.group(1)],data/f'audit-{j:03}.txt',40,180000)
 assert '13884156' in yes and '13884156 claimed distinct masks' in audit
 z=[j,sha(p),yes,audit];t=result.with_suffix('.partial');t.write_text(json.dumps(z,separators=(',',':'))+'\n');t.replace(result)
 if j not in (0,192,384):p.unlink()
 return z
with ThreadPoolExecutor(max_workers=int(sys.argv[1])) as pool:
 for result in pool.map(trial,range(385)):print(json.dumps(result,separators=(',',':')),flush=True)
