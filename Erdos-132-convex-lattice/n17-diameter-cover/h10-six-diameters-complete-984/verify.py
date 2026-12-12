import os,sys,subprocess,json,zlib,base64
from pathlib import Path
acc='--accelerated' in sys.argv
if acc:subprocess.run(['c++','-std=c++17','-O3','-shared','-fPIC','allfast.cpp','-o','allfast.node'],check=True)
def run(*args,**kw):return subprocess.check_output(args,text=True,**kw)
s=run(sys.executable,'input.py','6');assert s==Path('input.out').read_text()
assert 'f4 [5, 1536, 1034]' in s.splitlines()
def decode(s):
 a,b=s.strip().splitlines()
 assert a.startswith('ledger ') and b.startswith('openzip ')
 return json.loads(a[7:]),json.loads(zlib.decompress(base64.b64decode(b[8:]),-15))
C=[];R=[]
for j in range(4):
 x=decode(run('node','fast.cjs' if acc else 'rank.cjs','4',str(j),'6',env={**os.environ,'SECTOR':'f4'}))
 assert x==decode(Path(f'f4-{j}.out').read_text())
 a,b=x;assert (a['K'],a['J'])==(4,j) and a['remaining']==len(b)
 s=a['stats'].get('f4',[0]*8);h=a['h'].get('f4',[0]*4)
 assert h[0]==h[1]+len(b)
 C.append([s[1],s[2],*h[:3]])
 R.extend(b)
assert list(map(sum,zip(*C)))==[5,1034,924,922,9162189]
assert len(R)==2
W=[]
for j,r in enumerate(R):
 x=json.loads(run('node','labels-combined.cjs' if acc else 'labels-pure.cjs','6',input=json.dumps(r)))
 assert x==json.loads(Path(f'retry{j}.out').read_text())
 assert all(a[0] for a in x['chambers'])
 W.extend(x['labels'])
assert len(W)==2
g='10 2\n'+'\n'.join(' '.join(map(str,w)) for w in W)+'\n'
assert g==Path('active.in').read_text()
subprocess.run(['c++','-std=c++17','-O3','gram-pivot.cpp','-o','gram-pivot'],check=True)
o=run('./gram-pivot','0','1009','1',input=g)
assert [list(map(int,l.split()[:3])) for l in o.splitlines()]==[[0,120,120],[1,120,120]]
print('Verified the entire all-active six-diameter case: both words have exact full Gram span.')
