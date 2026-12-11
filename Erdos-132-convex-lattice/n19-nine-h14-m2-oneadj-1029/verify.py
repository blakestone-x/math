from pathlib import Path
import tempfile,subprocess,json,itertools,os,gzip
from generate import solve,fullmasks,edge,n
P=Path(__file__).resolve().parent
import base64,hashlib
BLOBS=json.loads((P/'packed.json').read_text())
def saved(n):
 r=BLOBS[n]
 data=base64.b64decode((P/r['part']).read_text().strip(),validate=True)
 assert len(data)==r['size'] and hashlib.sha256(data).hexdigest()==r['sha256']
 return data
assert n==14
U=solve(2);assert len(U)==27
ids=[i for i,u in enumerate(U)if len(A:={a for e in u for a in e})==4 and sum((a+1)%n in A for a in A)==1];assert ids==[5,6,7,8,17,18]
def canon(u):return min(tuple(sorted(edge(a+s*x,a+s*y)for x,y in u))for a in range(n)for s in[-1,1])
J=json.loads(subprocess.check_output(['node',str(P/'independent.cjs'),'2'],text=True));assert J==json.loads((P/'independent.json').read_text())
C={canon(r['U']):r['count']for r in J};assert len(C)==6 and all(r['off']==6 for r in J)
R=json.loads(gzip.decompress(saved('grouped.json.gz')).decode());assert len(R)==6
with tempfile.TemporaryDirectory(prefix='h14-m2-oneadj-')as t:
 T=Path(t);(T/'terminals').mkdir();term=[];pairs=list(itertools.combinations(range(n),2))
 for i,ex in zip(ids,R):
  D=fullmasks(U[i],14);assert len(D)==C[canon(U[i])]
  name=f'u{i}';out=subprocess.check_output(['node','--max-old-space-size=512',str(P/'rank-masks.cjs'),name],cwd=T,input=json.dumps(dict(n=n,U=U[i],D=D)),text=True)
  rows=json.loads((T/(name+'.open')).read_text());assert dict(index=i,U=[list(e)for e in U[i]],off=6,masks=len(D),out=out,residual=rows)==ex
  for j,inds in enumerate(sorted({tuple(sorted(r['D']))for r in rows})):
   data=dict(n=n,U=[list(e)for e in U[i]],D=[list(pairs[k])for k in inds],off=6);f=f'terminals/u{i}-mask{j}.json';term.append([f,data]);(T/f).write_text(json.dumps(data))
 assert term==json.loads(gzip.decompress(saved('terminal-inputs.json.gz')).decode())and len(term)==589
 assert sum(r['masks']for r in R)==141558 and sum(len(r['residual'])for r in R)==1172
 assert sum(int(r['out'].split('group visits ')[1].split()[0])for r in R)==121620
 for src,dst in [('rank-terminal.cjs','terminal.txt'),('rank-terminal-alternate.cjs','alternate.txt')]:
  out=subprocess.check_output(['node','--max-old-space-size=512',str(P/src),*sorted(f for f,d in term)],cwd=T,env=dict(os.environ,BUDGET='2000'),text=True)
  assert out==gzip.decompress(saved(dst+'.gz')).decode();rows=[json.loads(s)for s in out.splitlines()]
  assert len(rows)==589 and all(r['closed']==10 and not r['opens']for r in rows)
  assert sum(r['nodes']for r in rows)==138842
  print(dst,'visits',sum(r['nodes']for r in rows))
print('PASS h14 two-diameter one-adjacency:6 types;141558 masks;121620 grouped visits;1172 residual rows;589 terminals;all5890 chambers closed in138842 visits bothorders;other3 contact types not claimed.')
