from pathlib import Path
import tempfile,subprocess,json,itertools,os,gzip
from generate import solve,fullmasks,edge,n
P=Path(__file__).resolve().parent;assert n==14
U=solve(3);assert len(U)==182
ids=[i for i,u in enumerate(U)if any(sum(a in e for e in u)==3 for a in {a for e in u for a in e})];assert ids==[1,2,3,28,29,129]
def canon(u):return min(tuple(sorted(edge(a+s*x,a+s*y)for x,y in u))for a in range(n)for s in[-1,1])
import base64,hashlib
BLOBS=json.loads((P/'packed.json').read_text())
def read(f):
 r=BLOBS[f+'.gz']
 data=base64.b64decode((P/r['part']).read_text().strip(),validate=True)
 assert len(data)==r['size'] and hashlib.sha256(data).hexdigest()==r['sha256']
 return gzip.decompress(data).decode()
J=json.loads(subprocess.check_output(['node',str(P/'independent.cjs'),'3'],text=True));assert J==json.loads((P/'independent.json').read_text())
C={canon(r['U']):r['count']for r in J};assert len(C)==6 and all(r['off']==8 for r in J)
R=json.loads(read('grouped.json'));assert len(R)==6
with tempfile.TemporaryDirectory(prefix='h14-m3-stars-')as t:
 T=Path(t);(T/'terminals').mkdir();term=[];pairs=list(itertools.combinations(range(n),2))
 for i,ex in zip(ids,R):
  D=fullmasks(U[i],12);assert len(D)==C[canon(U[i])]
  name=f'u{i}';out=subprocess.check_output(['node','--max-old-space-size=512',str(P/'rank-masks.cjs'),name],cwd=T,input=json.dumps(dict(n=n,U=U[i],D=D)),text=True)
  rows=json.loads((T/(name+'.open')).read_text());assert dict(index=i,U=[list(e)for e in U[i]],off=8,masks=len(D),out=out,residual=rows)==ex
  for j,inds in enumerate(sorted({tuple(sorted(r['D']))for r in rows})):
   data=dict(n=n,U=[list(e)for e in U[i]],D=[list(pairs[k])for k in inds],off=8);f=f'terminals/u{i}-mask{j}.json';term.append([f,data]);(T/f).write_text(json.dumps(data))
 assert term==json.loads(read('terminal-inputs.json'))and len(term)==514
 assert sum(r['masks']for r in R)==11057 and sum(len(r['residual'])for r in R)==1540
 assert sum(int(r['out'].split('group visits ')[1].split()[0])for r in R)==27186
 for src,dst,retry in [('rank-terminal.cjs','terminal.txt','retry.txt'),('rank-terminal-alternate.cjs','alternate.txt','retry-alternate.txt')]:
  def run(names,budget):return subprocess.check_output(['node','--max-old-space-size=512',str(P/src),*names],cwd=T,env=dict(os.environ,BUDGET=str(budget)),text=True)
  out=run(sorted(f for f,d in term),2000);assert out==read(dst);rows=[json.loads(s)for s in out.splitlines()]
  assert len(rows)==514 and sum(r['nodes']for r in rows)==195936
  todo=[r['path']for r in rows if r['closed']<10];assert todo==['terminals/u129-mask179.json']
  out=run(todo,20000);assert out==read(retry);rows=[json.loads(s)for s in out.splitlines()]
  assert len(rows)==1 and rows[0]['closed']==10 and rows[0]['opens']==[] and rows[0]['nodes']==8118
print('PASS h14 three-diameter stars:6 types;11057 masks;27186 grouped visits;1540 residual rows;514 terminal masks;all5140 chambers covered bothorders;one initial cutoff explicitly closed in8118visits eachorder.')
