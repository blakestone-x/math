from pathlib import Path
from itertools import combinations,islice
import json,tempfile,subprocess,shutil
from streamgen import solve,iterfullmasks,edge,n
P=Path(__file__).resolve().parent;assert n==15

def canon(u):return min(tuple(sorted(edge(a+s*x,a+s*y)for x,y in u))for a in range(n)for s in[-1,1])
def selected(u):
 A={a for e in u for a in e}
 return len(A)==6 and sum((a+1)%n in A for a in A)==1 and all(min((b-a)%n,(a-b)%n)==7 for a,b in u)
raw=0;allshapes=set()
for A in combinations(range(n),6):
 if sum((a+1)%n in A for a in A)!=1:continue
 raw+=1;allshapes.add(canon([edge(A[j],A[j+3])for j in range(3)]))
assert raw==1050 and len(allshapes)==38
shapes={u for u in allshapes if selected(u)};assert len(shapes)==3
def step6count(u):
 A={a for e in u for a in e}
 if len(A)!=6 or sum((a+1)%n in A for a in A)!=1 or any(min((b-a)%n,(a-b)%n)<6 for a,b in u):return None
 return sum(min((b-a)%n,(a-b)%n)==6 for a,b in u)
partition={k:{canon(u)for u in allshapes if step6count(u)==k}for k in range(4)}
assert [len(partition[k])for k in range(4)]==[3,9,6,1]
assert sum(step6count(u)is not None for u in allshapes)==19
assert partition[0]==shapes
U=solve(3);assert len(U)==123
assert all({canon(u)for u in U if step6count(u)==k}==partition[k]for k in partition)
ids=[i for i,u in enumerate(U)if selected(u)];assert ids==[117,118,119]
assert {canon(U[i])for i in ids}==shapes
J=json.loads(subprocess.check_output(['node',str(P/'independent.cjs'),'3'],text=True));assert J==json.loads((P/'independent.json').read_text())
counts={canon(r['U']):r['count']for r in J};assert set(counts)==shapes and all(r['off']==5 for r in J)
recorded=json.loads((P/'grouped.json').read_text());assert len(recorded)==50
rows=[];residual=[];pairs=list(combinations(range(n),2))
with tempfile.TemporaryDirectory(prefix='h15m3all7-')as tmp:
 T=Path(tmp)
 for f in ['rank-masks.cjs','rank-terminal.cjs','rank-terminal-alternate.cjs']:shutil.copy2(P/f,T/f)
 for i in ids:
  it=iterfullmasks(U[i],15);seen=0;j=0
  while True:
   block=list(islice(it,20000))
   if not block:break
   name=f'u{i}-s{j}.json';out=subprocess.check_output(['node','rank-masks.cjs',name],cwd=T,input=json.dumps(dict(n=n,U=U[i],D=block)),text=True)
   res=json.loads((T/(name+'.open')).read_text());(T/(name+'.open')).unlink();seen+=len(block)
   row=dict(index=i,shard=j,U=[list(e)for e in U[i]],masks=len(block),out=out,residual=res);assert row==recorded[len(rows)];rows.append(row)
   if res:residual.append(row)
   j+=1
  assert seen==counts[canon(U[i])]
 assert len(rows)==50 and sum(r['masks']for r in rows)==967334
 terminal=[]
 for i in ids:
  rr=[r for r in rows if r['index']==i]
  for j,D in enumerate(sorted({tuple(q['D'])for r in rr for q in r['residual']})):
   terminal.append([f'u{i}-t{j}.json',dict(n=n,U=rr[0]['U'],D=[list(pairs[k])for k in D],off=5)])
 assert sum(len(r['residual'])for r in rows)==343 and len(terminal)==200
 assert terminal==json.loads((P/'terminal-inputs.json').read_text())
 for name,d in terminal:(T/name).write_text(json.dumps(d))
 for src,dst in [('rank-terminal.cjs','terminal.txt'),('rank-terminal-alternate.cjs','alternate.txt')]:
  out=subprocess.check_output(['node',src,*[name for name,d in terminal]],cwd=T,text=True);results=[json.loads(x)for x in out.splitlines()]
  assert len(results)==200 and all(r['closed']==10 and r['opens']==[]for r in results)
  assert sum(r['nodes']for r in results)==20536
  assert out==(P/dst).read_text()
print('PASS h15mD3 one-adjacency allstep7:3types;967334full masks;50chunks;338700groupvisits;343residual rows;200terminals;all2000chambers closed20536visits both unbudgeted orders;full19type partition1+6+9+3 independently checked.')
