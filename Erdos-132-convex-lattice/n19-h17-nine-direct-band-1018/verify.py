from pathlib import Path
import json,subprocess,tempfile,shutil,os,base64,zlib,hashlib
from generate import solve,profilecaps,edge,n
P=Path(__file__).resolve().parent
S=json.loads((P/'summary.json').read_text());assert list(map(int,S))==list(range(5,12))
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
for m in range(5,12):
 Ulist=solve(m);caps=[profilecaps(U)for U in Ulist]
 A={canon(U):c for U,c in zip(Ulist,caps)};J=json.loads(subprocess.check_output(['node',str(P/'graph-only.cjs'),str(m)],text=True))
 assert len(A)==len(J)==S[str(m)]['types']
 for r in J:assert A.pop(canon(r['U']))==r['off']
 assert not A
 with tempfile.TemporaryDirectory(prefix=f'n19-direct-m{m}-')as t:
  T=Path(t);(T/f'graphs{m}').mkdir()
  for f in ['direct.cjs','alternate.cjs']:shutil.copy2(P/f,T/f)
  for i,U in enumerate(Ulist):(T/f'graphs{m}/u{i}.json').write_text(json.dumps(dict(n=n,U=U,D=[],off=caps[i])))
  names=sorted(f'graphs{m}/u{i}.json'for i in range(len(Ulist)))
  def run(engine,names,budget):
   return ''.join(subprocess.check_output(['node','--max-old-space-size=512',engine,*names[j:j+200]],cwd=T,env=dict(os.environ,BUDGET=str(budget)),text=True)for j in range(0,len(names),200))
  initial=run('direct.cjs',names,200);assert initial==saved(f'direct{m}.out')
  rows=[json.loads(x)for x in initial.splitlines()];todo=[r['path']for r in rows if r['closed']<10]
  retries=run('direct.cjs',todo,20000);assert retries==saved(f'retry{m}.out')
  final=[json.loads(x)for x in retries.splitlines()];assert len(final)==len(todo)and all(r['closed']==10 and not r['opens']for r in final)
  alt=run('alternate.cjs',names,20000);assert alt==saved(f'alternate{m}.out')
  altrows=[json.loads(x)for x in alt.splitlines()];assert len(altrows)==len(names)and all(r['closed']==10 and not r['opens']for r in altrows)
  got=dict(types=len(names),initialNodes=sum(r['nodes']for r in rows),retryTypes=len(todo),retryNodes=sum(r['nodes']for r in final),alternateNodes=sum(r['nodes']for r in altrows))
  assert got==S[str(m)]
 print('PASS',m,S[str(m)],flush=True)
print('PASS complete direct mD5..11 band;both traversals and independent censuses')
