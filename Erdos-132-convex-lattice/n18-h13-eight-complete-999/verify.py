import subprocess,os,json,sys,zlib,base64
from pathlib import Path
os.chdir(Path(__file__).resolve().parent)
env=dict(os.environ);env.pop('SECTOR',None);env.pop('BUDGET',None)
acc='--accelerated' in sys.argv
mode='combined' if acc else 'pure'
R={m:json.loads(Path(f"retries-{m}.json").read_text()) for m in range(5,14) if Path(f"retries-{m}.json").exists()}
if acc:subprocess.run(['c++','-std=c++17','-O3','-shared','-fPIC','allfast.cpp','-o','allfast.node'],check=True)
for m in range(5,14):
 s=Path(f'm{m}.out').read_text()
 assert subprocess.check_output(['node',mode+'.cjs','1','0',str(m)],env=env,text=True)==s
 Q=json.loads(zlib.decompress(base64.b64decode(s.splitlines()[1][8:]),-15))
 for i,r in enumerate(Q):
  assert json.loads(subprocess.check_output(['node','labels-'+mode+'.cjs',str(m)],input=json.dumps(r),text=True,env=env))==R[m][i]
for script,expected in [('audit.py','audit.out'),('word-proof.py','word-proof.out'),('saturation.py','saturation.out')]:
 assert subprocess.check_output([sys.executable,script],text=True)==Path(expected).read_text()
print('PASS n18 h13 exactly-eight: full rank search and exact circle saturation')
