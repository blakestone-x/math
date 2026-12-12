import os,sys,subprocess,json,zlib,base64
from pathlib import Path
acc='--accelerated' in sys.argv
receipts='--receipts' in sys.argv
if acc and not receipts:subprocess.run(['c++','-std=c++17','-O3','-shared','-fPIC','allfast.cpp','-o','allfast.node'],check=True)
def run(*args,**kw):return subprocess.check_output(args,text=True,**kw)
subprocess.run([sys.executable,'lens.py','--check'],check=True)
subprocess.run([sys.executable,'count.py','--check'],check=True)
def decode(s):
 a,b=s.strip().splitlines();assert a.startswith('ledger ') and b.startswith('openzip ')
 return json.loads(a[7:]),json.loads(zlib.decompress(base64.b64decode(b[8:]),-15))
C=[];W=[];rs=0;visits=0;maxvisits=0
for j in range(4):
 x=decode(Path(f'f3-{j}.out').read_text())
 if not receipts:assert x==decode(run('node','combined.cjs' if acc else 'pure.cjs','4',str(j),'5',env={**os.environ,'SECTOR':'f3'}))
 a,b=x;assert (a['K'],a['J'])==(4,j) and a['remaining']==len(b)
 s=a['stats'].get('f3',[0]*8);h=a['h'].get('f3',[0]*4);assert h[0]==h[1]+len(b)
 C.append([s[1],s[2],*h[:3]])
 for k,r in enumerate(b):
  x=json.loads(Path(f'retry-{j}-{k}.out').read_text())
  assert x['r']==r and len(x['chambers'])==10
  if not receipts:assert x==json.loads(run('node','labels-combined.cjs' if acc else 'labels-pure.cjs','5',input=json.dumps(r)))
  assert all(a[0] for a in x['chambers'])
  W.extend(x['labels']);assert x['leafCount']==0
  rs+=1;visits+=sum(t for c,t in x['chambers']);maxvisits=max(maxvisits,max(t for c,t in x['chambers']))
summary={'sum':list(map(sum,zip(*C))),'retries':rs,'retryVisits':visits,'retryMax':maxvisits,'words':W}
assert summary==json.loads(Path('summary.json').read_text())
assert summary['sum'][:2]==[65,17462] and not W
print('Verified h11,m5,f3: 52 types excluded analytically; 13 residual types excluded by complete exact rank search.')
