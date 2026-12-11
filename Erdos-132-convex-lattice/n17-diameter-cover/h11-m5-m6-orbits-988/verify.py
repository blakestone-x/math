import os,sys
from pathlib import Path
from subprocess import check_output,run
import base64,json,zlib,hashlib,tempfile
P=Path(__file__).resolve().parent
ENGINE=P.parent/'h11-seven-diameters-complete-986'
R=json.loads((P/'records.json').read_text())
def parse(s):
 a,b=s.splitlines()
 assert a.startswith('ledger ') and b.startswith('openzip ')
 return json.loads(a[7:]),json.loads(zlib.decompress(base64.b64decode(b[8:]),-15))
with tempfile.TemporaryDirectory() as TD:
 T=Path(TD)
 for name,want in R['sha256'].items():
  b=(ENGINE/name).read_bytes(); assert hashlib.sha256(b).hexdigest()==want,name
  (T/name).write_bytes(b)
 if '--replay' in sys.argv:
  run(['c++','-std=c++17','-O3','-shared','-fPIC','allfast.cpp','-o','allfast.node'],cwd=T,check=True)
 for z in R['shards']:
  m,K,J,S=z['m'],z['K'],z['J'],z['sector']; s=z['ledger']
  a,Q=parse(s)
  assert (a['K'],a['J'],a['remaining'])==(K,J,len(Q))
  h=a['h'][S]; c=a['stats'][S]; assert h[0]==h[1]+len(Q)==c[-1]
  assert c[1:3]==z['count']
  if '--replay' in sys.argv:
   s2=check_output(['node','combined.cjs',str(K),str(J),str(m)],cwd=T,env={**os.environ,'SECTOR':S},text=True)
   assert parse(s2)==(a,Q)
  assert len(Q)==len(z['retries'])
  v=0;w=0
  for x,r in zip(Q,z['retries']):
   assert r['r']==x and len(r['chambers'])==10 and all(c for c,t in r['chambers'])
   assert r['leafCount']==0 and r['labels']==[]
   v+=sum(t for c,t in r['chambers']);w=max(w,max(t for c,t in r['chambers']))
   if '--replay' in sys.argv:
    r2=json.loads(check_output(['node','labels-combined.cjs',str(m)],cwd=T,text=True,input=json.dumps(x)))
    assert r2==r
  print(m,S,K,J,c[1],c[2],h[0],h[1],len(Q),v,w)
