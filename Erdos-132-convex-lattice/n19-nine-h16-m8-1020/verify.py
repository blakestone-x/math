from pathlib import Path
import json,subprocess,tempfile,shutil,os,base64,zlib,hashlib
from generate import solve,profilecaps,edge,n
P=Path(__file__).resolve().parent
S=json.loads((P/'summary.json').read_text());assert S=={'8':{'types':12809,'initialNodes':326596,'retryTypes':87,'retryNodes':79411,'alternateNodes':364010}}
def canon(U):return min(tuple(sorted(edge(a+s*x,a+s*y)for x,y in U))for a in range(n)for s in [-1,1])
M=json.loads((P/'packed.json').read_text())
raw=zlib.decompress(base64.b64decode(''.join((P/p).read_text().strip()for p in M['parts']),validate=True))
assert hashlib.sha256(raw).hexdigest()==M['sha256']
BLOBS=json.loads(raw)
def saved(name):
 h=M['files'][name]
 b=zlib.decompress(base64.b64decode(BLOBS[h],validate=True))
 assert hashlib.sha256(b).hexdigest()==h
 return b.decode()
U=solve(8);caps=[profilecaps(u)for u in U];A={canon(u):c for u,c in zip(U,caps)}
J=json.loads(subprocess.check_output(['node','--max-old-space-size=512',str(P/'graph-only.cjs'),'8'],text=True));assert len(A)==len(J)==12809
for r in J:assert A.pop(canon(r['U']))==r['off']
assert not A;del A,J
outputs={k:[]for k in ['direct','retry','alternate']}
with tempfile.TemporaryDirectory(prefix='n19-h16-m8-stream-')as t:
 T=Path(t);(T/'graphs8').mkdir()
 for f in ['direct.cjs','alternate.cjs']:shutil.copy2(P/f,T/f)
 order=sorted(range(len(U)),key=lambda i:f'u{i}.json')
 for j in range(0,len(order),200):
  ids=order[j:j+200];names=[f'graphs8/u{i}.json'for i in ids]
  for i,name in zip(ids,names):(T/name).write_text(json.dumps(dict(n=n,U=U[i],D=[],off=caps[i])))
  def run(engine,names,budget):
   if not names:return ''
   return subprocess.check_output(['node','--max-old-space-size=512',engine,*names],cwd=T,env=dict(os.environ,BUDGET=str(budget)),text=True)
  text=run('direct.cjs',names,200);outputs['direct'].append(text)
  rows=[json.loads(x)for x in text.splitlines()];assert len(rows)==len(names)
  outputs['retry'].append(run('direct.cjs',[r['path']for r in rows if r['closed']<10],20000))
  outputs['alternate'].append(run('alternate.cjs',names,20000))
  for name in names:(T/name).unlink()
for kind,pieces in outputs.items():assert ''.join(pieces)==saved(f'{kind}8.out')
subprocess.run(['python3',str(P/'receipt-check.py')],check=True)
print('PASS full streamed mD8 regeneration:12809 graph/cap crosswalks;both exact rank traversals;maximum200 temporary graph inputs')
