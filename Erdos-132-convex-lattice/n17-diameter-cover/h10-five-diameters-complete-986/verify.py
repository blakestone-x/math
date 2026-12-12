import os,sys,subprocess,json,zlib,base64
from itertools import combinations
from pathlib import Path
acc='--accelerated' in sys.argv
if acc:subprocess.run(['c++','-std=c++17','-O3','-shared','-fPIC','allfast.cpp','-o','allfast.node'],check=True)
def run(*args,**kw):return subprocess.check_output(args,text=True,**kw)
s=run(sys.executable,'input.py','5');assert s==Path('input.out').read_text()
assert 'f5 [1, 1024, 848]' in s.splitlines()
def decode(s):
 a,b=s.strip().splitlines()
 assert a.startswith('ledger ') and b.startswith('openzip ')
 return json.loads(a[7:]),json.loads(zlib.decompress(base64.b64decode(b[8:]),-15))
R=[];T=[]
for j in range(2):
 x=decode(run('node','fast.cjs' if acc else 'rank.cjs','2',str(j),'5',env={**os.environ,'SECTOR':'f5'}))
 assert x==decode(Path(f'f5-{j}.out').read_text())
 a,b=x;assert (a['K'],a['J'])==(2,j) and a['remaining']==len(b)
 s=a['stats'].get('f5',[0]*8);h=a['h'].get('f5',[0]*4)
 assert h[0]==h[1]+len(b)
 T.append([s[1],s[2],*h[:3]])
 R.extend(b)
assert list(map(sum,zip(*T)))==[1,848,848,846,11876194]
assert len(R)==2
W=set();leaves=0;visits=0
for j,r in enumerate(R):
 x=json.loads(run('node','labels-combined.cjs' if acc else 'labels-pure.cjs','5',input=json.dumps(r)))
 assert x==json.loads(Path(f'retry-f5-0-{j}.out').read_text()) and all(z[0] for z in x['chambers'])
 leaves+=x['leafCount']; visits+=sum(z[1] for z in x['chambers']);W.update(map(tuple,x['labels']))
assert (len(W),leaves)==(12,80)
E=list(combinations(range(10),2))
for w in W:
 q=dict(zip(E,w))
 def r(a,b):return q[tuple(sorted([a%10,b%10]))]
 assert len(set(w))==7
 assert all(r(a,b)==r(a+2,b+2) for a,b in E)
 assert all(r(i,i+1)==r(i,i-1)==min(w) for i in range(10))
 assert all(r(i,i+5)==8 for i in range(10))
 D=[i for i in range(2) if r(i,i+4)==7];assert len(D)==1
 B=D[0]
 assert r(B,B+2)>r(1-B,3-B)
 assert {e for e,v in q.items() if v==7}=={tuple(sorted((i,(i+4)%10))) for i in range(B,10,2)}
print('Verified 848 masks,',visits,'retry visits, and the two-pentagon obstruction for all 12 words.')
