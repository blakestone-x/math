import subprocess,os,json,sys,zlib,base64
from pathlib import Path
from receipts import receipts
os.chdir(Path(__file__).resolve().parent)
env=dict(os.environ);env.pop('SECTOR',None);env.pop('BUDGET',None)
acc='--accelerated' in sys.argv
mode='combined' if acc else 'pure'
if acc:subprocess.run(['c++','-std=c++17','-O3','-shared','-fPIC','allfast.cpp','-o','allfast.node'],check=True)
for m in range(5,13):
 s=Path(f'm{m}.out').read_text()
 assert subprocess.check_output(['node',mode+'.cjs','1','0',str(m)],env=env,text=True)==s
 Q=json.loads(zlib.decompress(base64.b64decode(s.splitlines()[1][8:]),-15))
 R=receipts(m); assert set(R)==set(range(len(Q)))
 for i,r in enumerate(Q):
  assert json.loads(subprocess.check_output(['node','labels-'+mode+'.cjs',str(m)],input=json.dumps(r),text=True,env=env))==R[i]
 print('PASS',mode,'diameter count',m,len(Q),'exhaustive retries',flush=True)
for script in ['audit','word-proof','saturation','exceptional-ideal']:
 assert subprocess.check_output([sys.executable,script+'.py'],text=True)==Path(script+'.out').read_text()
print('PASS n18 h12 exactly-eight: all rank words excluded by exact geometry and algebra')
