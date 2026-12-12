from pathlib import Path
from itertools import combinations,islice,permutations
import json,tempfile,subprocess,shutil
from streamgen import solve,iterfullmasks,edge,n
P=Path(__file__).resolve().parent;assert n==15

def canon(u):return min(tuple(sorted(edge(a+s*x,a+s*y)for x,y in u))for a in range(n)for s in[-1,1])
def selected(u):
 from collections import Counter
 d=Counter(v for e in u for v in e)
 return sorted(d.values())==[1,1,2,2] and all((v+1)%n not in d for v in d)
def cross(e,f):
 a,b=sorted(e);c,d=sorted(f)
 return ((a<c<b)!=(a<d<b)) and ((c<a<d)!=(c<b<d))
shapes=set();raw=0
for A in combinations(range(n),4):
 if any((a+1)%n in A for a in A):continue
 raw+=1
 for w in permutations(A):
  if w>w[::-1]:continue
  u=[edge(w[j],w[j+1])for j in range(3)]
  if any(min((b-a)%n,(a-b)%n)<6 for a,b in u)or not cross(u[0],u[2]):continue
  shapes.add(canon(u))
assert raw==450 and len(shapes)==4
U=solve(3);assert len(U)==123
ids=[i for i,u in enumerate(U)if selected(u)];assert ids==[29,45,46,50]
assert {canon(U[i])for i in ids}==shapes
J=json.loads(subprocess.check_output(['node',str(P/'independent.cjs'),'3'],text=True));assert J==json.loads((P/'independent.json').read_text())
counts={canon(r['U']):r['count']for r in J};assert set(counts)==shapes and all(r['off']==6 for r in J)
recorded=json.loads((P/'grouped.json').read_text());assert len(recorded)==4
rows=[];residual=[];pairs=list(combinations(range(n),2))
with tempfile.TemporaryDirectory(prefix='h15m3p4-')as tmp:
 T=Path(tmp)
 for f in ['rank-masks.cjs','rank-terminal.cjs','rank-terminal-alternate.cjs']:shutil.copy2(P/f,T/f)
 for i in ids:
  it=iterfullmasks(U[i],14);seen=0;j=0
  while True:
   block=list(islice(it,20000))
   if not block:break
   name=f'u{i}-s{j}.json';out=subprocess.check_output(['node','rank-masks.cjs',name],cwd=T,input=json.dumps(dict(n=n,U=U[i],D=block)),text=True)
   res=json.loads((T/(name+'.open')).read_text());(T/(name+'.open')).unlink();seen+=len(block)
   row=dict(index=i,shard=j,U=[list(e)for e in U[i]],masks=len(block),out=out,residual=res);assert row==recorded[len(rows)];rows.append(row)
   if res:residual.append(row)
   j+=1
  assert seen==counts[canon(U[i])]
 assert len(rows)==4 and sum(r['masks']for r in rows)==6967
 terminal=[]
 for i in ids:
  rr=[r for r in rows if r['index']==i]
  for j,D in enumerate(sorted({tuple(q['D'])for r in rr for q in r['residual']})):
   terminal.append([f'u{i}-t{j}.json',dict(n=n,U=rr[0]['U'],D=[list(pairs[k])for k in D],off=6)])
 assert sum(len(r['residual'])for r in rows)==37 and len(terminal)==36
 assert terminal==json.loads((P/'terminal-inputs.json').read_text())
 for name,d in terminal:(T/name).write_text(json.dumps(d))
 for src,dst in [('rank-terminal.cjs','terminal.txt'),('rank-terminal-alternate.cjs','alternate.txt')]:
  out=subprocess.check_output(['node',src,*[name for name,d in terminal]],cwd=T,text=True);results=[json.loads(x)for x in out.splitlines()]
  assert len(results)==36 and all(r['closed']==10 and r['opens']==[]for r in results)
  assert sum(r['nodes']for r in results)==1086
  assert out==(P/dst).read_text()
print('PASS h15mD3 separatedP4:450endpoint sets;4types;6967full masks;4154groupvisits;37residual rows;36terminals;all360chambers closed1086visits both unbudgeted orders.')
