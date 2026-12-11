import subprocess,sys,os,json,zlib,base64
from pathlib import Path
acc='--accelerated' in sys.argv
if acc:
 subprocess.run(['c++','-std=c++17','-O3','-shared','-fPIC','allfast.cpp','-o','allfast.node'],check=True)
py=subprocess.check_output([sys.executable,'input.py','6'],text=True)
assert py==Path('input6.out').read_text()
a=next(x for x in py.splitlines() if x.startswith('f5 '))
assert json.loads(a[3:])==[1,1024,386]
def read(raw):
 l,r=raw.strip().splitlines();assert l.startswith('ledger ') and r.startswith('openzip ')
 return json.loads(l[7:]),json.loads(zlib.decompress(base64.b64decode(r[8:]),-15))
v,w=read(subprocess.check_output(['node','combined.cjs' if acc else 'pure.cjs','1','0','6'],text=True,env={**os.environ,'SECTOR':'f5'}))
assert (v,w)==read(Path('f5.out').read_text())
assert w==[] and v['remaining']==0 and v['h']['f5']==[284,284,511390,5533]
print('Verified one five-tree diameter forest, 386 hull marks, and all 284 terminal inputs.')
