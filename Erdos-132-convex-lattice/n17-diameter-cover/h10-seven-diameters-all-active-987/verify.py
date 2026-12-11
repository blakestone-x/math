import os,sys,subprocess,json,zlib,base64
from pathlib import Path
acc='--accelerated' in sys.argv
if acc:subprocess.run(['c++','-std=c++17','-O3','-shared','-fPIC','allfast.cpp','-o','allfast.node'],check=True)
def run(*args,**kw):return subprocess.check_output(args,text=True,**kw)
s=run(sys.executable,'input.py','7');assert s==Path('input.out').read_text()
assert 'f3 [18, 3456, 2064]' in s.splitlines()
def decode(s):
 a,b=s.strip().splitlines()
 assert a.startswith('ledger ') and b.startswith('openzip ')
 return json.loads(a[7:]),json.loads(zlib.decompress(base64.b64decode(b[8:]),-15))
C=[];W=[];leaf=0;retryvisits=0;retrymax=0
for j in range(4):
 x=decode(run('node','fast.cjs' if acc else 'rank.cjs','4',str(j),'7',env={**os.environ,'SECTOR':'f3'}))
 assert x==decode(Path(f'f3-{j}.out').read_text())
 a,b=x;assert (a['K'],a['J'])==(4,j) and a['remaining']==len(b)
 s=a['stats'].get('f3',[0]*8);h=a['h'].get('f3',[0]*4)
 assert h[0]==h[1]+len(b)
 C.append([s[1],s[2],*h[:3]])
 for k,r in enumerate(b):
  x=json.loads(run('node','labels-combined.cjs' if acc else 'labels-pure.cjs','7',input=json.dumps(r)))
  assert x==json.loads(Path(f'retry-{j}-{k}.out').read_text())
  assert all(a[0] for a in x['chambers'])
  W.extend(x['labels']);leaf+=x['leafCount'];retryvisits+=sum(t for c,t in x['chambers']);retrymax=max(retrymax,max(t for c,t in x['chambers']))
assert (retryvisits,retrymax)==(357417,15479)
assert list(map(sum,zip(*C)))==[18,2064,1858,1847,18104996]
assert (retryvisits,retrymax)==(357417,15479)
W=sorted(set(tuple(x) for x in W));assert W==[tuple(x) for x in json.loads(Path('words.json').read_text())] and len(W)==2 and leaf==7
g='10 2\n'+'\n'.join(' '.join(map(str,w)) for w in W)+'\n'
assert g==Path('active.in').read_text()
subprocess.run(['c++','-std=c++17','-O3','gram-pivot.cpp','-o','gram-pivot'],check=True)
o=run('./gram-pivot','0','1009','1',input=g);assert o==Path('active.pivots').read_text()
assert [list(map(int,l.split()[:3])) for l in o.splitlines()]==[[0,119,120],[1,120,120]]
x={'labels':[list(W[0])],'chambers':[]};assert x==json.loads(Path('collapsed.json').read_text())
o=json.loads(run(sys.executable,'saturated.py',input=json.dumps(x)));assert o==json.loads(Path('collapsed.out').read_text())
assert o==[{'degenerate':[[0,0,0,1,0,0,0,0]],'dimension':1,'rank':119,'minorRows':383,'closed':True}]
print('Verified entire all-active h10,m7 case:18 admitted types;2064 masks;11 complete retries;one full Gram and one collapsed-kernel obstruction.')
subprocess.run([sys.executable,'reconcile.py'],check=True)
