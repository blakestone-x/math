from pathlib import Path
import json,tempfile,subprocess,gzip,os,itertools
from generate import solve,profilecaps,fullmasks,edge,n
P=Path(__file__).resolve().parent;assert n==14
U=solve(2);assert len(U)==27
ids=[i for i,u in enumerate(U)if len(A:={a for e in u for a in e})==4 and all((a+1)%n not in A for a in A)]
assert ids==[9,10,11,12,13,19,20,21,22,23,25,26]
def canon(u):return min(tuple(sorted(edge(a+s*x,a+s*y)for x,y in u))for a in range(n)for s in[-1,1])
import base64,hashlib
BLOBS=json.loads((P/'packed.json').read_text())
def load(f):
 spec=BLOBS[f+'.gz']
 data=base64.b64decode(''.join((P/part).read_text().strip() for part in spec['parts']),validate=True)
 assert len(data)==spec['size'] and hashlib.sha256(data).hexdigest()==spec['sha256']
 return gzip.decompress(data).decode()
J=json.loads(subprocess.check_output(['node',str(P/'independent.cjs'),'2'],text=True));assert J==json.loads((P/'independent.json').read_text())
C={canon(r['U']):r['count']for r in J};assert len(C)==12 and all(r['off']==5 for r in J)
R=json.loads(load('grouped.json'));assert len(R)==12
with tempfile.TemporaryDirectory(prefix='h14-m2-separated-')as t:
 T=Path(t);(T/'terminals').mkdir();terminal=[];pairs=list(itertools.combinations(range(n),2));output=[]
 for i,expect in zip(ids,R):
  assert profilecaps(U[i])==5
  D=fullmasks(U[i],15);assert len(D)==C[canon(U[i])]
  name=f'u{i}';out=subprocess.check_output(['node','--max-old-space-size=512',str(P/'rank-masks.cjs'),name],cwd=T,input=json.dumps(dict(n=n,U=U[i],D=D)),text=True)
  res=json.loads((T/(name+'.open')).read_text());row=dict(index=i,U=[list(e)for e in U[i]],off=5,masks=len(D),out=out,residual=res);assert row==expect;output.append(out)
  for j,inds in enumerate(sorted({tuple(sorted(r['D']))for r in res})):
   data=dict(n=n,U=[list(e)for e in U[i]],D=[list(pairs[k])for k in inds],off=5);f=f'terminals/u{i}-mask{j}.json';terminal.append([f,data]);(T/f).write_text(json.dumps(data))
  del D
 assert sum(r['masks']for r in R)==362904 and sum(len(r['residual'])for r in R)==6275
 assert sum(int(r['out'].split('group visits ')[1].split()[0])for r in R)==353050
 assert terminal==json.loads(load('terminal-inputs.json'))and len(terminal)==2462
 assert ''.join(output)==(P/'grouped.txt').read_text()
 def run(src,files,budget,receipt):
  text=subprocess.check_output(['node','--max-old-space-size=512',str(P/src),*files],cwd=T,env=dict(os.environ,BUDGET=str(budget)),text=True)
  assert text==load(receipt);return [json.loads(s)for s in text.splitlines()]
 names=sorted(f for f,d in terminal)
 a=run('rank-terminal.cjs',names,200,'terminal-initial.txt');assert len(a)==2462 and sum(r['nodes']for r in a)==390417
 todo=[r['path']for r in a if r['closed']<10];assert len(todo)==269
 b=run('rank-terminal.cjs',todo,2000,'terminal-retry.txt');assert len(b)==269 and sum(r['nodes']for r in b)==324364
 todo=[r['path']for r in b if r['closed']<10];assert todo==['terminals/u25-mask802.json','terminals/u25-mask807.json']
 c=run('rank-terminal.cjs',todo,20000,'terminal-final.txt');assert len(c)==2 and sum(r['nodes']for r in c)==14056
 assert all(r['closed']==10 and not r['opens']for r in c)
 d=run('rank-terminal-alternate.cjs',names,20000,'terminal-alternate.txt');assert sum(r['nodes']for r in d)==547478
 assert len(d)==2462 and all(r['closed']==10 and not r['opens']for r in d)
print('PASS h14mD2 separated:27total types;12selected;362904fullmasks;353050groupvisits;6275residualrows/2462terminalmasks;initial269cutoffs/retry2cutoffs/final0;reverseallclosed. Other15diameter types not claimed.')
