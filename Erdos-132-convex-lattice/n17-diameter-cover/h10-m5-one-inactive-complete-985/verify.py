import os,sys,subprocess,json,zlib,base64
from pathlib import Path
acc='--accelerated' in sys.argv
if acc:subprocess.run(['c++','-std=c++17','-O3','-shared','-fPIC','allfast.cpp','-o','allfast.node'],check=True)
def run(*args,**kw):return subprocess.check_output(args,text=True,**kw)
s=run(sys.executable,'input.py','5');assert s==Path('input.out').read_text()
assert 'f4 [5, 4608, 3774]' in s.splitlines()
def decode(s):
 a,b=s.strip().splitlines()
 assert a.startswith('ledger ') and b.startswith('openzip ')
 return json.loads(a[7:]),json.loads(zlib.decompress(base64.b64decode(b[8:]),-15))
C=[];W=[]
P=json.loads(Path('retries.json').read_text())
for j in range(2):
 x=decode(run('node','fast.cjs' if acc else 'rank.cjs','2',str(j),'5',env={**os.environ,'SECTOR':'f4'}))
 assert x==decode(Path(f'f4-{j}.out').read_text())
 a,b=x;assert (a['K'],a['J'])==(2,j) and a['remaining']==len(b)
 s=a['stats']['f4'];h=a['h']['f4']; assert h[0]==h[1]+len(b)
 C.append([s[1],s[2],*h[:3],len(b)])
 q=P[str(j)]; assert [v['r'] for v in q]==b
 for r,expected in zip(b,q):
  z=json.loads(run('node','labels-combined.cjs' if acc else 'labels-pure.cjs','5',input=json.dumps(r)))
  assert z==expected and all(x[0] for x in z['chambers'])
  W.extend(z['labels'])
assert list(map(sum,zip(*C)))==[5,3774,3287,3183,22400214,104] and len(W)==1
subprocess.run(['c++','-std=c++17','-O3','gram-pivot.cpp','-o','gram-pivot'],check=True)
o=run('./gram-pivot','0','1009','1',input='10 1\n'+' '.join(map(str,W[0]))+'\n')
assert o.split()[:3]==['0','120','120']
print('Verified the whole one-inactive five-diameter sector.')
