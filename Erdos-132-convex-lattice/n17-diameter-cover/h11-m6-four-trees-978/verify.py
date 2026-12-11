import base64,json,os,subprocess,sys,zlib
from pathlib import Path
acc='--accelerated' in sys.argv
if acc:
 subprocess.run(['c++','-std=c++17','-O3','-shared','-fPIC','allfast.cpp','-o','allfast.node'],check=True)
inp=subprocess.check_output([sys.executable,'input.py','6'],text=True)
assert inp==Path('input6.out').read_text()
ref=next(s for s in inp.splitlines() if s.startswith('f4 '))
T=[0]*6
def read(s):
 a,b=s.strip().splitlines()
 assert a.startswith('ledger ') and b.startswith('openzip ')
 return json.loads(a[7:]),json.loads(zlib.decompress(base64.b64decode(b[8:]),-15))
for j in range(2):
 w=subprocess.check_output(['node','combined.cjs' if acc else 'pure.cjs','2',str(j),'6'],env={**os.environ,'SECTOR':'f4'},text=True)
 a,b=read(w);assert (a,b)==read(Path(f'f4-j{j}.out').read_text())
 assert (a['K'],a['J'])==(2,j)
 assert b==[] and a['remaining']==0
 p=a['stats']['f4'];q=a['h']['f4']
 assert q[0]==q[1]
 for k,v in enumerate([p[0],p[1],p[2],q[0],q[2],q[3]]):
  T[k]=T[k]+v if k<5 else max(T[k],v)
 assert q[3]<8192
assert T==[27,27,11950,4681,7990736,6630]
assert json.loads(ref[3:])==[27,29696,11950]
print('Verified four-tree sector:', T)
