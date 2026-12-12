from pathlib import Path
from itertools import combinations,islice
import json,tempfile,subprocess,shutil
from streamgen import solve,iterfullmasks,edge,n
P=Path(__file__).resolve().parent;assert n==15

def canon(u):return min(tuple(sorted(edge(a+s*x,a+s*y)for x,y in u))for a in range(n)for s in[-1,1])
def selected(u):
 A=[a for e in u for a in e]
 return len(set(A))==6 and sum((a+1)%n in A for a in A)==1 and sum(min((b-a)%n,(a-b)%n)==6 for a,b in u)==2 and all(min((b-a)%n,(a-b)%n)>=6 for a,b in u)
raw=0;allshapes=set()
for A in combinations(range(n),6):
 if sum((a+1)%n in A for a in A)!=1:continue
 raw+=1;allshapes.add(canon([edge(A[j],A[j+3])for j in range(3)]))
assert raw==1050 and len(allshapes)==38
shapes={u for u in allshapes if selected(u)};assert len(shapes)==6
U=solve(3);assert len(U)==123
ids=[i for i,u in enumerate(U)if selected(u)];assert ids==[71,72,75,83,87,91]
assert {canon(U[i])for i in ids}==shapes
J=json.loads(subprocess.check_output(['node',str(P/'independent.cjs'),'3'],text=True));assert J==json.loads((P/'independent.json').read_text())
counts={canon(r['U']):r['count']for r in J};assert set(counts)==shapes and all(r['off']==5 for r in J)
recorded=json.loads((P/'grouped.json').read_text());assert len(recorded)==27
rows=[];residual=[];pairs=list(combinations(range(n),2))
with tempfile.TemporaryDirectory(prefix='h15m3two6-')as tmp:
 T=Path(tmp)
 for f in ['rank-masks.cjs']:shutil.copy2(P/f,T/f)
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
 assert len(rows)==27 and sum(r['masks']for r in rows)==459024
 assert all(r['residual']==[]for r in rows)
print('PASS h15mD3 matching exactly1adjacent pair and exactlytwo step6 chords:1050endpoint sets;38shapes;6selected;459024full masks;27chunks;7888groupvisits;zeroresiduals.')
