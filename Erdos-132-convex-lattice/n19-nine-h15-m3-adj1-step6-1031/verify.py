from pathlib import Path
from itertools import combinations,islice
import json,tempfile,subprocess,shutil
from streamgen import solve,iterfullmasks,edge,n
P=Path(__file__).resolve().parent;assert n==15

def canon(u):return min(tuple(sorted(edge(a+s*x,a+s*y)for x,y in u))for a in range(n)for s in[-1,1])
def selected(u):
 A=[a for e in u for a in e]
 return len(set(A))==6 and sum((a+1)%n in A for a in A)==1 and all(min((b-a)%n,(a-b)%n)==6 for a,b in u)
shapes=set();adjshapes=set();raw=0
for A in combinations(range(n),6):
 if sum((a+1)%n in A for a in A)!=1:continue
 raw+=1;u=canon([edge(A[j],A[j+3])for j in range(3)]);adjshapes.add(u)
 if selected(u):shapes.add(u)
assert raw==1050 and len(adjshapes)==38 and len(shapes)==1
U=solve(3);assert len(U)==123
ids=[i for i,u in enumerate(U)if selected(u)];assert ids==[90]
assert {canon(U[i])for i in ids}==shapes
J=json.loads(subprocess.check_output(['node',str(P/'independent.cjs'),'3'],text=True));assert J==json.loads((P/'independent.json').read_text())
assert J==[dict(U=[[0,6],[1,10],[3,12]],off=5,count=35228)]
recorded=json.loads((P/'grouped.json').read_text());assert len(recorded)==2
rows=[]
with tempfile.TemporaryDirectory(prefix='h15m3adj1-')as tmp:
 T=Path(tmp);shutil.copy2(P/'rank-masks.cjs',T/'rank.cjs')
 it=iterfullmasks(U[90],15);seen=0;j=0
 while True:
  block=list(islice(it,20000))
  if not block:break
  name=f'u90-s{j}.json';out=subprocess.check_output(['node','rank.cjs',name],cwd=T,input=json.dumps(dict(n=n,U=U[90],D=block)),text=True)
  res=json.loads((T/(name+'.open')).read_text());(T/(name+'.open')).unlink();seen+=len(block)
  row=dict(index=90,shard=j,U=[list(e)for e in U[90]],masks=len(block),out=out,residual=res)
  assert row==recorded[len(rows)] and res==[];rows.append(row);j+=1
 assert seen==35228 and len(rows)==2
print('PASS h15mD3 matching with exactly1adjacent endpoint pair and allstep6:38endpoint shapes;1selected;35228full masks;2chunks;80groupvisits;zeroresiduals.')
