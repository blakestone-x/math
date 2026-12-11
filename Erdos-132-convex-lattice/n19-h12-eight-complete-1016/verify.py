import subprocess,os,json,sys,zlib,base64
from pathlib import Path
os.chdir(Path(__file__).resolve().parent)
env=dict(os.environ);env.pop('SECTOR',None);env.pop('BUDGET',None)
import hashlib
P=Path(__file__).resolve().parent
M=json.loads((P/'packed.json').read_text())
raw=zlib.decompress(base64.b64decode(''.join((P/p).read_text().strip()for p in M['parts']),validate=True))
assert hashlib.sha256(raw).hexdigest()==M['sha256']
D=json.loads(raw);acc='--accelerated' in sys.argv
mode='combined' if acc else 'pure'
if acc:subprocess.run(['c++','-std=c++17','-O3','-shared','-fPIC','allfast.cpp','-o','allfast.node'],check=True)
for m in range(6,13):
 if '--terminals-only' not in sys.argv:
  if '--recorded-ledgers' in sys.argv:s=Path(('m' if acc else 'pure-')+str(m)+'.out').read_text()
  else:s=subprocess.check_output(['node',mode+'.cjs','1','0',str(m)],env=env,text=True)
  assert s==D['ledger'][str(m)]
 for i,r in enumerate(D['retries'][str(m)]):
  out=subprocess.check_output(['node','labels-'+mode+'.cjs',str(m)],input=json.dumps(r['r']),text=True,env=env)
  assert json.loads(out)==r,(m,i)
  assert out==json.dumps(r,separators=(',',':'))+'\n',(m,i,'canonical output bytes')
 print('PASS',mode,'diameter count',m,len(D['retries'][str(m)]),'complete word-collecting retries',flush=True)
for script in ['independent','words','saturation']:
 assert subprocess.check_output([sys.executable,script+'.py'],text=True)==Path(script+'.txt').read_text()
print('PASS terminal-only audit' if '--terminals-only' in sys.argv else 'PASS n19 h12 exact eight-distance exclusion: complete ledgers and all terminal proofs.')
