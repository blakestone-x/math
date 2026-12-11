"""Verify every raw-index shard, with a separate independent mask-set audit."""
import json,zlib,base64,os,subprocess,sys
from pathlib import Path
os.chdir(Path(__file__).resolve().parent)
subprocess.run([sys.executable,'audit.py'],check=True)
acc='--accelerated' in sys.argv
if acc:subprocess.run(['c++','-std=c++17','-O3','-shared','-fPIC','allfast.cpp','-o','allfast.node'],check=True)
env=dict(os.environ);env.pop('SECTOR',None)
sum3=[0,0,0]
for j in range(4):
 out=subprocess.check_output(['node','combined.cjs' if acc else 'pure.cjs','4',str(j),'7'],env=env,text=True)
 assert out==Path(f'm7-{j}.out').read_text()==Path(f'pure-{j}.out').read_text()
 one,two=out.splitlines()
 assert one.startswith('ledger ') and two.startswith('openzip ')
 a=json.loads(one[7:]); assert (a['K'],a['J'],a['remaining'])==(4,j,0) and not a['h']
 assert json.loads(zlib.decompress(base64.b64decode(two[8:]),-15))==[]
 assert all(v[4:]==[0,0,0,0] for v in a['stats'].values())
 sums=[sum(v[i] for v in a['stats'].values()) for i in [1,2,3]]
 print(j,*sums)
 sum3=[i+j for i,j in zip(sum3,sums)]
assert sum3==[531,56799,5230]
print('PASS h15 m7: all 531 orbits covered, all 56,799 masks rejected, zero terminal rows')
