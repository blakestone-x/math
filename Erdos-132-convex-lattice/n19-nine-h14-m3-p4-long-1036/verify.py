from pathlib import Path
import tempfile,subprocess,json,itertools,os,gzip,collections
from generate import solve,fullmasks,edge,n
P=Path(__file__).resolve().parent;assert n==14
U=solve(3);assert len(U)==182
def isp4(u):return sorted(collections.Counter(a for e in u for a in e).values())==[1,1,2,2]
def span(e):return min((e[0]-e[1])%n,(e[1]-e[0])%n)
ids=[i for i,u in enumerate(U)if isp4(u)and min(map(span,u))>=6];assert ids==[130,145,146,148]
def canon(u):return min(tuple(sorted(edge(a+s*x,a+s*y)for x,y in u))for a in range(n)for s in[-1,1])
import base64,hashlib
PACK=json.loads((P/'packed.json').read_text())
RAW=base64.b64decode(''.join((P/part).read_text().strip() for part in PACK['parts']),validate=True)
assert hashlib.sha256(RAW).hexdigest()==PACK['sha256']
def read(f):
 r=PACK['entries'][f+'.gz']
 data=RAW[r['offset']:r['offset']+r['size']]
 assert len(data)==r['size'] and hashlib.sha256(data).hexdigest()==r['sha256']
 return gzip.decompress(data).decode()
J=json.loads(subprocess.check_output(['node',str(P/'independent.cjs'),'3'],text=True));assert J==json.loads((P/'independent.json').read_text())
C={canon(r['U']):r['count']for r in J};assert len(C)==20 and all(r['off']==8 for r in J)
summary=[]
with tempfile.TemporaryDirectory(prefix='h14-m3-p4-long-')as t:
 T=Path(t);pairs=list(itertools.combinations(range(n),2))
 for i in ids:
  D=fullmasks(U[i],12);assert len(D)==C[canon(U[i])]
  R=json.loads(read(f'u{i}-grouped.json'));assert len(R)==(len(D)+9999)//10000;terminal=set()
  for j,ex in enumerate(R):
   name=f'u{i}-part{j}';ds=D[10000*j:10000*(j+1)]
   out=subprocess.check_output(['node','--max-old-space-size=512',str(P/'rank-masks.cjs'),name],cwd=T,input=json.dumps(dict(n=n,U=U[i],D=ds)),text=True)
   f=T/(name+'.open');rows=json.loads(f.read_text());f.unlink()
   assert dict(index=i,chunk=j,U=[list(e)for e in U[i]],off=8,masks=len(ds),out=out,residual=rows)==ex
   terminal.update(tuple(sorted(r['D']))for r in rows)
  A=[dict(n=n,U=[list(e)for e in U[i]],D=[list(pairs[k])for k in inds],off=8)for inds in sorted(terminal)]
  assert A==json.loads(read(f'u{i}-terminal-inputs.json'))
  for j,d in enumerate(A):(T/f'u{i}-t{j}.json').write_text(json.dumps(d))
  names=sorted(f'u{i}-t{j}.json'for j in range(len(A)))
  row=dict(index=i,masks=len(D),visits=sum(int(r['out'].split('group visits ')[1].split()[0])for r in R),residuals=sum(len(r['residual'])for r in R),terminals=len(A))
  for src,kind in [('rank-terminal.cjs','forward'),('rank-terminal-alternate.cjs','reverse')]:
   def run(names,budget):return subprocess.check_output(['node','--max-old-space-size=512',str(P/src),*names],cwd=T,env=dict(os.environ,BUDGET=str(budget)),text=True)if names else''
   out=run(names,2000);assert out==read(f'u{i}-{kind}.txt');rows=[json.loads(s)for s in out.splitlines()];assert len(rows)==len(A)
   todo=[r['path']for r in rows if r['closed']<10]
   assert all(r['closed']+len(r['opens'])==10 for r in rows)
   retry=run(todo,20000);assert retry==read(f'u{i}-retry-{kind}.txt');rr=[json.loads(s)for s in retry.splitlines()]
   assert [r['path']for r in rr]==todo and all(r['closed']==10 and r['opens']==[]for r in rr)
   row[kind+'cutoffs']=len(todo);row[kind+'retry']=sum(r['nodes']for r in rr)
   row[kind]=sum(r['nodes']for r in rows)
  for f in names:(T/f).unlink()
  summary.append(row);print(row,flush=True)
 assert summary==json.loads((P/'summary.json').read_text())
assert sum(r['masks']for r in summary)==101584
print('PASS all4 longer-step P4 types; every full mask and terminal chamber completed in both traversal orders, exact frozen receipts matched.')
