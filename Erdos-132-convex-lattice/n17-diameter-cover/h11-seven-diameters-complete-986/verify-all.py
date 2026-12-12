import sys,os,subprocess,json,zlib,base64
from pathlib import Path
m='7';acc='--accelerated' in sys.argv
if acc:subprocess.run(['c++','-std=c++17','-O3','-shared','-fPIC','allfast.cpp','-o','allfast.node'],check=True)
def run(*args,**kw):return subprocess.check_output(args,text=True,**kw)
D=json.loads(run(sys.executable,'audit-shard-input.py',m))
P=json.loads(Path('receipt.json').read_text())
assert [[j,n,u] for k,j,n,u in D if k==1]==P['den']
assert set(P['raw'])=={f'f1-{j}' for j in range(8)}
def read(s):
 a,b=s.strip().splitlines();assert a.startswith('ledger ') and b.startswith('openzip ')
 return json.loads(a[7:]),json.loads(zlib.decompress(base64.b64decode(b[8:]),-15))
C=[];R=[];W={};v=0;mx=0;leaves=0
AU=json.loads(Path('gram-replay.json').read_text())
for j in range(8):
 k=f'f1-{j}';a,b=read(P['raw'][k]);n=a['K']
 assert (n,a['J'])==(8,j)
 assert (a,b)==read(run('node','combined.cjs' if acc else 'pure.cjs','8',str(j),m,env={**os.environ,'SECTOR':'f1'}))
 s=a['stats']['f1'];h=a['h']['f1'];assert [j,*s[1:3]]==P['den'][j]
 assert h[0]==h[1]+len(b) and a['remaining']==len(b)
 C.append([s[1],s[2],*h[:3],len(b)])
 ex=P['retry'].get(k,[]);assert b==[r['row'] for r in ex]
 for r,ref in zip(b,ex):
  z=json.loads(run('node','labels-combined.cjs' if acc else 'labels-pure.cjs',m,input=json.dumps(r)))
  assert z['r']==r and all(z[x]==ref[x] for x in ['chambers','labels','leafCount'])
  assert all(c[0] for c in z['chambers'])
  v+=sum(c[1] for c in z['chambers']);mx=max(mx,*(c[1] for c in z['chambers']));leaves+=z['leafCount']
  for w in z['labels']:W[''.join(map(str,w))]=w
 print(j,C[-1],flush=True)
assert list(map(sum,zip(*C)))==P['totals']==[250,92046,31797,31493,85039181,304]
assert [v,mx,leaves,len(W)]==P['retryStats']==[12104081,67836,49,28]
assert set(W)==set(AU)
Z=json.loads(run(sys.executable,'saturated.py',input=json.dumps({'labels':list(W.values()),'chambers':[]})))
assert dict(zip(W,Z))==AU and all(u['closed'] for u in Z)
print('Verified all 250 one-tree orbits and every exact residual certificate.')
