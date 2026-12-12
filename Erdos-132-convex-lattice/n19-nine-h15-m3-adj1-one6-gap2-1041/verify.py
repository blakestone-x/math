from pathlib import Path
from itertools import combinations,islice
import json,tempfile,subprocess,shutil
from streamgen import solve,iterfullmasks,edge,n
P=Path(__file__).resolve().parent;assert n==15

def canon(u):return min(tuple(sorted(edge(a+s*x,a+s*y)for x,y in u))for a in range(n)for s in[-1,1])
def selected(u):
 A={a for e in u for a in e};adj=[a for a in A if(a+1)%n in A]
 if len(A)!=6 or len(adj)!=1 or any(min((b-a)%n,(a-b)%n)<6 for a,b in u):return False
 E=[e for e in u if min((e[1]-e[0])%n,(e[0]-e[1])%n)==6]
 if len(E)!=1:return False
 a=adj[0];b=(a+1)%n
 if a not in E[0] and b not in E[0]:return False
 def mate(v):return next(x for e in u if v in e for x in e if x!=v)
 c,d=mate(a),mate(b)
 return min((c-d)%n,(d-c)%n)==2
raw=0;allshapes=set()
for A in combinations(range(n),6):
 if sum((a+1)%n in A for a in A)!=1:continue
 raw+=1;allshapes.add(canon([edge(A[j],A[j+3])for j in range(3)]))
assert raw==1050 and len(allshapes)==38
shapes={u for u in allshapes if selected(u)};assert len(shapes)==4
def unique6class(u):
 A={a for e in u for a in e};adj=[a for a in A if(a+1)%n in A]
 if len(A)!=6 or len(adj)!=1 or any(min((b-a)%n,(a-b)%n)<6 for a,b in u):return None
 E=[e for e in u if min((e[1]-e[0])%n,(e[0]-e[1])%n)==6]
 if len(E)!=1:return None
 a=adj[0];b=(a+1)%n
 if a not in E[0] and b not in E[0]:return 'disjoint'
 def mate(v):return next(x for e in u if v in e for x in e if x!=v)
 c,d=mate(a),mate(b)
 return min((c-d)%n,(d-c)%n)
partition={key:{canon(u)for u in allshapes if unique6class(u)==key}for key in ['disjoint',2,3]}
assert [len(partition[key])for key in ['disjoint',2,3]]==[2,4,3]
assert sum(unique6class(u)is not None for u in allshapes)==9
assert partition[2]==shapes
U=solve(3);assert len(U)==123
assert all({canon(u)for u in U if unique6class(u)==key}==partition[key]for key in partition)
ids=[i for i,u in enumerate(U)if selected(u)];assert ids==[69,70,73,74]
assert {canon(U[i])for i in ids}==shapes
J=json.loads(subprocess.check_output(['node',str(P/'independent.cjs'),'3'],text=True));assert J==json.loads((P/'independent.json').read_text())
counts={canon(r['U']):r['count']for r in J};assert set(counts)==shapes and all(r['off']==5 for r in J)
recorded=json.loads((P/'grouped.json').read_text());assert len(recorded)==34
rows=[];residual=[];pairs=list(combinations(range(n),2))
with tempfile.TemporaryDirectory(prefix='h15m3gap2-')as tmp:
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
 assert len(rows)==34 and sum(r['masks']for r in rows)==649126
 assert all(r['residual']==[]for r in rows)
print('PASS h15mD3 one-adjacency unique step6 incident,mates gap2:4types;649126full masks;34chunks;49298groupvisits;zeroresiduals;full unique6 partition2+3+4=9 independently checked.')
