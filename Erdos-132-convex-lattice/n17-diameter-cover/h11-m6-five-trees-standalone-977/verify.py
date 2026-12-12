import subprocess,sys,os,json,zlib,base64
from pathlib import Path
acc='--accelerated' in sys.argv
if acc:
 subprocess.run(['c++','-std=c++17','-O3','-shared','-fPIC','allfast.cpp','-o','allfast.node'],check=True)
inp=subprocess.check_output([sys.executable,'rank-input.py','6'],text=True)
assert inp==Path('input.out').read_text()
assert 'f5 1 1024' in inp.splitlines()
def read(s):
 a,b=s.strip().splitlines()
 assert a.startswith('ledger ') and b.startswith('openzip ')
 return json.loads(a[7:]),json.loads(zlib.decompress(base64.b64decode(b[8:]),-15))
a,w=read(subprocess.check_output(['node','combined.cjs' if acc else 'pure.cjs','1','0','6'],env={**os.environ,'SECTOR':'f5'},text=True))
assert (a,w)==read(Path('rank.out').read_text())
assert a['h']['f5']==[616,615,840538,8192] and a['remaining']==len(w)==1
z=json.loads(subprocess.check_output(['node','labels-combined.cjs' if acc else 'labels-pure.cjs','6'],input=json.dumps(w[0]),text=True))
assert z==json.loads(Path('retry.out').read_text())
assert all(c[0] for c in z['chambers']) and z['leafCount']==0 and not z['labels']
print('Verified 1024 unrestricted hull markings and the exact, empty retry.')
