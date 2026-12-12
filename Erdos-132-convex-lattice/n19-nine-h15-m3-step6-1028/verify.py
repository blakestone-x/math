from pathlib import Path
from itertools import combinations,islice
import json,tempfile,subprocess,shutil
from streamgen import solve,iterfullmasks,edge,n
P=Path(__file__).resolve().parent;assert n==15

def canon(u):return min(tuple(sorted(edge(a+s*x,a+s*y)for x,y in u))for a in range(n)for s in[-1,1])
def selected(u):
 A=[a for e in u for a in e]
 return len(set(A))==6 and all((a+1)%n not in A for a in A)and any(min((b-a)%n,(a-b)%n)==6 for a,b in u)
raw=0;allshapes=set()
for A in combinations(range(n),6):
 if any((a+1)%n in A for a in A):continue
 raw+=1;allshapes.add(canon([edge(A[j],A[j+3])for j in range(3)]))
assert raw==140 and len(allshapes)==7
shapes={u for u in allshapes if selected(u)};assert len(shapes)==4
U=solve(3);assert len(U)==123
ids=[i for i,u in enumerate(U)if selected(u)];assert ids==[93,94,98,99]
assert {canon(U[i])for i in ids}==shapes
J=json.loads(subprocess.check_output(['node',str(P/'independent.cjs'),'3'],text=True));assert J==json.loads((P/'independent.json').read_text())
counts={canon(r['U']):r['count']for r in J};assert set(counts)==shapes and all(r['off']==4 for r in J)
recorded=json.loads((P/'grouped.json').read_text());assert len(recorded)==22
rows=[];residual=[];pairs=list(combinations(range(n),2))
with tempfile.TemporaryDirectory(prefix='h15m3step6-')as tmp:
 T=Path(tmp)
 for f in ['rank-masks.cjs','rank-terminal.cjs','rank-terminal-alternate.cjs']:shutil.copy2(P/f,T/f)
 for i in ids:
  it=iterfullmasks(U[i],16);seen=0;j=0
  while True:
   block=list(islice(it,20000))
   if not block:break
   name=f'u{i}-s{j}.json';out=subprocess.check_output(['node','rank-masks.cjs',name],cwd=T,input=json.dumps(dict(n=n,U=U[i],D=block)),text=True)
   res=json.loads((T/(name+'.open')).read_text());(T/(name+'.open')).unlink();seen+=len(block)
   row=dict(index=i,shard=j,U=[list(e)for e in U[i]],masks=len(block),out=out,residual=res);assert row==recorded[len(rows)];rows.append(row)
   if res:residual.append(row)
   j+=1
  assert seen==counts[canon(U[i])]
 assert len(rows)==22 and sum(r['masks']for r in rows)==418654
 assert len(residual)==1 and [r['c']for r in residual[0]['residual']]==[2,3]
 rr=residual[0];assert len({tuple(r['D'])for r in rr['residual']})==1
 inp=dict(n=n,U=rr['U'],D=[list(pairs[k])for k in rr['residual'][0]['D']],off=4)
 assert inp==json.loads((P/'terminal.json').read_text());(T/'terminal.json').write_text(json.dumps(inp))
 for src,dst in [('rank-terminal.cjs','terminal.txt'),('rank-terminal-alternate.cjs','alternate.txt')]:
  out=subprocess.check_output(['node',src,'terminal.json'],cwd=T,text=True);r=json.loads(out)
  assert r['closed']==10 and r['nodes']==46 and r['opens']==[]
  assert out==(P/dst).read_text()
print('PASS h15mD3 separated matching with step6:140endpoint sets;7separated shapes;4selected;418654full masks in22chunks≤20000;one terminal closes all10chambers in46visits in both unbudgeted orders.')
