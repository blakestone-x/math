from pathlib import Path
import json,gzip,tempfile,subprocess,os,itertools
from generate import solve,profilecaps,fullmasks,edge,n
P=Path(__file__).resolve().parent;assert n==14
U=solve(3);assert len(U)==182
ids=[i for i,u in enumerate(U)if len(A:={a for e in u for a in e})==6 and all((a+1)%n not in A for a in A)];assert ids==[174,175,177,181]
def canon(u):return min(tuple(sorted(edge(a+s*x,a+s*y)for x,y in u))for a in range(n)for s in[-1,1])
J=json.loads(subprocess.check_output(['node',str(P/'independent.cjs'),'3'],text=True));assert J==json.loads((P/'independent.json').read_text())
C={canon(r['U']):r['count']for r in J};assert len(C)==4 and all(r['off']==5 for r in J)
import base64,hashlib
BLOBS=json.loads((P/'packed.json').read_text())
def text(i,k):
 r=BLOBS[f'u{i}-{k}.gz']
 data=base64.b64decode(''.join((P/part).read_text().strip() for part in r['parts']),validate=True)
 assert len(data)==r['size'] and hashlib.sha256(data).hexdigest()==r['sha256']
 return gzip.decompress(data).decode()
pairs=list(itertools.combinations(range(n),2))
for i in ids:
 assert profilecaps(U[i])==5
 D=fullmasks(U[i],15);assert len(D)==C[canon(U[i])]
 R=json.loads(text(i,'grouped.json'));assert len(R)==(len(D)+9999)//10000
 with tempfile.TemporaryDirectory(prefix='h14-m3-replay-')as tmp:
  T=Path(tmp);terms=set()
  for j,expect in zip(range(0,len(D),10000),R):
   name=f'u{i}-part{j//10000}';o=subprocess.check_output(['node','--max-old-space-size=512',str(P/'rank-masks.cjs'),name],cwd=T,input=json.dumps(dict(n=n,U=U[i],D=D[j:j+10000])),text=True)
   res=json.loads((T/(name+'.open')).read_text());row=dict(index=i,chunk=j//10000,U=[list(e)for e in U[i]],off=5,masks=len(D[j:j+10000]),out=o,residual=res);assert row==expect;terms.update(tuple(sorted(r['D']))for r in res)
  terminal=[dict(n=n,U=[list(e)for e in U[i]],D=[list(pairs[k])for k in z],off=5)for z in sorted(terms)]
  assert terminal==json.loads(text(i,'terminal-inputs.json'))
  for j,d in enumerate(terminal):(T/f'u{i}-t{j}.json').write_text(json.dumps(d))
  names=sorted(f'u{i}-t{j}.json'for j in range(len(terminal)))
  for src,k,rk in [('rank-terminal.cjs','forward.txt','retry.txt'),('rank-terminal-alternate.cjs','reverse.txt','retryreverse.txt')]:
   def run(files,budget):return subprocess.check_output(['node','--max-old-space-size=512',str(P/src),*files],cwd=T,env=dict(os.environ,BUDGET=str(budget)),text=True)if files else''
   o=run(names,2000);assert o==text(i,k);rows=[json.loads(s)for s in o.splitlines()];todo=[r['path']for r in rows if r['closed']<10]
   if todo:
    o=run(todo,20000);assert o==text(i,rk);rows=[json.loads(s)for s in o.splitlines()];assert all(r['closed']==10 and not r['opens']for r in rows)
 del D
subprocess.run(['python3',str(P/'receipt-check.py')],check=True)
print('PASS full h14 mD3 separated-matching portable replay:all4 types,all mask chunks,all rank traversals and every explicit retry exactly reproduced.')
